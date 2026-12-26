"""Send named camera and temperature readings as OSC messages over UDP."""
import math
import json
import socket
import struct
import uuid


PREFIX = "/cultureloop/jetson"
THERMAL_FIELDS = {"tj-thermal": "tj_c", "cpu-thermal": "cpu_c", "gpu-thermal": "gpu_c"}


def osc_string(value):
    data = value.encode("utf-8") + b"\0"
    return data + b"\0" * (-len(data) % 4)


def encode_message(address, *values):
    types = [","]
    arguments = []
    for value in values:
        if isinstance(value, int):
            types.append("i")
            arguments.append(struct.pack(">i", value))
        elif isinstance(value, float):
            types.append("f")
            arguments.append(struct.pack(">f", value))
        elif isinstance(value, str):
            types.append("s")
            arguments.append(osc_string(value))
        else:
            raise TypeError(f"Unsupported OSC argument {value!r}")
    return osc_string(PREFIX + address) + osc_string("".join(types)) + b"".join(arguments)


def decode_message(packet):
    """Decode one OSC message containing int32, float32 and string arguments."""
    if len(packet) > 4096 or len(packet) % 4:
        raise ValueError("Invalid OSC packet size")
    offset = 0

    def read_string():
        nonlocal offset
        end = packet.index(b"\0", offset)
        value = packet[offset:end].decode("utf-8")
        offset = (end + 4) & ~3
        if offset > len(packet):
            raise ValueError("Truncated OSC string")
        return value

    address = read_string()
    tags = read_string()
    if not address.startswith("/") or not tags.startswith(","):
        raise ValueError("Expected an OSC address and type tags")
    values = []
    for tag in tags[1:]:
        if tag == "s":
            values.append(read_string())
        elif tag in ("i", "f"):
            values.append(struct.unpack_from(">" + tag, packet, offset)[0])
            offset += 4
        else:
            raise ValueError("Unsupported OSC type")
    if offset != len(packet):
        raise ValueError("Unexpected trailing OSC data")
    return address, values


class SensorOutput:
    def __init__(self, destination):
        host, port = destination
        self.destination = (socket.gethostbyname(host), port)
        self.socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sequence = 0
        self.session = uuid.uuid4().hex[:12]

    def send(self, utc, source, values, attenuation, temperatures, work=None, ai=None):
        self.sequence += 1
        thermal = {}
        readings = [
            ("/frame", self.sequence, utc, source),
            ("/vision/brightness", values["brightness"]),
            ("/vision/rgb", values["red"], values["green"], values["blue"]),
            ("/vision/saturation", values["saturation"]),
            ("/vision/contrast", values["contrast"]),
            ("/vision/clipped_fraction", values["clipped_fraction"]),
            ("/vision/attenuation_valid", int(attenuation is not None)),
        ]
        if values["motion"] is not None:
            readings.append(("/vision/motion", values["motion"]))
        if attenuation is not None:
            readings.append(("/vision/relative_attenuation", attenuation))
        for key, value in temperatures.items():
            name = THERMAL_FIELDS.get(key.partition(":")[2])
            if name and math.isfinite(value):
                readings.append(("/thermal/" + name, value))
                thermal[name] = value
        sample = dict(v=1, session=self.session, seq=self.sequence, utc=utc, source=source,
                      vision={key: round(value, 6) if value is not None else None
                              for key, value in values.items()},
                      attenuation=attenuation, thermal=thermal, work=work, ai=ai)
        packet = encode_message("/sample", json.dumps(sample, separators=(",", ":"), allow_nan=False))
        if len(packet) > 1400:
            raise ValueError("OSC sample exceeds the unfragmented packet budget")
        self.socket.sendto(packet, self.destination)
        for address, *args in readings:
            self.socket.sendto(encode_message(address, *args), self.destination)

    def close(self):
        self.socket.close()
