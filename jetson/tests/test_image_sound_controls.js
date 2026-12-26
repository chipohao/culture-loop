const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
let now = 100000, outputs = {};
const context = {Date:{now:()=>now}, Math, Number, isFinite,
    outlet:(port,key,value)=>{outputs[key]=value;},
    Task:function(){this.repeat=()=>{}; this.cancel=()=>{};}};
vm.createContext(context);
vm.runInContext(fs.readFileSync('max/image_sound_controls.js','utf8'),context);
function frame(brightness=128,motion=.003,temperature=46) {
    context.source_stale(0);
    for (const field of ['brightness','motion','temperature']) context.validity(field,1);
    context.brightness(brightness);context.motion(motion);context.temperature(temperature);
}
context.tick(); assert.equal(outputs.fresh,0);
frame(58);const dark=outputs.pitch_hz;
now+=1000;frame(199);const light=outputs.pitch_hz;
assert.ok(light/dark>3, 'observed camera brightness excursion must span over an octave');
assert.equal(outputs.vibrato_pct,0, 'stationary noise should not cause vibrato');
frame(128,.42);assert.equal(outputs.vibrato_pct,8);assert.equal(outputs.vibrato_hz,8);
frame(-100,-1,0);assert.equal(outputs.pitch_hz,110);assert.equal(outputs.harmonics,.05);
frame(1000,1,200);assert.equal(outputs.pitch_hz,880);assert.equal(outputs.harmonics,1);
now+=5000;context.tick();assert.equal(outputs.fresh,0, 'receiver disappearance must mute without a stale message');
context.validity('brightness',1);assert.equal(outputs.fresh,0);
frame();assert.equal(outputs.fresh,1);
context.validity('motion',0);assert.equal(outputs.fresh,0);
context.validity('motion',1);assert.equal(outputs.fresh,0,'validity alone must not revive a removed reading');
context.motion(.03);assert.equal(outputs.fresh,1);
context.temperature(NaN);assert.equal(outputs.fresh,0);
frame();context.source_stale(1);assert.equal(outputs.fresh,0);
context.source_stale(0);assert.equal(outputs.fresh,0, 'fresh flag must wait for new field values');
frame();assert.equal(outputs.fresh,1);context.notifydeleted();assert.equal(outputs.fresh,0);
console.log(JSON.stringify({result:'pass',observed_brightness:[58,199],pitch_hz:[dark,light],tests:['audible pitch range','motion floor and limits','bounded parameters','expiry','invalid input','stale recovery','shutdown']}));
