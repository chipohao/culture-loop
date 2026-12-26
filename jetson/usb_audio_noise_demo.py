#!/usr/bin/env python3
"""Play one bounded white/pink/filtered-pink demo on the tested USB adapter."""
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import subprocess
import tempfile
import time
import wave

import numpy as np


RATE = 48000
USB_ID = ('0d8c', '0014')


def find_adapter():
    matches = []
    for card in Path('/sys/class/sound').glob('card[0-9]*'):
        for device in (card / 'device').resolve().parents:
            try:
                identity = tuple((device / name).read_text().strip()
                                 for name in ('idVendor', 'idProduct'))
            except OSError:
                continue
            if identity == USB_ID and (Path('/proc/asound') / card.name / 'pcm0p').is_dir():
                name = (Path('/proc/asound') / card.name / 'id').read_text().strip()
                if not re.fullmatch(r'[A-Za-z0-9_-]+', name):
                    raise RuntimeError('Unexpected ALSA card name')
                matches.append((card.name, name, device.name))
            break
    if len(matches) != 1:
        raise RuntimeError('Expected exactly one C-Media 0d8c:0014 playback adapter; found %d' % len(matches))
    return matches[0]


def noise(seconds, rng, pink=False):
    count = int(seconds * RATE)
    frequencies = np.fft.rfftfreq(count, 1 / RATE)
    spectrum = np.fft.rfft(rng.standard_normal(count))
    band = (frequencies >= 40) & (frequencies <= 16000)
    spectrum[~band] = 0
    if pink:
        # Amplitude 1/sqrt(f) gives a power spectrum proportional to 1/f.
        spectrum[band] /= np.sqrt(frequencies[band])
    return np.fft.irfft(spectrum, n=count)


def level_and_fade(samples):
    samples = samples - samples.mean()
    samples *= .05 / max(float(np.sqrt(np.mean(samples ** 2))), 1e-12)
    samples *= min(1., .24 / max(float(np.max(np.abs(samples))), 1e-12))
    ramp = np.linspace(0., 1., int(.15 * RATE))
    samples[:len(ramp)] *= ramp
    samples[-len(ramp):] *= ramp[::-1]
    return samples


def main():
    card, name, usb_path = find_adapter()
    rng = np.random.default_rng(20261114)
    white = level_and_fade(noise(3, rng))
    pink = level_and_fade(noise(4, rng, pink=True))
    source = noise(8, rng, pink=True)
    phase = np.linspace(0., 2 * np.pi, len(source))
    cutoff = 220 * (6500 / 220) ** ((1 - np.cos(phase)) / 2)
    coefficients = 1 - np.exp(-2 * np.pi * cutoff / RATE)
    filtered = np.empty_like(source)
    first = second = 0.
    for i, value in enumerate(source):
        first += coefficients[i] * (value - first)
        second += coefficients[i] * (first - second)
        filtered[i] = second
    samples = np.concatenate((white, pink, level_and_fade(filtered)))
    if not np.isfinite(samples).all() or np.max(np.abs(samples)) > .240001:
        raise RuntimeError('Invalid waveform; playback cancelled')
    folder = Path(tempfile.mkdtemp(prefix='cultureloop-noise-'))
    wav_path = folder / 'white-pink-filtered.wav'
    pcm = np.repeat((samples * 32767).astype('<i2')[:, None], 2, axis=1)
    with wave.open(str(wav_path), 'wb') as output:
        output.setnchannels(2)
        output.setsampwidth(2)
        output.setframerate(RATE)
        output.writeframes(pcm.tobytes())
    report = dict(utc=datetime.now(timezone.utc).isoformat(), usb_id=':'.join(USB_ID),
                  usb_path=usb_path, alsa_device='plughw:CARD=%s,DEV=0' % name,
                  rate_hz=RATE, channels=2, duration_s=len(samples) / RATE,
                  peak_full_scale=float(np.max(np.abs(samples))),
                  rms_full_scale=float(np.sqrt(np.mean(samples ** 2))),
                  stages=['0-3s: white noise', '3-7s: pink noise',
                          '7-15s: pink noise, two low-pass poles sweep 220-6500-220 Hz'],
                  file=str(wav_path))
    mixer = subprocess.run(['amixer', '-c', name, 'sget', 'Speaker'],
                           capture_output=True, text=True, timeout=5, check=True)
    report['mixer_unchanged'] = mixer.stdout
    process = subprocess.Popen(['aplay', '-D', report['alsa_device'], str(wav_path)],
                               stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    try:
        time.sleep(.4)
        report['pcm_status_during_playback'] = (
            Path('/proc/asound') / card / 'pcm0p/sub0/status').read_text()
        stdout, stderr = process.communicate(timeout=20)
        report.update(returncode=process.returncode, stdout=stdout, stderr=stderr)
    finally:
        if process.poll() is None:
            process.terminate()
            process.communicate(timeout=3)
    (folder / 'playback.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report), flush=True)
    return process.returncode


if __name__ == '__main__':
    raise SystemExit(main())
