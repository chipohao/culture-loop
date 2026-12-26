"""Generate non-musical test material for the Max patch with standard Python."""
import json
import math
import random
import struct
import wave
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RATE = 48000
SECONDS = 7
LAYERS = "drops bubbly gurgle gulp chew inhale exhale longbreath snore water crystal bowl".split()


def make_noise(index):
    """A slowly changing envelope over deterministic filtered noise."""
    rng = random.Random(index)
    name = f"noise-{index:02d}"
    target = ROOT / "demo_media" / (name + ".wav")
    data = bytearray()
    level = 0
    for i in range(SECONDS * RATE):
        t = i / RATE
        fade = min(1, t * 8, (SECONDS - t) * 8)
        level += (rng.uniform(-1, 1) - level) * (0.04 * index)
        swell = 0.6 + 0.4 * math.cos(t * (index + 2))
        data.extend(struct.pack("<h", round(4700 * level * fade * swell)))
    with wave.open(str(target), "wb") as stream:
        stream.setparams((1, 2, RATE, 0, "NONE", ""))
        stream.writeframes(data)
    return dict(name=name, path=target.relative_to(ROOT).as_posix(), dur=SECONDS, gain=0.55)


def save(name, data):
    (ROOT / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main():
    for name in ("cl_material.json", "demo_media", "模擬資料"):
        if (ROOT / name).exists():
            raise SystemExit(f"{name} exists. Keep your current files or run this in a fresh checkout.")
    (ROOT / "demo_media").mkdir()
    (ROOT / "模擬資料").mkdir()
    clips = [make_noise(i) for i in range(1, 9)]
    bank = {name: [clips[i % len(clips)]] for i, name in enumerate(LAYERS)}
    bank["beds"] = dict(zip(["base", "ferment", "womb", "breath"], clips))
    bank.update(speech=[], themes=[], dicy=[])
    for code, group in (("01", clips[:4]), ("02", clips[4:])):
        bank["themes"].append(dict(code=code, name="Noise " + code, count=len(group)))
        for clip in group:
            bank["speech"].append(dict(clip, id=clip["name"], theme=code, voice="demo",
                                       persona="demo", ko="", zh="", onsets=[0, 0.5, 1, 2, 3]))
    if not (ROOT / "cl_tame.json").exists():
        save("cl_tame.json", dict(speech=[], dicy=[]))
    save("模擬資料/清單.json", dict(scenarios=[dict(name="demo", label="Test ramp", file="demo.json")]))
    ramp = [dict(m=i, a=round(1 - abs(i - 30) / 30, 4), b=0) for i in range(61)]
    save("模擬資料/demo.json", dict(name="demo", start_hour=10, minutes=60, frag=ramp, events=[]))
    save("cl_material.json", bank)
    print("Created 8 mono WAVs, a material list and a synthetic control ramp.")


if __name__ == "__main__":
    main()
