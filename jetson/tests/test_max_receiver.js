// Exercise the production Max JS protocol in a small host shim; native Max is tested separately.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
let now = 100000, published = {}, sent = [];
const context = {
    Date: {now: () => now}, Math, Number, JSON, isFinite,
    messnamed: (name, value) => { published[name] = value; },
    outlet: (port, ...args) => { if (port === 1) sent.push(args); },
    Task: function(fn) {this.repeat = () => {}; this.cancel = () => {};},
};
vm.createContext(context);
vm.runInContext(fs.readFileSync('max/jetson_receiver.js', 'utf8'), context);
function sample(seq, session='one', enabled=true, tj=46) {
    context.messagename = '/cultureloop/jetson/sample';
    context.anything(JSON.stringify({v:1,session,seq,utc:'2026-11-12T00:00:00Z',
        vision:{brightness:100,motion:.02},thermal:{tj_c:tj},
        ai:{enabled,age_s:0,scene_distance:.1,inference_ms:8,requested_fps:5,effective_fps:4.8,capture_fps:15,state:'ai_fps'},
        work:{actual_ms:0,state:'ai_fps',command_seq:10,target_error_c:.2,rate_limit:'none'}}));
}
sample(1);
context.control('ai_fps', 5);
assert.equal(sent.at(-1)[3], 'ai_fps'); assert.equal(sent.at(-1)[4], 5);
assert.equal(published['jetson.ai_actual_fps'], 4.8);
assert.equal(published['jetson.ai_distance.valid'], 1);
const before = sent.length;
context.control('ai_fps', 16); context.control('ai_target', NaN);
assert.equal(sent.length, before);
context.control('ai_target', 47);
assert.equal(sent.at(-1)[3], 'ai_target');
context.control('gpu_duty', 50);
assert.equal(sent.at(-1)[3], 'gpu_duty'); assert.equal(sent.at(-1)[4], 50);
const beforeInvalidGPU = sent.length;
context.control('gpu_duty', 101); context.control('gpu_target', 66);
assert.equal(sent.length, beforeInvalidGPU);
context.control('gpu_target', 60);
assert.equal(sent.at(-1)[3], 'gpu_target');
now += 1000; sample(2, 'one', false);
assert.equal(published['jetson.ai_distance.valid'], 0);
sample(1); assert.equal(published['jetson.seq'], 2);
now += 6000; context.tick();
assert.equal(sent.at(-1)[3], 'off'); assert.equal(published['jetson.stale'], 1);
sample(1,'two'); sample(99,'one'); assert.equal(published['jetson.seq'], 1);
now += 6000; sample(1,'three',true,55);
const at55 = published['jetson.temperature01'];
now += 6000; sample(2,'three',true,60);
assert.ok(published['jetson.temperature01'] > at55);
assert.ok(published['jetson.temperature01'] < 1, '60 C must retain headroom for sound control');
context.notifydeleted(); assert.equal(sent.at(-1)[3], 'off');
console.log('Max JS: AI rate, target, bounds, stale shutdown, disabled AI validity, sequence/session checks passed.');
