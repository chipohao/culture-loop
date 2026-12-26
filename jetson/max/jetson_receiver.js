autowatch = 1;
inlets = 1;
outlets = 2;

var prefix = "/cultureloop/jetson";
var controller = "max-" + Date.now() + "-" + Math.floor(Math.random() * 100000);
var commandSequence = 0;
var mode = "off";
var value = 0;
var lastReceived = 0;
var session = "";
var sequence = -1;
var retiredSessions = [];
var armed = false;
var smoothed = {};

function publish(name, value) {
    messnamed("jetson." + name, value);
    outlet(0, name, value);
}

function numeric(name, value) {
    var valid = typeof value === "number" && isFinite(value);
    publish(name + ".valid", valid ? 1 : 0);
    if (valid) {
        publish(name, value);
    }
    return valid;
}

function control(name, amount) {
    amount = Number(amount);
    if (name === "off") {
        amount = 0;
    } else if (name === "load") {
        if (!isFinite(amount) || amount < 0 || amount > 40) return;
    } else if (name === "target" || name === "ai_target" || name === "gpu_target") {
        if (!isFinite(amount) || amount < 35 || amount > 65) return;
    } else if (name === "ai_fps") {
        if (!isFinite(amount) || amount < 0 || amount > 15) return;
    } else if (name === "gpu_duty") {
        if (!isFinite(amount) || amount < 0 || amount > 100) return;
    } else {
        return;
    }
    mode = name;
    value = amount;
    armed = name !== "off";
    sendControl();
}

function sendControl() {
    commandSequence += 1;
    outlet(1, prefix + "/control/set", controller, commandSequence, mode, value);
}

function tick() {
    var age = lastReceived ? (Date.now() - lastReceived) / 1000 : -1;
    var stale = age < 0 || age >= 5;
    publish("age_s", age);
    publish("stale", stale ? 1 : 0);
    if (stale) {
        publish("attenuation.valid", 0);
        publish("ai_distance.valid", 0);
        if (armed) {
            mode = "off";
            value = 0;
            armed = false;
            sendControl();
        }
    } else if (armed) {
        sendControl();
    }
}

function anything() {
    if (messagename !== prefix + "/sample" || arguments.length !== 1) return;
    var sample;
    try {
        sample = JSON.parse(arguments[0]);
    } catch (error) {
        return;
    }
    if (sample.v !== 1 || typeof sample.session !== "string" ||
        typeof sample.seq !== "number" || !isFinite(sample.seq) ||
        sample.seq < 1 || sample.seq % 1 || !sample.vision || !sample.thermal) return;
    if (retiredSessions.indexOf(sample.session) >= 0) return;
    if (sample.session !== session) {
        if (session) retiredSessions.push(session);
        if (retiredSessions.length > 16) retiredSessions.shift();
        session = sample.session;
        sequence = -1;
        smoothed = {};
    }
    if (sample.seq <= sequence) return;
    var now = Date.now();
    var elapsed = lastReceived ? Math.max(0, (now - lastReceived) / 1000) : 0;
    if (elapsed >= 5) smoothed = {};
    sequence = sample.seq;
    lastReceived = now;
    publish("stale", 0);
    publish("seq", sequence);
    publish("utc", sample.utc);
    var vision = sample.vision;
    var fields = ["brightness", "red", "green", "blue", "saturation", "contrast", "motion", "clipped_fraction",
        "objects", "object_area", "round_candidates", "triangles", "rectangles", "ellipses", "polygons",
        "edge_density", "texture_entropy", "mean_circularity", "top_class", "top_confidence", "object_x", "object_y"];
    for (var i = 0; i < fields.length; i++) numeric(fields[i], vision[fields[i]]);
    numeric("tj_c", sample.thermal.tj_c);
    numeric("cpu_c", sample.thermal.cpu_c);
    numeric("gpu_c", sample.thermal.gpu_c);
    numeric("attenuation", sample.attenuation);
    var ai = sample.ai;
    var aiFresh = ai && ai.enabled !== false && typeof ai.age_s === "number" && ai.age_s <= 2;
    numeric("ai_distance", aiFresh ? ai.scene_distance : null);
    numeric("ai_ms", aiFresh ? ai.inference_ms : null);
    numeric("ai_requested_fps", ai ? ai.requested_fps : null);
    numeric("ai_actual_fps", ai ? ai.effective_fps : null);
    numeric("capture_fps", ai ? ai.capture_fps : null);
    numeric("gpu_operations_fps", ai ? ai.operations_fps : null);
    numeric("gpu_busy_fraction", ai ? ai.busy_fraction : null);
    publish("ai_state", ai ? ai.state : "unavailable");
    if (sample.work) {
        numeric("work_ms", sample.work.actual_ms);
        publish("work_state", sample.work.state);
        publish("command_seq", sample.work.command_seq === undefined ? -1 : sample.work.command_seq);
        numeric("target_error_c", sample.work.target_error_c);
        publish("rate_limit", sample.work.rate_limit || "none");
        numeric("gpu_duty", sample.work.gpu_duty);
        numeric("fan_pwm", sample.work.fan_pwm);
    }
    // These ranges are editable sound-control scales, not biological calibration.
    var controls = {
        brightness01: typeof vision.brightness === "number" ? vision.brightness / 255 : null,
        motion01: typeof vision.motion === "number" ? vision.motion / .1 : null,
        temperature01: typeof sample.thermal.tj_c === "number" ? (sample.thermal.tj_c - 40) / 25 : null
    };
    for (var name in controls) {
        if (typeof controls[name] !== "number" || !isFinite(controls[name])) continue;
        var target = Math.max(0, Math.min(1, controls[name]));
        var alpha = 1 - Math.exp(-elapsed / 2);
        smoothed[name] = smoothed[name] === undefined ? target : smoothed[name] + alpha * (target - smoothed[name]);
        publish(name, smoothed[name]);
    }
}

var ticker = new Task(tick, this);
ticker.interval = 1000;
ticker.repeat();

function notifydeleted() {
    mode = "off";
    value = 0;
    sendControl();
    ticker.cancel();
}
