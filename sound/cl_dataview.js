// Culture Loop 主控：資料圖（jsui，v1.16，2026-12-08）。
// 讀即時橋（資料驅動模擬/即時橋.py）每分鐘寫的 主控/紀錄/即時資料.json，畫出：
//   上面：這一缸開缸後第幾小時、讀值時間、資料狀態（沒在跑、過期、空跑都用橘色寫出來）
//   數字：實測 pH、預期 pH 與 54 組情境的範圍、差距、破碎度（送給指揮的值）、其他讀值
//   圖：pH 的預期範圍（色帶）與中間值（線），實測 pH 疊在上面；直線是現在；下面一條是破碎度
// 只顯示，不影響聲音。每 20 秒重讀一次檔案；檔案不存在或很久沒更新時照實寫出來。
// 用 jsui 畫而不用數字框，是因為這些字一直在變，放在訊息盒或註解裡 Max 會把 patch 當成改過。
autowatch = 1;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var FILE = "紀錄/即時資料.json", SELF = this, D = null, err = "", base = "", lastRead = 0;

function topPath() {
    var p = SELF.patcher; while (p && p.parentpatcher) p = p.parentpatcher;
    var fp = p ? p.filepath : ""; if (!fp) return "";
    var vol = /^([^\/]+):(\/.*)$/.exec(fp);            // 「磁碟名稱:/路徑」：開機磁碟去掉名稱，外接磁碟換成 /Volumes/名稱
    if (vol) {
        var ext = "/Volumes/" + vol[1] + vol[2], probe = new File(ext, "read");
        if (probe.isopen) { probe.close(); fp = ext; } else fp = vol[2];
    }
    return fp.substring(0, fp.lastIndexOf("/") + 1);
}

function readText(path) {
    var f = new File(path, "read"); if (!f.isopen) return null;
    var s = "", n = 0;
    while (f.position < f.eof && n < 400) { s += f.readstring(4000); n++; }
    f.close(); return s;
}

function arr(v) { return (v instanceof Array) ? v : (v === undefined || v === null ? [] : [v]); }
function num(v) { return (typeof v === "number" && isFinite(v)) ? v : null; }

function reload() {
    try {
        if (!base) base = topPath();
        if (!base) { D = null; err = "主控還沒存檔，找不到資料夾"; mgraphics.redraw(); return; }
        var t = readText(base + FILE);
        if (t === null) { D = null; err = "沒有收到資料：即時橋沒在跑（找不到 主控/" + FILE + "）"; }
        else { D = JSON.parse(t); err = ""; }
    } catch (e) { D = null; err = "資料檔讀不懂：" + String(e).slice(0, 60); }
    lastRead = Date.now(); mgraphics.redraw();
}
function bang() { reload(); }
function loadbang() { base = ""; reload(); }

var tick = new Task(reload, this); tick.interval = 20000; tick.repeat();
reload();

function pad2(n) { return (n < 10 ? "0" : "") + n; }
function hm(sec) { if (!sec) return "沒有"; var d = new Date(sec * 1000); return pad2(d.getHours()) + ":" + pad2(d.getMinutes()); }
function f2(v, k) { v = num(v); return v === null ? "…" : v.toFixed(k === undefined ? 2 : k); }

function fit(g, txt, size, avail) {                    // 一行字太長時把字縮小到放得下（最小 8.5）
    g.set_font_size(size);
    while (size > 8.5 && g.text_measure(txt)[0] > avail) { size -= 0.5; g.set_font_size(size); }
}
function say(g, txt, x, y, size, avail, rgba) {
    g.set_source_rgba(rgba[0], rgba[1], rgba[2], rgba[3]); fit(g, txt, size, avail); g.move_to(x, y); g.show_text(txt);
}

var WHITE = [1, 1, 1, 0.92], DIM = [1, 1, 1, 0.5], AMBER = [1, 0.75, 0.4, 0.95], BLUE = [0.55, 0.8, 1, 1];

