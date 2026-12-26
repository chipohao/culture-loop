from pathlib import Path
import tempfile
import unittest
import wave

import numpy as np
from scipy import signal

from pink_noise_dsp import BLOCK,RATE,PEAK_LIMIT
from undercurrent_dsp import UndercurrentSynth,VisualResponse,load_material,loop_table,interpolate
from run_pink_audio import make_synth


def controls():
    return dict(brightness01=.5,rgb01=[.56,.48,.46],saturation01=.25,tj_c=46.)


def render(synth,seconds):
    return np.concatenate([synth.render() for _ in range(int(seconds*RATE/BLOCK))])


class UndercurrentTests(unittest.TestCase):
    def test_slow_motion_creates_quiet_intervals_without_scheduling_bubbles(self):
        synth=make_synth('undercurrent',.9,seed=20261115,
                         assets={'reactive':True,'small_speaker':True,'slow_motion':True})
        synth.set_controls(controls())
        audio=render(synth,105)
        seconds=audio[:len(audio)//RATE*RATE].reshape(-1,RATE)
        rms=np.sqrt(np.mean(seconds**2,axis=1))[1:]
        self.assertTrue(np.isfinite(audio).all())
        self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
        self.assertGreater(int(np.sum(rms<.003)),15)
        self.assertGreater(float(np.quantile(rms,.9)),.012)
        self.assertGreater(float(np.quantile(rms,.9)/np.quantile(rms,.1)),15.)
        self.assertEqual(synth.total_waves,0)
        self.assertTrue(synth.details()['slow_motion'])
        with self.assertRaises(ValueError):
            make_synth('undercurrent',.9,assets={'slow_motion':'true'})

    def test_visual_gurgle_is_not_muted_by_slow_bed_trough(self):
        synth=UndercurrentSynth(seed=20261115,reactive=True,small_speaker=True,slow_motion=True)
        synth.set_controls(controls())
        quiet=render(synth,20)
        self.assertEqual(synth.details()['bed_presence'],'quiet')
        changed=controls();changed['brightness01']=.8
        synth.set_controls(changed)
        active=render(synth,6)
        self.assertEqual(synth.total_waves,1)
        self.assertGreater(float(np.sqrt(np.mean(active**2))),float(np.sqrt(np.mean(quiet[-2*RATE:]**2)))*5.)
        self.assertLessEqual(float(np.max(np.abs(active))),PEAK_LIMIT)
        synth.set_controls(None)
        self.assertTrue(np.array_equal(render(synth,.6)[-BLOCK:],np.zeros(BLOCK)))
        synth.set_controls(changed)
        render(synth,3)
        self.assertEqual(synth.total_waves,1,'Recovery must not trigger a bubble')

    def test_small_speaker_rebalances_water_band_without_periodic_events(self):
        outputs=[]
        for small in (False,True):
            synth=make_synth('undercurrent',.9,seed=20261115,
                             assets={'reactive':True,'small_speaker':small})
            synth.set_controls(controls())
            audio=render(synth,12)
            self.assertTrue(np.isfinite(audio).all())
            self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
            self.assertEqual(synth.total_waves,0)
            outputs.append(audio[2*RATE:])
        band=[]
        for audio in outputs:
            hz,power=signal.welch(audio,RATE,nperseg=16384)
            band.append(float(np.sqrt(power[(hz>=400)&(hz<1000)].sum()*(hz[1]-hz[0]))))
        self.assertGreater(band[1],band[0]*2.5)
        self.assertLess(float(power[hz>2000].sum()/power.sum()),.01)
        self.assertTrue(synth.details()['small_speaker'])
        synth.set_controls(None)
        self.assertTrue(np.array_equal(render(synth,.6)[-BLOCK:],np.zeros(BLOCK)))
        with self.assertRaises(ValueError):
            make_synth('undercurrent',.9,assets={'small_speaker':'true'})

    def test_reactive_audio_recedes_when_stable_and_opens_on_change(self):
        synth=make_synth('undercurrent',.9,seed=20261115,assets={'reactive':True})
        synth.set_controls(controls())
        quiet=render(synth,20)
        self.assertEqual(synth.total_waves,0)
        changed=controls();changed['brightness01']=.8
        synth.set_controls(changed)
        active=render(synth,10)
        self.assertEqual(synth.total_waves,1)
        settled=render(synth,30)
        self.assertEqual(synth.total_waves,1)
        quiet_rms=float(np.sqrt(np.mean(quiet[-5*RATE:]**2)))
        active_rms=float(np.sqrt(np.mean(active[:6*RATE]**2)))
        settled_rms=float(np.sqrt(np.mean(settled[-5*RATE:]**2)))
        self.assertGreater(active_rms,quiet_rms*1.4)
        self.assertLess(settled_rms,active_rms*.8)
        self.assertEqual(synth.details()['response_mode'],'sensor_changes')
        self.assertIsNone(synth.details()['next_gurgle_in_s'])
        for audio in (quiet,active,settled):
            self.assertTrue(np.isfinite(audio).all())
            self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
        synth.set_controls(None)
        self.assertTrue(np.array_equal(render(synth,.6)[-BLOCK:],np.zeros(BLOCK)))
        synth.set_controls(controls())
        render(synth,5)
        self.assertEqual(synth.total_waves,1,'Recovery establishes a new baseline')
        with self.assertRaises(ValueError):
            make_synth('undercurrent',.9,assets={'reactive':'false'})

    def test_continuous_dark_bed_sparse_events_and_stale_mute(self):
        synth=make_synth('undercurrent',.9,seed=20261115)
        self.assertTrue(np.array_equal(synth.render(),np.zeros(BLOCK)))
        synth.set_controls(controls())
        audio=render(synth,80)
        self.assertTrue(np.isfinite(audio).all())
        self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
        seconds=audio[:len(audio)//RATE*RATE].reshape(-1,RATE)
        rms=np.sqrt(np.mean(seconds**2,axis=1))
        self.assertGreater(float(np.quantile(rms[1:],.1)),.015)
        self.assertTrue(2<=synth.total_waves<=5)
        hz,power=signal.welch(audio,RATE,nperseg=8192)
        self.assertLess(float(power[hz>1200].sum()/power.sum()),.02)
        synth.set_controls(None)
        fade=render(synth,.6)
        self.assertTrue(np.array_equal(fade[-BLOCK:],np.zeros(BLOCK)))

    def test_private_material_loading_loop_seam_and_missing_fallback(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)/'test.wav'
            t=np.arange(4*RATE)/RATE
            data=.1*np.sin(2*np.pi*181.3*t)+.04*np.sin(2*np.pi*303.7*t)
            with wave.open(str(path),'wb') as w:
                w.setnchannels(1);w.setsampwidth(2);w.setframerate(RATE)
                w.writeframes((data*32767).astype('<i2').tobytes())
            table=loop_table(load_material(path))
            across=interpolate(table,np.arange(len(table)-100,len(table)+100,dtype=float))
            self.assertLess(float(np.max(np.abs(np.diff(across)))),.015)
            synth=UndercurrentSynth(seed=3,water_path=path,bubble_path=path)
            synth.set_controls(controls())
            audio=render(synth,12)
            self.assertTrue(synth.details()['water_asset_loaded'])
            self.assertTrue(synth.details()['bubble_asset_loaded'])
            self.assertEqual(synth.asset_warnings,[])
            self.assertGreater(float(np.std(audio)),.02)
            self.assertLessEqual(float(np.max(np.abs(audio))),PEAK_LIMIT)
            missing=UndercurrentSynth(water_path=Path(folder)/'missing.wav')
            missing.set_controls(controls())
            self.assertFalse(missing.details()['water_asset_loaded'])
            self.assertGreater(float(np.std(render(missing,2))),.01)


class VisualResponseTests(unittest.TestCase):
    def tick(self,response,seconds):
        return sum(response.update(.05) for _ in range(round(seconds/.05)))

    def test_stationary_scene_and_small_noise_never_schedule_gurgles(self):
        response=VisualResponse()
        response.set_inputs(.5,[.4,.3,.3],.25)
        self.assertEqual(self.tick(response,60),0)
        rng=np.random.default_rng(4)
        events=0
        for _ in range(120):
            response.set_inputs(.5+rng.uniform(-.003,.003),[.4,.3,.3],.25+rng.uniform(-.004,.004))
            events+=self.tick(response,.5)
        self.assertEqual(events,0)
        self.assertLess(response.level,.05)

    def test_changes_trigger_once_and_cooldown_does_not_queue_events(self):
        response=VisualResponse()
        response.set_inputs(.5,[.4,.3,.3],.25)
        self.tick(response,3)
        response.set_inputs(.2,[.4,.3,.3],.25)
        self.assertEqual(self.tick(response,2),1)
        self.assertEqual(response.last_feature,'brightness')
        first=response.last_trigger
        response.set_inputs(None)
        self.tick(response,1)
        response.set_inputs(.2,[.4,.3,.3],.25)
        self.assertEqual(self.tick(response,1),0)
        response.set_inputs(.8,[.4,.3,.3],.25)
        self.assertEqual(self.tick(response,35),0,'A cooldown change must not fire later')
        self.assertEqual(response.last_trigger,first)
        response.set_inputs(.8,[.15,.25,.6],.25)
        self.assertEqual(self.tick(response,35),1)
        self.assertEqual(response.last_feature,'color')
