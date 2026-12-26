autowatch = 1;
inlets = 1;
outlets = 1;

// This patch listens to the existing receiver; it never opens another UDP port.
var readings = {}, updated = {}, validityFlags = {}, streamStale = true;
var fields = ["brightness", "motion", "temperature"];

function bounded(value, low, high) {
    return Math.max(low, Math.min(high, value));
}

function reading(name, value) {
    if (typeof value !== "number" || !isFinite(value)) {
        delete readings[name];
        delete updated[name];
    } else {
        readings[name] = value;
        updated[name] = Date.now();
    }
    tick();
}
function brightness(value) { reading("brightness", value); }
function motion(value) { reading("motion", value); }
function temperature(value) { reading("temperature", value); }

function validity(name, flag) {
    // A new valid flag alone cannot revive an old reading.
    validityFlags[name] = Number(flag) === 1;
    if (!validityFlags[name]) delete updated[name];
    tick();
}

function source_stale(flag) {
    streamStale = Number(flag) !== 0;
    if (streamStale) updated = {};
    tick();
}

function tick() {
    var now = Date.now(), ready = !streamStale;
    for (var i = 0; i < fields.length; i++) {
        var f = fields[i];
        if (!validityFlags[f] || updated[f] === undefined ||
            now - updated[f] >= 5000 || now < updated[f]) ready = false;
    }
    outlet(0, "fresh", ready ? 1 : 0);
    outlet(0, "status", ready ? "資料更新中" : "等待資料／欄位無效");
    if (!ready) return;

    var light = bounded(readings.brightness / 255, 0, 1);
    // Subtract a small image-noise floor, then reach full modulation at 0.12.
    var movement = bounded((readings.motion - 0.005) / 0.115, 0, 1);
    var heat = bounded((readings.temperature - 40) / 25, 0, 1);
    outlet(0, "brightness", readings.brightness);
    outlet(0, "motion", readings.motion);
    outlet(0, "temperature", readings.temperature);
    outlet(0, "pitch_hz", 110 * Math.pow(8, light));
    outlet(0, "vibrato_hz", 2 + 6 * movement);
    outlet(0, "vibrato_pct", 8 * movement);
    outlet(0, "harmonics", 0.05 + 0.95 * heat);
}

var timer = new Task(tick, this);
timer.interval = 100;
timer.repeat();

function notifydeleted() {
    outlet(0, "fresh", 0);
    timer.cancel();
}
