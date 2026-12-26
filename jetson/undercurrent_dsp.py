"""Continuous dark drone and occasional recorded gurgles; no device access."""
import math
from pathlib import Path
import wave

import numpy as np
from scipy import signal

from pink_noise_dsp import BLOCK, RATE, PEAK_LIMIT, PinkSource, biquad, number


def load_material(path):
    with wave.open(str(Path(path).expanduser()), 'rb') as stream:
        if (stream.getnchannels(),stream.getsampwidth(),stream.getframerate()) != (1,2,RATE):
            raise ValueError('Material must be 48 kHz mono 16-bit PCM WAV')
        frames=stream.getnframes()
        if not RATE <= frames <= RATE*180:
            raise ValueError('Material must be between one and 180 seconds')
        data=np.frombuffer(stream.readframes(frames),dtype='<i2').astype(np.float64)/32768.
    if len(data)!=frames:
        raise ValueError('Truncated audio material')
    data-=np.mean(data)
    rms=float(np.sqrt(np.mean(data**2)))
    if rms < 1e-5:
        raise ValueError('Audio material is silent')
    return data*min(12.,.075/rms)


def loop_table(data):
    count=min(RATE//2,len(data)//4)
    # A half-second crossfade at the seam; preserve continuous reading.
    phase=np.linspace(0,math.pi/2,count)
    join=data[-count:]*np.cos(phase)+data[:count]*np.sin(phase)
    return np.concatenate((data[count:-count],join))


def interpolate(data, positions):
    positions=positions % len(data)
    low=positions.astype(np.int64)
    mix=positions-low
    return data[low]*(1-mix)+data[(low+1)%len(data)]*mix


class VisualResponse:
    """Smoothed visual change, hysteresis and a cooldown; no periodic events."""
    def __init__(self):
        self.raw=self.fast=self.slow=None
        self.clock=0.
        self.score=self.level=self.quiet_s=0.
        self.armed=True
        self.last_trigger=-math.inf
        self.last_feature=None

    def set_inputs(self,brightness,weights=None,saturation=None):
        if brightness is None:
            self.raw=self.fast=self.slow=None
            self.armed=True
            self.quiet_s=0.
            return
        self.raw=np.array([brightness,*weights,saturation],dtype=np.float64)
        if self.fast is None:
            # Startup/recovery establishes a baseline, never an event.
            self.fast=self.raw.copy()
            self.slow=self.raw.copy()

    def update(self,duration):
        self.clock+=duration
        trigger=False
        self.score=0.
        if self.raw is not None:
            self.fast+=(self.raw-self.fast)*(1-math.exp(-duration/.65))
            self.slow+=(self.raw-self.slow)*(1-math.exp(-duration/4.))
            delta=np.abs(self.fast-self.slow)
            scores={'brightness':float(delta[0]/.035)}
            if min(self.fast[0],self.slow[0])>=.04:
                scores.update(color=float(sum(delta[1:4])/.08),
                              saturation=float(delta[4]/.06))
            feature=max(scores,key=scores.get)
            self.score=min(8.,scores[feature])
            self.quiet_s=self.quiet_s+duration if self.score<.35 else 0.
            if self.quiet_s>=2.:
                self.armed=True
            if self.armed and self.score>=1.:
                self.armed=False
                self.quiet_s=0.
                # A change inside cooldown is consumed, not queued for later.
                if self.clock-self.last_trigger>=12.:
                    trigger=True
                    self.last_trigger=self.clock
                    self.last_feature=feature
        target=min(1.,max(0.,(self.score-.18)/1.8))
        self.level+=(target-self.level)*(1-math.exp(-duration/(.5 if target>self.level else 5.)))
        return trigger

    def details(self):
        return dict(visual_change_score=round(self.score,4),activity_envelope=round(self.level,4),
                    trigger_armed=self.armed,trigger_cooldown_s=round(max(0.,12.-(self.clock-self.last_trigger)),2),
                    last_trigger_feature=self.last_feature,
                    last_trigger_at_s=round(self.last_trigger,3) if math.isfinite(self.last_trigger) else None)


class UndercurrentSynth:
    def __init__(self,output_gain=.9,seed=None,water_path=None,bubble_path=None,reactive=False,small_speaker=False,slow_motion=False):
        if type(reactive) is not bool:
            raise ValueError('reactive must be a JSON boolean')
        self.reactive=reactive
        if type(small_speaker) is not bool:
            raise ValueError('small_speaker must be a JSON boolean')
        self.small_speaker=small_speaker
        if type(slow_motion) is not bool:
            raise ValueError('slow_motion must be a JSON boolean')
        self.slow_motion=slow_motion
        self.motion_gain=1.
        self.motion_cutoff_hz=None
        self.motion_z=np.zeros(2)
        self.response=VisualResponse()
        self.bed_gain=1.
        self.output_gain=number(output_gain,0,1)
        self.rng=np.random.default_rng(seed)
        self.source=PinkSource(seed)
        self.current=dict(cutoff_hz=510.,color_hz=260.,color_gain_db=2.,resonance_q=.8)
        self.target=dict(self.current)
        self.valid,self.gate=False,0.
        self.frames=0
        self.water=self.bubbles=None
        self.asset_warnings=[]
        for kind,path in [('water',water_path),('bubbles',bubble_path)]:
            if path:
                try:
                    data=load_material(path)
                    setattr(self,kind,loop_table(data) if kind=='water' else data)
                except (OSError,ValueError,wave.Error,EOFError) as exc:
                    self.asset_warnings.append(kind+': '+str(exc))
            else:
                self.asset_warnings.append(kind+': no file configured; synthesized fallback')
        self.water_position=0.
        self.gurgle=None
        self.total_waves=0  # Compatibility with the offline preview renderer.
        self.next_gurgle=4.
        self.hp_b,self.hp_a=signal.butter(2,85,btype='highpass',fs=RATE)
        self.dark_b,self.dark_a=biquad('lowpass',1000.,.707)
        self.hp_z,self.eq_z,self.lp_z,self.dark_z=[np.zeros(2) for _ in range(4)]
        self.body_sos=signal.butter(2,[380.,1050.],btype='bandpass',fs=RATE,output='sos')
        self.body_z=np.zeros((len(self.body_sos),2))
        self.phases=self.rng.uniform(0,2*math.pi,3)

    def set_controls(self,controls):
        self.valid=controls is not None
        if controls is None:
            self.response.set_inputs(None)
            return
        brightness=number(controls['brightness01'],0,1)
        saturation=number(controls['saturation01'],0,1)
        rgb=[number(x,0,1) for x in controls['rgb01']]
        if len(rgb)!=3:
            raise ValueError('RGB must have three channels')
        total=sum(rgb)
        weights=[x/total for x in rgb] if total>.01 else [1/3]*3
        self.response.set_inputs(brightness,weights,saturation)
        center=math.exp(sum(w*math.log(f) for w,f in zip(weights,(170.,260.,420.))))
        tj=number(controls['tj_c'],0,100)
        self.target.update(cutoff_hz=360*(850/360)**brightness,color_hz=center,
                           color_gain_db=1.5+2.5*saturation,
                           resonance_q=.72+.3*min(1.,max(0.,(tj-35)/30)))

    def _gurgle(self,start):
        duration=float(self.rng.uniform(2.6,4.5))
        event=dict(start=start,duration=duration,frequency=float(self.rng.uniform(165,235)),filter_z=np.zeros(2))
        if self.bubbles is not None:
            speed=float(self.rng.uniform(.62,.78))
            frames=min(len(self.bubbles),int(duration*RATE*speed))
            event['duration']=frames/(RATE*speed)
            offset=int(self.rng.integers(0,max(1,len(self.bubbles)-frames)))
            source=self.bubbles[offset:offset+frames].copy()
            rms=float(np.sqrt(np.mean(source**2)))
            source*=min(4.,.13/max(rms,.001))
            event.update(source=source,speed=speed)
        self.gurgle=event
        self.total_waves+=1
        if not self.reactive:
            self.next_gurgle=start+float(self.rng.uniform(22,38))

    def render(self,count=BLOCK):
        duration=count/RATE
        triggered=self.response.update(duration) if self.reactive else False
        activity=self.response.level if self.reactive else 1.
        for key,target in self.target.items():
            alpha=1-math.exp(-duration/(5. if key=='resonance_q' else 2.))
            if key.endswith('_hz'):
                self.current[key]=math.exp(math.log(self.current[key])*(1-alpha)+math.log(target)*alpha)
            else:
                self.current[key]+=alpha*(target-self.current[key])
        start=self.frames/RATE
        time=start+np.arange(count)/RATE
        noise=self.source.render(count)
        # Retain the older swell only outside reactive/slow-motion profiles.
        swell=1. if self.reactive or self.slow_motion else .86+.12*np.sin(2*math.pi*.019*time)+.07*np.sin(2*math.pi*.031*time+1.1)
        drift=np.zeros(count)
        for i,freq in enumerate((109.,151.3,207.)):
            phase=2*math.pi*freq*time+self.phases[i]+.8*np.sin(2*math.pi*(.041+i*.009)*time+i)
            drift+=(.027-i*.004)*(np.sin(phase)+.45*np.sin(2*phase+.4))
        if self.reactive:
            drift*=.6+.4*activity
        bed=.6*noise+drift
        if self.water is not None:
            bed+=.92*interpolate(self.water,self.water_position+np.arange(count)*.78)
            self.water_position=(self.water_position+count*.78)%len(self.water)
        else:
            bed+=.65*noise
        self.bed_gain=.65+.35*activity if self.reactive else 1.
        bed*=swell*self.bed_gain
        if self.slow_motion:
            # Independent, slowly drifting amplitude/filter cycles affect only
            # the bed. Visual events remain audible during a quiet trough.
            phase=2*math.pi*(time+8.)/59.+.4*np.sin(2*math.pi*time/127.)
            motion=.025+.975*np.clip(.5+.5*np.cos(phase),0.,1.)**2.5
            if self.reactive:
                motion=np.maximum(motion,.35*activity)
            self.motion_gain=float(motion[-1])
            middle=start+duration/2
            opening=.5+.5*math.sin(2*math.pi*middle/83.+.35*math.sin(2*math.pi*middle/149.)-2.)
            self.motion_cutoff_hz=340.*(1000./340.)**opening
            b,a=biquad('lowpass',self.motion_cutoff_hz,.707)
            bed,self.motion_z=signal.lfilter(b,a,bed,zi=self.motion_z)
            bed*=motion
        if self.gurgle and start>=self.gurgle['start']+self.gurgle['duration']:
            self.gurgle=None
        due=triggered if self.reactive else self.next_gurgle < start+duration
        if self.valid and due and self.gurgle is None:
            self._gurgle(start if self.reactive else max(start,self.next_gurgle))
        foreground=np.zeros(count)
        if self.gurgle:
            event=self.gurgle
            age=np.maximum(0.,time-event['start'])
            progress=np.clip(age/event['duration'],0,1)
            envelope=np.sin(math.pi*progress)**2
            envelope*=time>=event['start']
            if 'source' in event:
                positions=age*RATE*event['speed']
                foreground=interpolate(event['source'],positions)
                foreground*=positions < len(event['source'])-1
                foreground*=1.35*envelope
            else:
                phase=2*math.pi*event['frequency']*age+3*np.sin(2*math.pi*2.4*age)
                pulses=(.5+.5*np.sin(2*math.pi*2.1*age))**2
                foreground=.16*envelope*pulses*(np.sin(phase)+.4*np.sin(2*phase))
            if self.reactive:
                # Each triggered gurgle closes back down into the liquid bed.
                cutoff=260.+520.*math.exp(-max(0.,start-event['start'])/.8)
                b,a=biquad('lowpass',cutoff,.9)
                foreground,event['filter_z']=signal.lfilter(b,a,foreground,zi=event['filter_z'])
            bed*=1-.22*envelope
        samples=bed+foreground
        self.frames+=count
        samples,self.hp_z=signal.lfilter(self.hp_b,self.hp_a,samples,zi=self.hp_z)
        b,a=biquad('peak',self.current['color_hz'],.75,self.current['color_gain_db'])
        samples,self.eq_z=signal.lfilter(b,a,samples,zi=self.eq_z)
        cutoff=self.current['cutoff_hz']
        if self.reactive:
            cutoff=max(320.,cutoff*(.8+.2*activity))
        b,a=biquad('lowpass',cutoff,self.current['resonance_q'])
        samples,self.lp_z=signal.lfilter(b,a,samples,zi=self.lp_z)
        samples,self.dark_z=signal.lfilter(self.dark_b,self.dark_a,samples,zi=self.dark_z)
        if self.small_speaker:
            # Rebalance the existing water texture into the tested speaker band.
            # Apply before the existing limiter; no independent tone generator.
            body,self.body_z=signal.sosfilt(self.body_sos,samples,zi=self.body_z)
            samples=.5*samples+4.5*body
        if not np.isfinite(samples).all():
            raise RuntimeError('Nonfinite undercurrent audio; restart muted')
        old=self.gate
        step=duration/.25
        self.gate=min(1.,old+step) if self.valid else max(0.,old-step)
        return PEAK_LIMIT*np.tanh(samples*self.output_gain/PEAK_LIMIT)*np.linspace(old,self.gate,count)

    def details(self):
        result=dict(drone_continuous=True,gurgles_played=self.total_waves,
                    active_gurgles=int(self.gurgle is not None),
                    next_gurgle_in_s=None if self.reactive else round(max(0.,self.next_gurgle-self.frames/RATE),2),
                    response_mode='sensor_changes' if self.reactive else 'timed',
                    small_speaker=self.small_speaker,
                    slow_motion=self.slow_motion,
                    bed_motion_gain=round(self.motion_gain,4),
                    bed_filter_hz=round(self.motion_cutoff_hz,1) if self.motion_cutoff_hz is not None else None,
                    bed_presence='quiet' if self.motion_gain<.1 else 'present',
                    bed_gain=round(self.bed_gain,4),
                    water_asset_loaded=self.water is not None,bubble_asset_loaded=self.bubbles is not None,
                    asset_warnings=list(self.asset_warnings))
        if self.reactive:
            result.update(self.response.details())
        return result
