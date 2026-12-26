#!/usr/bin/env python3
"""Local pink or intermittent liquid sound using the existing camera numbers."""
import argparse
from datetime import datetime, timezone
import fcntl
import json
import os
from pathlib import Path
import select
import signal
import subprocess
import time

import numpy as np

from pink_noise_dsp import BLOCK, RATE, PinkSynth, number, source_controls
from liquid_noise_dsp import LiquidSynth
from undercurrent_dsp import UndercurrentSynth
from service_runtime import sd_notify
from usb_audio_noise_demo import find_adapter


def make_synth(style, gain, seed=None, assets=None):
    if style == 'pink':
        return PinkSynth(gain, seed)
    if style == 'liquid':
        return LiquidSynth(gain, seed)
    if style == 'undercurrent':
        assets = assets or {}
        return UndercurrentSynth(gain, seed, assets.get('water_asset'), assets.get('bubble_asset'),
                                 reactive=assets.get('reactive',False),
                                 small_speaker=assets.get('small_speaker',False),
                                 slow_motion=assets.get('slow_motion',False))
    raise ValueError('sound_style must be pink, liquid or undercurrent')


class AlsaOutput:
    """Bounded nonblocking writes; device/driver stalls cannot freeze the service."""
    def __init__(self, mixer_percent):
        self.card, self.name, self.usb_path = find_adapter()
        self.device = 'plughw:CARD=%s,DEV=0' % self.name
        mixer = subprocess.run(['amixer', '-c', self.name, 'sset', 'Speaker',
                                str(mixer_percent) + '%', 'unmute'],
                               capture_output=True, text=True, timeout=5, check=True)
        self.mixer = mixer.stdout
        self.process = subprocess.Popen(
            ['aplay', '-q', '-D', self.device, '-t', 'raw', '-f', 'S16_LE',
             '-r', str(RATE), '-c', '2', '--buffer-size=4096', '--period-size=1024'],
            stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
            bufsize=0)
        os.set_blocking(self.process.stdin.fileno(), False)
        os.set_blocking(self.process.stderr.fileno(), False)
        self.errors = ''
        self.underruns = 0

    def drain_errors(self):
        try:
            while True:
                data = os.read(self.process.stderr.fileno(), 4096)
                if not data:
                    break
                message = data.decode(errors='replace')
                self.underruns += message.lower().count('underrun')
                self.errors = (self.errors + message)[-2000:]
        except BlockingIOError:
            pass

    def write(self, samples):
        stereo = np.repeat((samples * 32767).astype('<i2')[:, None], 2, axis=1)
        data = memoryview(stereo.tobytes())
        deadline = time.monotonic() + 2
        while data:
            self.drain_errors()
            if self.process.poll() is not None:
                raise RuntimeError('ALSA exited: ' + self.errors)
            if time.monotonic() > deadline:
                raise TimeoutError('ALSA write stalled for two seconds')
            if not select.select([], [self.process.stdin], [], .25)[1]:
                continue
            try:
                count = os.write(self.process.stdin.fileno(), data)
                if count <= 0:
                    raise BrokenPipeError('ALSA pipe closed')
                data = data[count:]
            except BlockingIOError:
                continue

    def close(self):
        try:
            self.process.stdin.close()
            self.process.wait(timeout=.5)
        except subprocess.TimeoutExpired:
            self.process.terminate()
            try:
                self.process.wait(timeout=1)
            except subprocess.TimeoutExpired:
                self.process.kill()
                self.process.wait(timeout=1)
        finally:
            self.process.stderr.close()


