autowatch = 1;
inlets = 1;
outlets = 1;

// This patch listens to the existing receiver; it never opens another UDP port.
var readings = {}, updated = {}, validityFlags = {}, streamStale = true;
var fields = ["brightness", "motion", "temperature"];
var opticalFields = ["brightness", "contrast", "motion", "clipped"];
var baseline = null, calibration = null, previousSequence = null;
var opticsMessage = "未設定對比參照";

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
    if (name === "clipped") collectReference();
    tick();
}
function brightness(value) { reading("brightness", value); }
function motion(value) { reading("motion", value); }
function temperature(value) { reading("temperature", value); }
function red(value) { reading("red", value); }
function green(value) { reading("green", value); }
function blue(value) { reading("blue", value); }
function saturation(value) { reading("saturation", value); }
function contrast(value) { reading("contrast", value); }
function clipped(value) { reading("clipped", value); }

function sequence(value) {
    if (previousSequence !== null && value < previousSequence) reset_reference();
    previousSequence = value;
}

function freshFields(names) {
    var now = Date.now();
    if (streamStale) return false;
    for (var i=0; i<names.length; i++) {
        var name = names[i];
        if (!validityFlags[name] || updated[name] === undefined ||
            now-updated[name] >= 5000 || now < updated[name]) return false;
    }
    return true;
}

function opticsUsable() {
    return freshFields(opticalFields) && readings.brightness > 5 && readings.brightness < 245 &&
        readings.clipped <= .02 && readings.motion <= .03;
}

function median(values) {
    var a = values.slice().sort(function(a,b) {return a-b;});
    var i = Math.floor(a.length/2);
    return a.length%2 ? a[i] : (a[i-1]+a[i])/2;
}

function calibrate() {
    baseline = null;
    calibration = {started: Date.now(), rows:[]};
    opticsMessage = "記錄參照中：保持相機、背景與光源固定";
    tick();
}

function reset_reference() {
    baseline = calibration = null;
    opticsMessage = "未設定對比參照";
    tick();
}

function collectReference() {
    if (!calibration) return;
    if (!opticsUsable() || readings.contrast < .05) {
        calibration = null;
        opticsMessage = "參照未建立：請對焦、固定畫面並檢查光線";
        return;
    }
    calibration.rows.push({time:Date.now(),contrast:readings.contrast});
    var rows = calibration.rows;
    if (Date.now()-calibration.started < 5000 || rows.length < 5 || rows[rows.length-1].time-rows[0].time < 3500) return;
    var values = rows.map(function(r) {return r.contrast;});
    var center = median(values);
    if ((Math.max.apply(null,values)-Math.min.apply(null,values))/center > .15) {
        opticsMessage = "參照未建立：對比仍在變動，請固定後重試";
    } else {
        baseline = {contrast:center,utc:new Date().toISOString()};
        opticsMessage = "相對對比有效；尚未校正為混濁度";
    }
    calibration = null;
}

function validity(name, flag) {
    // A new valid flag alone cannot revive an old reading.
    validityFlags[name] = Number(flag) === 1;
    if (!validityFlags[name]) delete updated[name];
    tick();
}

function source_stale(flag) {
    streamStale = Number(flag) !== 0;
    if (streamStale) {
        updated = {};
        if (baseline || calibration) {
            baseline = calibration = null;
            opticsMessage = "資料曾中斷，請重設對比參照";
        }
    }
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
    if (!ready && baseline) {
        baseline = null;
        opticsMessage = "資料或必要欄位失效，請重設對比參照";
    }
    if (calibration && now-calibration.started > 10000) {
        calibration = null;
        opticsMessage = "參照未建立：有效樣本不足，請重試";
    }
    var opticsValid = ready && baseline !== null && opticsUsable();
    var loss = opticsValid ? 1-readings.contrast/baseline.contrast : 0;
    var noise = opticsValid ? .25*bounded(loss,0,1) : 0;
    outlet(0, "contrast_valid", opticsValid ? 1 : 0);
    outlet(0, "contrast_loss", loss);
    outlet(0, "contrast_loss_display", opticsValid ? loss.toFixed(3) : "—");
    outlet(0, "noise_mix", noise);
    outlet(0, "tone_mix", 1-noise);
    outlet(0, "optics_status", baseline && !opticsValid ? "對比暫停：畫面移動、曝光或資料無效" : opticsMessage);
    if (!ready) {
        outlet(0,"color_valid",0);
        outlet(0,"color_status","色彩暫停：等待有效資料");
        return;
    }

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
    outlet(0, "harmonics", 0.65 + 0.35 * heat);
    var colorValid = freshFields(["red","green","blue","saturation","clipped"]) &&
        readings.brightness > 5 && readings.brightness < 245 && readings.clipped <= .02;
    var rgb = colorValid ? [bounded(readings.red,0,255),bounded(readings.green,0,255),bounded(readings.blue,0,255)] : [1,1,1];
    var sum = rgb[0]+rgb[1]+rgb[2];
    if (sum <= 0) {rgb=[1,1,1];sum=3;colorValid=false;}
    var sat = colorValid ? bounded(readings.saturation/255,0,1) : 0;
    var minimum = Math.min.apply(null,rgb);
    var excess = rgb.map(function(v) {return Math.max(0,v-minimum);});
    var chroma = excess[0]+excess[1]+excess[2];
    var emphasis = bounded((sat-.05)/.25,0,1);
    var weights = rgb.map(function(v,i) {return (1-emphasis)/3 + emphasis*(chroma>0 ? excess[i]/chroma : 1/3);});
    var strength = .1+.9*sat;
    outlet(0,"color_valid",colorValid ? 1 : 0);
    outlet(0,"color_status",colorValid ? "色彩有效" : "色彩暫停：光線或欄位無效");
    outlet(0,"saturation",sat);
    for (var c=0;c<3;c++) {
        var color = ["red","green","blue"][c];
        outlet(0,color+"_share",rgb[c]/sum);
        outlet(0,color+"_gain",.4*strength*weights[c]);
    }
    outlet(0,"contrast",freshFields(["contrast"]) ? readings.contrast : 0);
}

var timer = new Task(tick, this);
timer.interval = 100;
timer.repeat();

function notifydeleted() {
    outlet(0, "fresh", 0);
    timer.cancel();
}
