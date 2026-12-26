"""Receive leased OSC workload requests from one configured receiver host."""
import math
import socket
import struct

from osc_output import PREFIX, decode_message
from ai_rate_control import TemperatureRateController


class GpuTemperatureController(TemperatureRateController):
    """Duty fraction, with the same filtered PI and anti-windup as AI rate."""
    maximum = 1.0
    kp = .12
    ki = .003


class WorkloadControl:
    def __init__(self, bind, peer, timeout=5.0, gpu_modes=False):
        self.socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.socket.bind(bind)
        self.socket.setblocking(False)
        self.peer = peer
        self.timeout = timeout
        self.controller = ""
        self.sequence = -1
        self.last_seen = float("-inf")
        self.mode = "off"
        self.value = 0.0
        self.heating = False
        self.state = "off"
        self.ai_feedback = TemperatureRateController()
        self.requested_ai_fps = 0.0
        self.gpu_modes = gpu_modes
        self.gpu_feedback = GpuTemperatureController()
        self.requested_gpu_duty = 0.0

    def accept(self, packet, peer, now):
        if peer != self.peer:
            return False
        try:
            address, args = decode_message(packet)
            if address != PREFIX + "/control/set" or len(args) != 4:
                return False
            controller, sequence, mode, value = args
            if not isinstance(controller, str) or not 1 <= len(controller) <= 64:
                return False
            if not isinstance(sequence, int) or sequence < 0:
                return False
            if not isinstance(value, (float, int)) or not math.isfinite(value):
                return False
            modes = ("off", "ai_fps", "ai_target", "gpu_duty", "gpu_target") if self.gpu_modes else ("off", "load", "target", "ai_fps", "ai_target")
            if mode not in modes:
                return False
            if mode == "load" and not 0 <= value <= 40:
                return False
            if mode in ("target", "ai_target", "gpu_target") and not 35 <= value <= 65:
                return False
            if mode == "ai_fps" and not 0 <= value <= 15:
                return False
            if mode == "gpu_duty" and not 0 <= value <= 100:
                return False
            if controller == self.controller and sequence <= self.sequence:
                return False
            if controller != self.controller and now - self.last_seen < self.timeout and mode != 'off':
                return False
        except (ValueError, UnicodeError, struct.error):
            return False
        if (mode, value) != (self.mode, self.value):
            self.heating = False
            self.ai_feedback.reset()
            self.gpu_feedback.reset()
        self.controller, self.sequence = controller, sequence
        self.mode, self.value = mode, float(value)
        self.last_seen = now
        return True

    def poll(self, now):
        for _ in range(32):
            try:
                packet, sender = self.socket.recvfrom(4097)
            except BlockingIOError:
                break
            self.accept(packet, sender[0], now)

    def set_peer(self, peer):
        """Changing or losing the receiver must clear the previous workload lease."""
        if peer == self.peer:
            return
        self.peer = peer
        self.controller, self.sequence = "", -1
        self.last_seen = float("-inf")
        self.mode, self.value, self.state = "off", 0.0, "off"
        self.heating = False
        self.requested_ai_fps = self.requested_gpu_duty = 0.0
        self.ai_feedback.reset()
        self.gpu_feedback.reset()

    def outputs(self, now, tj_c):
        """Return (extra CPU milliseconds/frame, requested AI inferences/second)."""
        self.requested_ai_fps = 0.0
        if now - self.last_seen >= self.timeout:
            self.state = "timeout" if self.controller else "off"
            self.heating = False
            self.ai_feedback.reset()
            return 0.0, 0.0
        if tj_c is None or not math.isfinite(tj_c):
            self.state = "no_temperature"
            self.heating = False
            self.ai_feedback.reset()
            return 0.0, 0.0
        self.state = self.mode
        if self.mode == "load":
            return self.value, 0.0
        if self.mode == "target":
            if tj_c <= self.value - .25:
                self.heating = True
            elif tj_c >= self.value + .25:
                self.heating = False
            return (40.0 if self.heating else 0.0), 0.0
        if self.mode == 'ai_fps':
            self.requested_ai_fps = self.value
        elif self.mode == 'ai_target':
            self.requested_ai_fps = self.ai_feedback.update(now, tj_c, self.value)
        return 0.0, self.requested_ai_fps

    def budget(self, now, tj_c):
        return self.outputs(now, tj_c)[0]

    def gpu_output(self, now, tj_c):
        """Return duty fraction; leased off/invalid temperature always returns zero."""
        self.requested_gpu_duty = 0.0
        self.outputs(now, tj_c)
        if self.state in ('timeout', 'off', 'no_temperature'):
            self.gpu_feedback.reset()
        elif self.mode == 'gpu_duty':
            self.requested_gpu_duty = self.value / 100.0
        elif self.mode == 'gpu_target':
            self.requested_gpu_duty = self.gpu_feedback.update(now, tj_c, self.value)
        return self.requested_gpu_duty

    def status(self, actual_ms, state):
        feedback = self.gpu_feedback if self.mode == 'gpu_target' else self.ai_feedback
        status = dict(mode=self.mode, value=self.value, actual_ms=round(actual_ms, 3),
                    state=state, controller=self.controller, command_seq=self.sequence,
                    ai_fps=round(self.requested_ai_fps, 3),
                    target_error_c=round(feedback.error_c, 3) if feedback.error_c is not None else None,
                    rate_limit=feedback.limit)
        if self.gpu_modes:
            status['gpu_duty'] = round(self.requested_gpu_duty, 4)
        return status

    def close(self):
        self.socket.close()
