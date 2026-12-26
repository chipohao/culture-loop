import copy
import math
import unittest

import numpy as np
from scipy import signal

from pink_noise_dsp import BLOCK, RATE, PEAK_LIMIT, PinkSource, PinkSynth, source_controls


def sample():
    return dict(boot_id='current', monotonic_s=100., camera_age_s=.05, capture_fps=15,
                temperatures={'thermal_zone8:tj-thermal': 45},
                vision=dict(brightness=100, red=100, green=100, blue=100, saturation=0))


class MappingTests(unittest.TestCase):
    def test_stale_wrong_boot_future_and_invalid_values_are_rejected(self):
        valid = sample()
        self.assertIsNotNone(source_controls(valid, 'current', 101))
        for change in [dict(boot_id='previous'), dict(monotonic_s=90), dict(monotonic_s=110),
                       dict(camera_age_s=2.4), dict(capture_fps=0), dict(temperatures={})]:
            with self.assertRaises(ValueError):
                source_controls({**valid, **change}, 'current', 101)
        for value in [float('nan'), float('inf'), -1, 256, True, None]:
            changed = copy.deepcopy(valid)
            changed['vision']['brightness'] = value
            with self.assertRaises(ValueError):
                source_controls(changed, 'current', 101)

    def test_brightness_changes_cutoff_and_colors_change_equalizer_center(self):
        original = sample()
        cutoffs = []
        for brightness in [0, 64, 128, 255]:
            current = copy.deepcopy(original)
            current['vision']['brightness'] = brightness
            cutoffs.append(source_controls(current, 'current', 101)['cutoff_hz'])
        self.assertEqual(cutoffs, sorted(cutoffs))
        self.assertAlmostEqual(cutoffs[0], 180)
        self.assertAlmostEqual(cutoffs[-1], 9000)
        for channel, frequency in [('red', 250), ('green', 1000), ('blue', 4000)]:
            current = copy.deepcopy(original)
            current['vision'].update(red=0, green=0, blue=0, saturation=255)
            current['vision'][channel] = 255
            mapped = source_controls(current, 'current', 101)
            self.assertAlmostEqual(mapped['color_hz'], frequency)
            self.assertEqual(mapped['color_gain_db'], 8)
        self.assertEqual(source_controls(original, 'current', 101)['color_gain_db'], 0)

    def test_chip_temperature_changes_resonance_with_bounded_range(self):
        qs = []
        for temperature in [20, 35, 45, 65, 80]:
            current = sample()
            current['temperatures']['thermal_zone8:tj-thermal'] = temperature
            qs.append(source_controls(current, 'current', 101)['resonance_q'])
        self.assertEqual(qs, sorted(qs))
        self.assertEqual(qs[0], qs[1])
        self.assertEqual(qs[-1], qs[-2])
        self.assertGreater(qs[2], qs[1])


class AudioTests(unittest.TestCase):
    def test_streaming_pink_spectrum_has_approximately_minus_three_db_per_octave(self):
        source = PinkSource(seed=42)
        source.render(RATE)  # Discard startup transient.
        audio = np.concatenate([source.render(BLOCK) for _ in range(1200)])
        frequency, psd = signal.welch(audio, RATE, nperseg=8192)
        keep = (frequency >= 120) & (frequency <= 8000)
        slope = np.polyfit(np.log2(frequency[keep]), 10 * np.log10(psd[keep]), 1)[0]
        self.assertTrue(-3.7 < slope < -2.3, slope)
        self.assertTrue(.045 < np.std(audio) < .075)

    def test_parameter_changes_stay_finite_bounded_and_fade_when_data_is_missing(self):
        synth = PinkSynth(seed=7)
        for i in range(300):
            current = sample()
            current['vision'].update(brightness=255 if i % 2 else 0,
                                     red=255, green=0, blue=255 if i % 3 else 0, saturation=255)
            current['temperatures']['thermal_zone8:tj-thermal'] = 35 if i % 2 else 65
            synth.set_controls(source_controls(current, 'current', 101))
            block = synth.render()
            self.assertTrue(np.isfinite(block).all())
            self.assertLessEqual(np.max(np.abs(block)), PEAK_LIMIT)
        self.assertGreater(float(np.std(block)), .0001)
        synth.set_controls(None)
        for _ in range(math.ceil(.5 * RATE / BLOCK)):
            block = synth.render()
        self.assertEqual(synth.gate, 0)
        self.assertTrue(np.array_equal(block, np.zeros(BLOCK)))

    def test_restart_begins_silent_and_recovery_fades_in(self):
        synth = PinkSynth(seed=9)
        self.assertTrue(np.array_equal(synth.render(), np.zeros(BLOCK)))
        controls = source_controls(sample(), 'current', 101)
        synth.set_controls(controls)
        synth.render()
        self.assertTrue(0 < synth.gate < .1)
        for _ in range(40):
            synth.render()
        self.assertEqual(synth.gate, 1)


if __name__ == '__main__':
    unittest.main()
