// Smoke test the Max V8 scheduler with a virtual clock and file-backed Dict.
const fs = require("node:fs");
const path = require("node:path");
const vm = require("node:vm");
const assert = require("node:assert/strict");

let time = 1700000000000;
const notes = [];
const noop = () => {};
class Clock extends Date { static now() { return time; } }
const c = vm.createContext({
    Date: Clock, patcher: { filepath: path.join(__dirname, "CultureLoop_主控.maxpat") },
    Global: class {}, Task: class { repeat() {} schedule() {} cancel() {} },
    Dict: class {
        import_json(file) { this.str = fs.readFileSync(file, "utf8"); }
        stringify() { return this.str; }
    },
    File: class { constructor(file) { this.isopen = fs.existsSync(file); } close() {} },
    messnamed: noop, setinletassist: noop, setoutletassist: noop, post: noop,
    arrayfromargs: args => Array.from(args),
    outlet: (n, ...args) => { if (n < 4) notes.push(args); }
});
vm.runInContext(fs.readFileSync(path.join(__dirname, "cl_conductor.js"), "utf8"), c);
assert.equal(c.initCore(), "");
assert.equal(c.state.source, "manual");
assert.ok(c.M.speech.every(s => fs.existsSync(path.join(__dirname, s.path))));
c.manual(0.7);
assert.equal(c.state.target, 0.7);
c.camera(JSON.stringify({session:"test", seq:1, vision:{motion:0.09, round_candidates:5}}));
assert.ok(c.cam.motion > 0);
c.source(0);
c.sim("speed", 60);
c.sim("play");
for (let i = 0; i < 1500; i++) { time += 20; c.tickBody(); }
assert.ok(c.data.sim.a > 0.9);
assert.ok(notes.some(args => JSON.stringify(args).includes(".wav")));
console.log("Scheduler OK: manual input, camera, control ramp and playback events.");