function statusText() {                                // 回傳 [文字, 是不是要提醒]
    if (!D) return [err || "正在讀資料", true];
    var age = Date.now() / 1000 - (num(D.updated) || 0), h = num(D.hour) || 0, day = Math.floor(h / 24) + 1;
    var head = "開缸後第 " + h.toFixed(1) + " 小時（第 " + day + " 天）　讀值 " + hm(D.reading_at);
    if (age > 180) return [head + "　｜　即時橋 " + Math.round(age / 60) + " 分鐘沒有更新，可能停了", true];
    if (D.stale) return [head + "　｜　Smart Citizen 超過 10 分鐘沒有新讀值，破碎度停在最後的值", true];
    if (!D.sending) return [head + "　｜　即時橋在空跑：只算不送，聲音沒有用到", true];
    return [head + "　｜　破碎度每 " + (D.frag_every_min || 15) + " 分鐘更新一次，送給指揮", false];
}

function paint() {
    var g = mgraphics, w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1], P = 10;
    g.set_source_rgba(0.13, 0.14, 0.15, 1); g.rectangle(0, 0, w, h); g.fill();
    g.select_font_face("PingFang TC");
    var st = statusText();
    say(g, st[0], P, 18, 12, w - 2 * P, st[1] ? AMBER : DIM);
    if (!D) return;
    var n = D.now || {};
    // ---------------------------------------------------------------- 四個大數字
    var tiles = [["實測 pH", f2(n.ph), "Smart Citizen"],
                 ["預期 pH", f2(n.ph_exp), "範圍 " + f2(n.ph_lo) + " 到 " + f2(n.ph_hi)],
                 ["差距", f2(n.score, 1), "pH " + f2(n.z_ph, 1) + "　氣體 " + f2(n.z_gas, 1)],
                 ["破碎度", f2(n.frag), "和修正預估比 " + f2(n.frag_cond)]];
    var tw = (w - P * 5) / 4, ty = 28, th = 62;
    for (var i = 0; i < 4; i++) {
        var x = P + i * (tw + P);
        g.set_source_rgba(0.19, 0.20, 0.22, 1); g.rectangle_rounded(x, ty, tw, th, 7, 7); g.fill();
        say(g, tiles[i][0], x + 9, ty + 17, 12, tw - 18, DIM);
        g.select_font_face("Helvetica Neue");
        say(g, tiles[i][1], x + 9, ty + 41, 22, tw - 18, i === 3 ? AMBER : WHITE);
        g.select_font_face("PingFang TC");
        say(g, tiles[i][2], x + 9, ty + 56, 10.5, tw - 18, DIM);
    }
    var other = "溫度 " + f2(n.temp, 1) + " °C　濕度 " + f2(n.hum, 0) + " %　TVOC " + f2(n.tvoc, 0) + " ppb　eCO2 " + f2(n.eco2, 0) +
                " ppm　｜　差距的單位是 54 組情境範圍的一半：1 是剛好到邊緣（破碎度 0.5），5 以上是 1";
    say(g, other, P, ty + th + 16, 11, w - 2 * P, DIM);
    // ---------------------------------------------------------------- 圖
    var eh = arr(D.exp_h), ec = arr(D.exp_c), el = arr(D.exp_lo), eu = arr(D.exp_hi), ah = arr(D.act_h), ap = arr(D.act_ph);
    var fh = arr(D.frag_h), fv = arr(D.frag_v), hour = num(D.hour) || 0, batch = num(D.batch_h) || 168;
    var xmax = Math.min(batch, Math.max(24, Math.ceil((hour + 24) / 12) * 12));
    var cx = P + 34, cw = w - cx - P, cy = ty + th + 28, fs = 26, ch = h - cy - fs - 30;
    if (ch < 40 || cw < 60) return;
    var lo = 99, hi = -99, k;
    for (k = 0; k < eh.length; k++) if (eh[k] <= xmax) { lo = Math.min(lo, el[k]); hi = Math.max(hi, eu[k]); }
    for (k = 0; k < ah.length; k++) if (num(ap[k]) !== null) { lo = Math.min(lo, ap[k]); hi = Math.max(hi, ap[k]); }
    if (hi < lo) { lo = 3.5; hi = 7; }
    lo = Math.floor((lo - 0.1) * 2) / 2; hi = Math.ceil((hi + 0.1) * 2) / 2;
    function X(t) { return cx + cw * Math.max(0, Math.min(1, t / xmax)); }
    function Y(v) { return cy + ch * (1 - (v - lo) / (hi - lo)); }
    g.set_source_rgba(0.17, 0.18, 0.20, 1); g.rectangle(cx, cy, cw, ch); g.fill();
    // 格線：每 0.5 pH、每 6 小時（每 24 小時標第幾天）
    g.set_line_width(1);
    for (var v = lo; v <= hi + 1e-9; v += 0.5) {
        g.set_source_rgba(1, 1, 1, 0.07); g.move_to(cx, Math.round(Y(v)) + 0.5); g.line_to(cx + cw, Math.round(Y(v)) + 0.5); g.stroke();
        say(g, v.toFixed(1), P, Y(v) + 4, 10, 30, DIM);
    }
    for (var t = 0; t <= xmax + 1e-9; t += 6) {
        g.set_source_rgba(1, 1, 1, t % 24 === 0 ? 0.14 : 0.05);
        g.move_to(Math.round(X(t)) + 0.5, cy); g.line_to(Math.round(X(t)) + 0.5, cy + ch + fs + 4); g.stroke();
        if (t % 24 === 0 && t < xmax) say(g, "第 " + (t / 24 + 1) + " 天", X(t) + 4, cy + ch + fs + 18, 10, 60, DIM);
    }
    // 預期範圍（色帶）與中間值
    var band = [];
    for (k = 0; k < eh.length; k++) if (eh[k] <= xmax + 1) band.push(k);
    if (band.length > 1) {
        g.set_source_rgba(0.45, 0.75, 0.5, 0.22);
        for (k = 0; k < band.length; k++) { var b = band[k]; if (k) g.line_to(X(eh[b]), Y(eu[b])); else g.move_to(X(eh[b]), Y(eu[b])); }
        for (k = band.length - 1; k >= 0; k--) { var b2 = band[k]; g.line_to(X(eh[b2]), Y(el[b2])); }
        g.close_path(); g.fill();
        g.set_source_rgba(0.55, 0.9, 0.6, 0.8); g.set_line_width(1.5);
        for (k = 0; k < band.length; k++) { var b3 = band[k]; if (k) g.line_to(X(eh[b3]), Y(ec[b3])); else g.move_to(X(eh[b3]), Y(ec[b3])); }
        g.stroke();
    }
    // 實測 pH：線加點（中間斷超過 30 分鐘就不連）
    g.set_source_rgba(BLUE[0], BLUE[1], BLUE[2], 0.95); g.set_line_width(1.5);
    var prev = -1;
    for (k = 0; k < ah.length; k++) {
        if (num(ap[k]) === null) { prev = -1; continue; }
        if (prev >= 0 && ah[k] - ah[prev] <= 0.5) g.line_to(X(ah[k]), Y(ap[k])); else { if (prev >= 0) g.stroke(); g.move_to(X(ah[k]), Y(ap[k])); }
        prev = k;
    }
    g.stroke();
    for (k = 0; k < ah.length; k++) if (num(ap[k]) !== null) { g.ellipse(X(ah[k]) - 1.6, Y(ap[k]) - 1.6, 3.2, 3.2); g.fill(); }
    // 現在
    g.set_source_rgba(1, 1, 1, 0.55); g.move_to(Math.round(X(hour)) + 0.5, cy); g.line_to(Math.round(X(hour)) + 0.5, cy + ch + fs); g.stroke();
    // 破碎度那一條
    var fy = cy + ch + 4;
    g.set_source_rgba(0.17, 0.18, 0.20, 1); g.rectangle(cx, fy, cw, fs); g.fill();
    if (fh.length) {
        g.set_source_rgba(AMBER[0], AMBER[1], AMBER[2], 0.9); g.set_line_width(1.5);
        var y0 = fy + fs - 2, sp = fs - 4;
        g.move_to(X(0), y0);
        for (k = 0; k < fh.length; k++) { var fvk = num(fv[k]) || 0; g.line_to(X(fh[k] - 0.25), g.get_current_point()[1]); g.line_to(X(fh[k] - 0.25), y0 - sp * fvk); }
        g.line_to(X(hour), g.get_current_point()[1]); g.stroke();
    }
    say(g, "破碎度", P, fy + 17, 10, 32, AMBER);
    // 圖例
    var lg = "色帶＝預期範圍（54 組情境）　綠線＝預期中間值　藍＝實測 pH　直線＝現在";
    say(g, lg, cx, cy + ch + fs + 18, 10, cw, DIM);
}
function onresize() { mgraphics.redraw(); }
