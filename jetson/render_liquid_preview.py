#!/usr/bin/env python3
"""Render a reproducible demo WAV without opening an audio or camera device."""
import argparse
import json
from pathlib import Path
import time
import wave

import numpy as np
from scipy import signal

from liquid_noise_dsp import LiquidSynth
from undercurrent_dsp import UndercurrentSynth
from pink_noise_dsp import BLOCK, RATE


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=60.)
    p.add_argument('--seed',type=int,default=20261115)
    p.add_argument('--style',choices=['liquid','undercurrent'],default='liquid')
    p.add_argument('--water-asset',type=Path)
    p.add_argument('--bubble-asset',type=Path)
    p.add_argument('--reactive',action='store_true')
    p.add_argument('--small-speaker',action='store_true')
    p.add_argument('--slow-motion',action='store_true')
    p.add_argument('--demo-events',action='store_true',help='Use labelled simulated visual changes at 12, 32 and 52 seconds')
    args=p.parse_args()
    if not 1 <= args.seconds <= 300:
        p.error('seconds must be between 1 and 300')
    if (args.reactive or args.demo_events or args.small_speaker or args.slow_motion) and args.style!='undercurrent':
        p.error('reactive/demo-events/small-speaker/slow-motion require --style undercurrent')
    if args.demo_events and not args.reactive:
        p.error('demo-events requires --reactive')
    synth=(UndercurrentSynth(seed=args.seed,water_path=args.water_asset,bubble_path=args.bubble_asset,
                            reactive=args.reactive,small_speaker=args.small_speaker,slow_motion=args.slow_motion)
           if args.style=='undercurrent' else LiquidSynth(seed=args.seed))
    synth.set_controls(dict(brightness01=.5,rgb01=[.56,.48,.46],saturation01=.25,tj_c=46.))
    total=int(args.seconds*RATE)
    started=time.monotonic()
    blocks=[]
    schedule=[(12,dict(brightness01=.22,rgb01=[.4,.15,.12],saturation01=.6,tj_c=46.)),
              (32,dict(brightness01=.7,rgb01=[.2,.35,.7],saturation01=.5,tj_c=46.)),
              (52,dict(brightness01=.45,rgb01=[.5,.45,.42],saturation01=.2,tj_c=46.))] if args.demo_events else []
    demo_inputs=list(schedule)
    triggers=[]
    for offset in range(0,total,BLOCK):
        if schedule and offset/RATE>=schedule[0][0]:
            _,controls=schedule.pop(0)
            synth.set_controls(controls)
        if offset >= total-int(.5*RATE):
            synth.set_controls(None)
        before=synth.total_waves
        blocks.append(synth.render(min(BLOCK,total-offset)))
        if synth.total_waves>before:
            triggers.append(dict(audio_time_s=round(offset/RATE,3),details=synth.details()))
    audio=np.concatenate(blocks)
    elapsed=time.monotonic()-started
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with wave.open(str(args.output),'wb') as output:
        output.setnchannels(1);output.setsampwidth(2);output.setframerate(RATE)
        output.writeframes((audio*32767).astype('<i2').tobytes())
    hz,power=signal.welch(audio,RATE,nperseg=8192)
    seconds=audio[:len(audio)//RATE*RATE].reshape(-1,RATE)
    rms=np.sqrt(np.mean(seconds**2,axis=1))
    result=dict(style=args.style,reactive=args.reactive,small_speaker=args.small_speaker,slow_motion=args.slow_motion,
                simulated_inputs=demo_inputs,triggers=triggers,
                seconds=args.seconds,seed=args.seed,render_seconds=elapsed,
                realtime_fraction=elapsed/args.seconds,peak=float(np.max(np.abs(audio))),
                rms=float(np.sqrt(np.mean(audio**2))),
                one_second_rms_p10_p50_p90=np.quantile(rms,[.1,.5,.9]).tolist(),
                one_second_rms=rms.tolist(),
                energy_below_100hz=float(power[hz<100].sum()/power.sum()),
                energy_150_to_1600hz=float(power[(hz>=150)&(hz<=1600)].sum()/power.sum()),
                events=synth.total_waves,
                energy_above_1200hz=float(power[hz>1200].sum()/power.sum()),
                synthesis=synth.details())
    args.output.with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__=='__main__':
    main()