def publish(folder, data):
    temporary = folder / 'status.tmp'
    temporary.write_text(json.dumps(data, ensure_ascii=False, allow_nan=False) + '\n')
    temporary.replace(folder / 'status.json')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--config', type=Path, required=True)
    parser.add_argument('--runtime-dir', type=Path, required=True)
    parser.add_argument('--sensor-status', type=Path, required=True)
    args = parser.parse_args()
    config = json.loads(args.config.read_text())
    gain = number(config['output_gain'], 0, 1)
    style = config.get('sound_style', 'pink')
    if style not in ('pink', 'liquid', 'undercurrent'):
        parser.error('sound_style must be pink, liquid or undercurrent')
    mixer_percent = config['mixer_percent']
    if type(mixer_percent) is not int or not 0 <= mixer_percent <= 75:
        parser.error('mixer_percent must be an integer from 0 through 75')
    args.runtime_dir.mkdir(parents=True, exist_ok=True)
    lock = (args.runtime_dir / 'audio.lock').open('a')
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    boot = Path('/proc/sys/kernel/random/boot_id').read_text().strip()
    stopping = False

    def stop(*_):
        nonlocal stopping
        stopping = True

    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    output = None
    synth = make_synth(style, gain, assets=config)
    next_device = next_sensor = next_status = 0.
    source = {}
    controls = None
    source_error = 'Waiting for fresh camera data'
    device_error = None
    reconnects = blocks = 0
    frames = 0
    sum_squares = peak = 0.
    observed_frames = 0
    sd_notify('READY=1\nSTATUS=Waiting for audio and camera')
    try:
        while not stopping:
            now = time.monotonic()
            if now >= next_sensor:
                try:
                    source = json.loads(args.sensor_status.read_text())
                    controls = source_controls(source, boot, now)
                    source_error = None
                except (OSError, ValueError, KeyError, TypeError, AttributeError) as exc:
                    controls, source_error = None, str(exc)
                synth.set_controls(controls)
                next_sensor = now + .1
            if output is None and now >= next_device:
                try:
                    output = AlsaOutput(mixer_percent)
                    synth = make_synth(style, gain, assets=config)
                    synth.set_controls(controls)
                    device_error = None
                    reconnects += 1
                    print('ALSA connected: ' + output.device, flush=True)
                except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as exc:
                    device_error = str(exc)
                    print('Audio retry: ' + device_error, flush=True)
                next_device = time.monotonic() + 3
            if output is not None:
                try:
                    samples = synth.render()
                    output.write(samples)
                    frames += len(samples)
                    blocks += 1
                    sum_squares += float(np.dot(samples, samples))
                    observed_frames += len(samples)
                    peak = max(peak, float(np.max(np.abs(samples))))
                except (OSError, RuntimeError) as exc:
                    device_error = str(exc)
                    print('Audio disconnected: ' + device_error, flush=True)
                    output.close()
                    output = None
                    next_device = time.monotonic() + 3
                    synth.set_controls(None)
            else:
                time.sleep(.1)
            now = time.monotonic()
            if now >= next_status:
                state = 'waiting_device' if output is None else ('playing' if controls else 'muted_stale')
                row = dict(utc=datetime.now(timezone.utc).isoformat(), monotonic_s=now,
                           boot_id=boot, pid=os.getpid(), state=state, source_valid=controls is not None,
                           source_error=source_error, device_error=device_error,
                           source_sequence=source.get('sequence') if isinstance(source, dict) else None,
                           source_session=source.get('session') if isinstance(source, dict) else None,
                           inputs=controls, smoothed=dict(synth.current), fade_gain=synth.gate,
                           sound_style=style, synthesis=synth.details() if hasattr(synth, 'details') else {},
                           output_gain=gain, mixer_percent=mixer_percent,
                           alsa_device=output.device if output else None,
                           usb_path=output.usb_path if output else None,
                           aplay_pid=output.process.pid if output else None,
                           underruns=output.underruns if output else None,
                           alsa_messages=output.errors if output else None,
                           device_connections=reconnects, rendered_frames=frames,
                           output_rms=(sum_squares / max(1, observed_frames)) ** .5, output_peak=peak)
                publish(args.runtime_dir, row)
                sd_notify('WATCHDOG=1\nSTATUS=' + state)
                sum_squares = peak = 0.
                observed_frames = 0
                next_status = now + 1
    finally:
        sd_notify('STOPPING=1')
        if output:
            synth.set_controls(None)
            try:
                for _ in range(math_ceil_fade_blocks()):
                    output.write(synth.render())
            except (OSError, RuntimeError):
                pass
            finally:
                output.close()
        lock.close()
    return 0


def math_ceil_fade_blocks():
    return int(.25 * RATE / BLOCK) + 2


if __name__ == '__main__':
    raise SystemExit(main())
