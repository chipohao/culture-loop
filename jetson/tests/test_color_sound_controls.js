const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
let now=100000, seq=0, outputs={};
function Clock(){return new Date(now);}
Clock.now=()=>now;
const ctx={Date:Clock,Math,Number,isFinite,
    outlet:(port,key,value)=>{outputs[key]=value;},
    Task:function(){this.repeat=()=>{};this.cancel=()=>{};}};
vm.createContext(ctx);
vm.runInContext(fs.readFileSync('max/color_sound_controls.js','utf8'),ctx);
function frame(overrides={}) {
    ctx.sequence(++seq);ctx.source_stale(0);
    const v={brightness:128,red:100,green:100,blue:100,saturation:0,
        contrast:.5,motion:.003,clipped:0,temperature:46,...overrides};
    for(const k of Object.keys(v)){ctx.validity(k,1);ctx[k](v[k]);}
}
function captureReference(){
    ctx.calibrate();
    for(let i=0;i<6;i++){now+=1000;frame();}
    assert.ok(ctx.baseline);
}
frame();assert.equal(outputs.fresh,1);assert.equal(outputs.contrast_valid,0);
assert.equal(outputs.noise_mix,0);assert.equal(outputs.contrast_loss_display,'—');
const initialPitch=outputs.pitch_hz;
const spectra=[];
for(const color of ['red','green','blue']) {
    const rgb={red:0,green:0,blue:0,saturation:255};rgb[color]=255;
    now+=1000;frame(rgb);
    assert.equal(outputs.pitch_hz,initialPitch,'same brightness preserves pitch across colors');
    for(const c of ['red','green','blue']) assert.equal(outputs[c+'_gain'],c===color?.4:0);
    spectra.push([color,outputs.red_gain,outputs.green_gain,outputs.blue_gain]);
}
frame({red:101,green:100,blue:99,saturation:3});
assert.ok(Math.abs(outputs.red_gain-outputs.blue_gain)<1e-12,'near gray must not amplify hue noise');
captureReference();assert.equal(outputs.contrast_valid,1);assert.equal(outputs.contrast_loss,0);
now+=1000;frame({contrast:.25});assert.equal(outputs.contrast_loss,.5);assert.equal(outputs.noise_mix,.125);
frame({contrast:.75});assert.equal(outputs.contrast_loss,-.5);assert.equal(outputs.noise_mix,0);
frame({motion:.2});assert.equal(outputs.contrast_valid,0);assert.equal(outputs.noise_mix,0);
frame({clipped:.04});assert.equal(outputs.color_valid,0);assert.equal(outputs.contrast_valid,0);
frame();assert.equal(outputs.contrast_valid,1);
ctx.source_stale(1);assert.equal(ctx.baseline,null);assert.equal(outputs.fresh,0);
ctx.source_stale(0);assert.equal(outputs.fresh,0);
frame();ctx.calibrate();now+=1000;frame({contrast:.01});assert.equal(ctx.baseline,null);assert.equal(ctx.calibration,null);
captureReference();ctx.sequence(1);seq=1;assert.equal(ctx.baseline,null,'camera session restart must clear reference');
captureReference();now+=5000;ctx.tick();assert.equal(outputs.fresh,0);assert.equal(outputs.contrast_valid,0);
// No stale message: a receiver disappearing must still erase its old reference.
assert.equal(ctx.baseline,null);
frame();ctx.calibrate();now+=11000;ctx.tick();assert.equal(ctx.calibration,null);
frame({red:1e6,green:-100,blue:0,saturation:500});
const sum=outputs.red_gain+outputs.green_gain+outputs.blue_gain;
assert.ok(sum>=0 && sum<=.40000001);
ctx.notifydeleted();assert.equal(outputs.fresh,0);
console.log(JSON.stringify({result:'pass',spectra,checks:['color at fixed brightness','neutral hue noise','stable reference','relative contrast loss','clipping and motion gate','stale and session reset','poor baseline rejection','bounded mix']}));
