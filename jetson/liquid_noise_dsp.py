"""Intermittent, synthetic underwater gestures for a small mono loudspeaker.

This is an artistic texture, not measured bubbles or a recording of a womb.
Reuses the validated sensor input, pink source, and RBJ filters. No audio I/O.
"""
import math

import numpy as np
from scipy import signal

from pink_noise_dsp import BLOCK, RATE, PEAK_LIMIT, PinkSource, biquad, number


class LiquidSynth:
    def __init__(self, output_gain=.8, seed=None):
        self.output_gain = number(output_gain, 0, 1)
        self.rng = np.random.default_rng(seed)
        self.source = PinkSource(seed)
        self.current = dict(cutoff_hz=850., color_hz=400., color_gain_db=2., resonance_q=.9)
        self.target = dict(self.current)
        self.valid, self.gate = False, 0.
        self.frames = 0
        self.waves = []
        self.total_waves = 0
        self.next_wave = 1.5
        self.hp_b, self.hp_a = signal.butter(2, 120, btype='highpass', fs=RATE)
        self.hp_z, self.eq_z, self.lp_z = np.zeros(2), np.zeros(2), np.zeros(2)

    def set_controls(self, controls):
        self.valid = controls is not None
        if controls is None:
            return
        brightness = number(controls['brightness01'], 0, 1)
        saturation = number(controls['saturation01'], 0, 1)
        rgb = [number(x, 0, 1) for x in controls['rgb01']]
        if len(rgb) != 3:
            raise ValueError('RGB must have three channels')
        total = sum(rgb)
        weights = [x / total for x in rgb] if total > .01 else [1/3] * 3
        warmth = math.exp(sum(w * math.log(f) for w, f in zip(weights, (240., 400., 700.))))
        tj = number(controls['tj_c'], 0, 100)
        self.target.update(cutoff_hz=500 * 3.6 ** brightness, color_hz=warmth,
                           color_gain_db=1.5 + 4 * saturation,
                           resonance_q=.75 + .6 * min(1., max(0., (tj-35)/30)))

    def _schedule_wave(self, start):
        duration = float(self.rng.uniform(5.5, 10.5))
        # Some gestures overlap; the following longer gaps make them occasional.
        interval = (duration * float(self.rng.uniform(.55, .85))
                    if self.rng.random() < .3 else duration + float(self.rng.uniform(3., 10.)))
        color_ratio = (self.current['color_hz'] / 400.) ** .35
        bubbles = []
        for offset in sorted(self.rng.uniform(.35, duration-.7, int(self.rng.integers(4, 9)))):
            bubbles.append(dict(start=start+float(offset), duration=float(self.rng.uniform(.30, .75)),
                                frequency=float(self.rng.uniform(230, 510))*color_ratio,
                                decay=float(self.rng.uniform(.07, .19)),
                                amplitude=float(self.rng.uniform(.08, .15))))
        self.waves.append(dict(start=start, duration=duration,
                               frequency=float(self.rng.uniform(165, 235))*color_ratio,
                               phase=float(self.rng.uniform(0, 2*math.pi)),
                               wobble=float(self.rng.uniform(.35, .8)), bubbles=bubbles))
        self.total_waves += 1
        self.next_wave = start + interval

    def render(self, count=BLOCK):
        duration = count / RATE
        for key, target in self.target.items():
            alpha = 1 - math.exp(-duration / (5. if key == 'resonance_q' else 1.5))
            if key.endswith('_hz'):
                self.current[key] = math.exp(math.log(self.current[key])*(1-alpha) + math.log(target)*alpha)
            else:
                self.current[key] += alpha * (target-self.current[key])
        start = self.frames / RATE
        end = (self.frames+count) / RATE
        time = start + np.arange(count) / RATE
        self.waves = [w for w in self.waves if w['start']+w['duration'] > start]
        if self.valid and self.next_wave < end:
            # No catch-up burst after invalid input. At most three live waves.
            if len(self.waves) < 3:
                self._schedule_wave(max(self.next_wave, start))
            else:
                self.next_wave = end + 1.
        noise = self.source.render(count)
        samples = noise * .015  # Almost silent between gestures.
        for wave in self.waves:
            age = time-wave['start']
            progress = np.clip(age/wave['duration'], 0, 1)
            envelope = np.sin(math.pi*progress) ** 2
            # A wandering harmonic tone gives small speakers audible body.
            phase = 2*math.pi*wave['frequency']*age + 1.8*np.sin(2*math.pi*wave['wobble']*age+wave['phase'])
            flow = .034*(np.sin(phase)+.62*np.sin(2*phase+.6)+.2*np.sin(3*phase))
            ripple = .7 + .3*np.sin(2*math.pi*.23*age+wave['phase']) ** 2
            samples += envelope*ripple*(flow + .55*noise)
            for bubble in wave['bubbles']:
                age_b = np.maximum(0., time-bubble['start'])
                active = (time >= bubble['start']) & (age_b < bubble['duration'])
                attack = 1-np.exp(-age_b/.012)
                release = np.clip((bubble['duration']-age_b)/.045, 0, 1)
                env = attack*np.exp(-age_b/bubble['decay'])*release*active
                # Decaying, gently rising partials; several rings form a gurgle.
                phase_b = 2*math.pi*bubble['frequency']*(.82*age_b + .28*(age_b-.06*(1-np.exp(-age_b/.06))))
                tone = np.sin(phase_b)+.48*np.sin(2*phase_b+.3)+.13*np.sin(3*phase_b)
                samples += envelope*bubble['amplitude']*env*tone
        self.frames += count
        samples, self.hp_z = signal.lfilter(self.hp_b, self.hp_a, samples, zi=self.hp_z)
        b,a = biquad('peak', self.current['color_hz'], .8, self.current['color_gain_db'])
        samples, self.eq_z = signal.lfilter(b,a,samples,zi=self.eq_z)
        b,a = biquad('lowpass', self.current['cutoff_hz'], self.current['resonance_q'])
        samples, self.lp_z = signal.lfilter(b,a,samples,zi=self.lp_z)
        if not np.isfinite(samples).all():
            raise RuntimeError('Nonfinite liquid audio; restart muted')
        old = self.gate
        step = duration/.25
        self.gate = min(1.,old+step) if self.valid else max(0.,old-step)
        gate = np.linspace(old,self.gate,count)
        return PEAK_LIMIT*np.tanh(samples*self.output_gain/PEAK_LIMIT)*gate

    def details(self):
        return dict(synthetic_waves=self.total_waves, active_waves=len(self.waves),
                    next_wave_in_s=round(max(0.,self.next_wave-self.frames/RATE),2))
