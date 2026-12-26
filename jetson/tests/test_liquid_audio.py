import unittest

import numpy as np
from scipy import signal

from liquid_noise_dsp import LiquidSynth
from pink_noise_dsp import BLOCK, RATE, PEAK_LIMIT
from run_pink_audio import make_synth


def controls(brightness=.5):
    return dict(brightness01=brightness,rgb01=[.56,.48,.46],saturation01=.25,tj_c=46.)


def render(synth, seconds):
    return np.concatenate([synth.render() for _ in range(int(seconds*RATE/BLOCK))])


class LiquidTests(unittest.TestCase):
    def test_old_default_and_invalid_style(self):
        from pink_noise_dsp import PinkSynth
        self.assertIsInstance(make_synth('pink',.8),PinkSynth)
        self.assertIsInstance(make_synth('liquid',.8),LiquidSynth)
        with self.assertRaises(ValueError):
            make_synth('unknown',.8)

    def test_starts_muted_and_fades_to_zero_on_stale_data(self):
        synth=LiquidSynth(seed=42)
        self.assertTrue(np.array_equal(synth.render(),np.zeros(BLOCK)))
        synth.set_controls(controls())
        live=render(synth,8)
        self.assertGreater(float(np.std(live)),.003)
        self.assertLessEqual(float(np.max(np.abs(live))),PEAK_LIMIT)
        synth.set_controls(None)
        faded=render(synth,.6)
        self.assertEqual(synth.gate,0.)
        self.assertTrue(np.array_equal(faded[-BLOCK:],np.zeros(BLOCK)))

    def test_gestures_are_intermittent_and_energy_reaches_small_speaker_band(self):
        synth=LiquidSynth(seed=20261115)
        synth.set_controls(controls())
        audio=render(synth,60)
        self.assertTrue(np.isfinite(audio).all())
        self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
        seconds=audio[:len(audio)//RATE*RATE].reshape(-1,RATE)
        rms=np.sqrt(np.mean(seconds**2,axis=1))
        self.assertGreater(np.quantile(rms,.9),np.quantile(rms,.1)*8)
        self.assertTrue(2 <= synth.total_waves <= 12)
        self.assertLessEqual(len(synth.waves),3)
        hz,power=signal.welch(audio,RATE,nperseg=8192)
        self.assertLess(power[hz<100].sum()/power.sum(),.1)
        self.assertGreater(power[(hz>=150)&(hz<=1600)].sum()/power.sum(),.7)
        self.assertLess(float(np.max(np.abs(np.diff(audio)))),.09)

    def test_brightness_changes_spectrum_and_extreme_controls_remain_bounded(self):
        centroids=[]
        for value in (0.,1.):
            synth=LiquidSynth(seed=7)
            synth.set_controls(controls(value))
            audio=render(synth,12)
            hz,power=signal.welch(audio,RATE,nperseg=8192)
            centroids.append(float(np.sum(hz*power)/np.sum(power)))
        self.assertGreater(centroids[1],centroids[0]*1.1)
        synth=LiquidSynth(seed=2)
        for i in range(500):
            c=controls(float(i%2));c['rgb01']=[1,0,0] if i%3 else [0,0,1]
            c['tj_c']=20 if i%2 else 80;c['saturation01']=float(i%2)
            synth.set_controls(c)
            block=synth.render()
            self.assertTrue(np.isfinite(block).all())
            self.assertLessEqual(float(np.max(np.abs(block))),PEAK_LIMIT)


if __name__=='__main__':
    unittest.main()
