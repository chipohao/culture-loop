"""Camera/thermal mapping and streaming DSP, without audio device access.

Pink filter: Julius O. Smith, Spectral Audio Signal Processing, Filtered White Noise.
https://www.dsprelated.com/freebooks/SASP/Filtered_White_Noise.html
Biquads: RBJ / W3C https://www.w3.org/TR/audio-eq-cookbook/
"""
import math

import numpy as np
from scipy import signal

RATE = 48000
BLOCK = 512
PEAK_LIMIT = .22
PINK_B = [0.049922035, -0.095993537, 0.050612699, -0.004408786]
PINK_A = [1., -2.494956002, 2.017265875, -0.522189400]


def number(value, low, high):
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        raise ValueError('Missing or nonnumeric sensor value')
    value = float(value)
    if not math.isfinite(value) or not low <= value <= high:
        raise ValueError('Sensor value outside its valid range')
    return value


def source_controls(sample, boot_id, now):
    """Reject stale, foreign-boot or invalid values, using the Jetson's own clock."""
    if sample.get('boot_id') != boot_id:
        raise ValueError('Sensor boot ID mismatch')
    stamp = number(sample.get('monotonic_s'), 0, now + .1)
    age = max(0., now - stamp)
    camera_age = number(sample.get('camera_age_s'), 0, 2.5)
    if age > 2.5 or age + camera_age > 2.5:
        raise ValueError('Camera data is stale')
    number(sample.get('capture_fps'), .001, 1000)
    vision = sample['vision']
    brightness, red, green, blue, saturation = (
        number(vision.get(key), 0, 255) / 255.
        for key in ('brightness', 'red', 'green', 'blue', 'saturation'))
    temperatures = sample['temperatures']
    tj = [number(value, 0, 100) for key, value in temperatures.items()
          if key.endswith(':tj-thermal')]
    if len(tj) != 1:
        raise ValueError('A valid Jetson tj-thermal reading is required')
    total = red + green + blue
    weights = [red / total, green / total, blue / total] if total > .01 else [1/3] * 3
    color_hz = math.exp(sum(weight * math.log(hz) for weight, hz in zip(weights, (250, 1000, 4000))))
    temperature01 = min(1., max(0., (tj[0] - 35) / 30))
    return {
        'cutoff_hz': 180 * 50 ** (brightness ** .75),
        'color_hz': color_hz, 'color_gain_db': 8 * saturation,
        'resonance_q': .707 + (2.5 - .707) * temperature01,
        'brightness01': brightness, 'rgb01': [red, green, blue],
        'saturation01': saturation, 'tj_c': tj[0], 'source_age_s': age,
    }


def biquad(kind, frequency, q, gain_db=0.):
    omega = 2 * math.pi * frequency / RATE
    cosine = math.cos(omega)
    alpha = math.sin(omega) / (2 * q)
    if kind == 'lowpass':
        b = np.array([(1-cosine)/2, 1-cosine, (1-cosine)/2])
        a = np.array([1+alpha, -2*cosine, 1-alpha])
    elif kind == 'peak':
        amplitude = 10 ** (gain_db / 40)
        b = np.array([1+alpha*amplitude, -2*cosine, 1-alpha*amplitude])
        a = np.array([1+alpha/amplitude, -2*cosine, 1-alpha/amplitude])
    else:
        raise ValueError('Unknown filter')
    return b / a[0], a / a[0]


class PinkSource:
    def __init__(self, seed=None):
        self.rng = np.random.default_rng(seed)
        self.z = np.zeros(3)
        self.hp_b, self.hp_a = signal.butter(1, 30, btype='highpass', fs=RATE)
        self.hp_z = np.zeros(1)
        _, h = signal.freqz(PINK_B, PINK_A, worN=65536)
        _, hp = signal.freqz(self.hp_b, self.hp_a, worN=65536)
        self.scale = .06 / math.sqrt(float(np.mean(np.abs(h * hp) ** 2)))

    def render(self, count):
        pink, self.z = signal.lfilter(PINK_B, PINK_A, self.rng.standard_normal(count), zi=self.z)
        pink, self.hp_z = signal.lfilter(self.hp_b, self.hp_a, pink, zi=self.hp_z)
        return pink * self.scale


class PinkSynth:
    def __init__(self, output_gain=.8, seed=None):
        self.output_gain = number(output_gain, 0, 1)
        self.source = PinkSource(seed)
        self.current = dict(cutoff_hz=800., color_hz=1000., color_gain_db=0., resonance_q=.707)
        self.target = dict(self.current)
        self.gate = 0.
        self.valid = False
        self.eq_z, self.lp_z = np.zeros(2), np.zeros(2)

    def set_controls(self, controls):
        self.valid = controls is not None
        if controls is not None:
            for key in self.target:
                self.target[key] = controls[key]

    def render(self, count=BLOCK):
        duration = count / RATE
        for key, target in self.target.items():
            tau = 5. if key == 'resonance_q' else .6
            alpha = 1 - math.exp(-duration / tau)
            if key.endswith('_hz'):
                self.current[key] = math.exp(math.log(self.current[key]) * (1-alpha) + math.log(target) * alpha)
            else:
                self.current[key] += alpha * (target - self.current[key])
        samples = self.source.render(count)
        b, a = biquad('peak', self.current['color_hz'], 1., self.current['color_gain_db'])
        samples, self.eq_z = signal.lfilter(b, a, samples, zi=self.eq_z)
        b, a = biquad('lowpass', self.current['cutoff_hz'], self.current['resonance_q'])
        samples, self.lp_z = signal.lfilter(b, a, samples, zi=self.lp_z)
        if not np.isfinite(samples).all():
            raise RuntimeError('Nonfinite audio; restart muted')
        old_gate = self.gate
        step = duration / .25
        self.gate = min(1., old_gate + step) if self.valid else max(0., old_gate - step)
        gate = np.linspace(old_gate, self.gate, count)
        return PEAK_LIMIT * np.tanh(samples * self.output_gain / PEAK_LIMIT) * gate
