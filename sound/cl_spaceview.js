// Culture Loop 主控：空間顯示（jsui）
// ------------------------------------------------------------------
// 從上方看的平面圖：四角是四顆喇叭（上方是前、下方是後）。
//   喇叭的圈    ：那顆喇叭現在的音量（總輸出、監聽音量之前）
//   彩色的點    ：每一個聲音出現的位置，顏色＝哪一層；聲音結束就淡掉。
//                 只從一顆喇叭出來的聲音畫在那顆喇叭旁邊（稍微錯開以免重疊），
//                 兩顆或四顆一起出來的畫在它們中間。
//   白色的點與線：四顆喇叭音量的重心，以及它最近走過的路。
//   效果（v1.4）：
//     回聲        ：空心的小圈，用細線連回上一次（原聲 → 第一次回聲 → 第二次 …），看得到它繞著喇叭走。
//     反向        ：點的旁邊多一個朝左的小三角形（倒著播）。
//     拉長並移動  ：一條淡線從起點喇叭畫到終點喇叭，亮點沿著線慢慢移過去。
//     移動（v1.10）：Dicy2 重組的連續播法，整個檔從一顆喇叭滑到另一顆，畫法和拉長一樣（顏色是重組那一層的）。
// 這個視窗只顯示，不影響聲音。收到的訊息：
//   lev <聲道 1–4> <峰值>                          由同一個子 patch 的 peakamp~ 送
//   ev <層 0–5> <g1> <g2> <g3> <g4> <長度 ms> [編號] [原聲的編號] [種類] [e1] [e2] [e3] [e4]
//        由 cl_conductor.js 的 play() 送（r cl_viz）。種類：0 一般、1 回聲、2 反向、3 反向的回聲、4 拉長、5 移動。
//        e1–e4 是結束時四個聲道的音量，和 g1–g4 不同時，點會從起點移到終點。
//   home <0–3>、theme <文字…>、frag <0–1>          由 cl_conductor.js 送
//   lang en｜zh                                    畫面上的文字改成英文或中文（給英文簡報、影片用；預設中文，重開回到中文）
//        從外面送：python3 工具/送訊息.py send cl_viz lang en
// 要改顏色或大小，改下面的 LAYERS。
// ------------------------------------------------------------------

autowatch = 1;
inlets = 1;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// 層的順序要和 cl_conductor.js 的 VIZ_LAYERS 一樣
var LAYERS = [
    { name: "話語片段",   rgb: [0.95, 0.77, 0.30], r: 6 },
    { name: "浮出的句子", rgb: [1.00, 0.45, 0.25], r: 11 },
    { name: "氣泡",       rgb: [0.35, 0.75, 0.95], r: 3 },
    { name: "身體聲",     rgb: [0.60, 0.85, 0.45], r: 6 },
    { name: "呼吸",       rgb: [0.80, 0.65, 0.95], r: 8 },
    { name: "事件（鐘）", rgb: [1.00, 1.00, 1.00], r: 14 },
    { name: "Dicy2 重組", rgb: [1.00, 0.60, 0.82], r: 8 }
];
var SPK = [[0, 0], [1, 0], [1, 1], [0, 1]];          // 1 前左、2 前右、3 後右、4 後左
var SPK_NAME = ["1 前左", "2 前右", "3 後右", "4 後左"];
// 英文對照（lang en 時用）。沒列在這裡的文字照原樣顯示
var LANG = "zh";
var EN = {
    "空間顯示：從上方看，四角是喇叭": "Space view: seen from above, one speaker in each corner",
    "前": "front", "後": "back", "「家」": "",
    "1 前左": "1 front L", "2 前右": "2 front R", "3 後右": "3 rear R", "4 後左": "4 rear L",
    "圖例": "Layers", "話語片段": "Speech fragments", "Dicy2 重組": "Dicy2 recombination", "浮出的句子": "Surfaced sentences", "氣泡": "Bubbles",
    "身體聲": "Body sounds", "呼吸": "Breath", "事件（鐘）": "Events (bell)",
    "音量重心與軌跡": "Centre of loudness, with its path", "喇叭的音量": "Speaker level",
    "效果": "Effects", "回聲：小圈，線連回上一次": "Echo: ring linked to the one before",
    "反向：多一個小三角形": "Reverse: small triangle", "拉長：亮點沿著線移動": "Stretch: dot moving along a line",
    "基底四顆都有，不畫點": "Beds play on all four speakers (not drawn)",
    "主題：": "Theme ", "破碎度 ": "Fragmentation "
};
function tr(s) { return (LANG === "en" && EN[s] !== undefined) ? EN[s] : s; }
function lang(l) { LANG = (l === "en") ? "en" : "zh"; mgraphics.redraw(); }

var level = [0, 0, 0, 0], smooth = [0, 0, 0, 0];
var events = [], trail = [], where = {};      // where：編號 → 位置（給回聲連線用）
var cx = 0.5, cy = 0.5, homeIdx = 0, themeText = "", fragVal = -1;

var timer = new Task(step, this);
timer.interval = 50;
timer.repeat();

function lev(k, v) { if (k >= 1 && k <= 4) level[k - 1] = Math.max(0, v); }
function home(k) { homeIdx = Math.max(0, Math.min(3, k)); }
function theme() { themeText = arrayfromargs(arguments).join(" "); }
function frag(v) { fragVal = v; }

// 四個聲道的音量 → 場地上的位置（0 到 1）。只有一顆喇叭時往場地裡面偏一點並稍微錯開，免得都疊在角落
function place(g) {
    var sum = g[0] + g[1] + g[2] + g[3], n = 0, x = 0, y = 0;
    if (sum <= 0) return null;
    for (var i = 0; i < 4; i++) { x += SPK[i][0] * g[i]; y += SPK[i][1] * g[i]; if (g[i] > 0) n++; }
    x /= sum; y /= sum;
    var a = Math.random() * 6.2832, rad = (n === 1 ? 0.03 + Math.random() * 0.09 : Math.random() * 0.06);
    return [Math.max(0.02, Math.min(0.98, x + Math.cos(a) * rad + (n === 1 ? (0.5 - x) * 0.14 : 0))),
            Math.max(0.02, Math.min(0.98, y + Math.sin(a) * rad + (n === 1 ? (0.5 - y) * 0.14 : 0)))];
}
function ev(layer, g1, g2, g3, g4, dur, id, parent, kind, e1, e2, e3, e4) {
    if (layer < 0 || layer >= LAYERS.length) return;
    var p0 = place([g1, g2, g3, g4]);
    if (!p0) return;
    var e = { layer: layer, x: p0[0], y: p0[1], t0: Date.now(), dur: Math.max((kind === 1 || kind === 3) ? 1600 : 450, dur), kind: kind || 0 };   // 回聲多留一下，連線才看得清楚
    if (e1 !== undefined && (e1 !== g1 || e2 !== g2 || e3 !== g3 || e4 !== g4)) {      // 會移動：記下終點
        var p1 = place([e1, e2, e3, e4]);
        if (p1) { e.x2 = p1[0]; e.y2 = p1[1]; }
    }
    if (kind === 4 && parent && where[parent]) { e.x = where[parent][0]; e.y = where[parent][1]; }   // 拉長：從原聲的那個點出發
    else if (parent && where[parent]) { e.px = where[parent][0]; e.py = where[parent][1]; }          // 回聲：連回原聲（或上一次回聲）
    if (id) where[id] = [e.x, e.y, e.t0];
    events.push(e);
    if (events.length > 400) events.shift();
}

function step() {
    var now = Date.now(), sum = 0, i;
    for (i = 0; i < 4; i++) { smooth[i] += (level[i] - smooth[i]) * (level[i] > smooth[i] ? 0.6 : 0.15); sum += smooth[i]; }
    if (sum > 0.002) {
        var tx = (smooth[1] + smooth[2]) / sum, ty = (smooth[2] + smooth[3]) / sum;
        cx += (tx - cx) * 0.2; cy += (ty - cy) * 0.2;
    }
    trail.push([cx, cy]);
    if (trail.length > 120) trail.shift();
    var keep = [];
    for (i = 0; i < events.length; i++) if (now - events[i].t0 < events[i].dur) keep.push(events[i]);
    events = keep;
    for (var k in where) if (now - where[k][2] > 20000) delete where[k];
    mgraphics.redraw();
}

function text(g, s, x, y, size, alpha) {
    s = tr(s);
    g.select_font_face(LANG === "en" ? "Helvetica Neue" : "PingFang TC");
    g.set_font_size(size || 12);
    g.set_source_rgba(1, 1, 1, alpha === undefined ? 0.85 : alpha);
    g.move_to(x, y);
    g.show_text(s);
}

function paint() {
    var g = mgraphics;
    var w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
    var S = Math.min(w - 270, h - 170), ox = 60, oy = 84, now = Date.now(), i;
    var px = function (x) { return ox + x * S; }, py = function (y) { return oy + y * S; };

    g.set_source_rgba(0.09, 0.10, 0.11, 1); g.rectangle(0, 0, w, h); g.fill();
    text(g, "空間顯示：從上方看，四角是喇叭", 20, 26, 15, 0.95);
    text(g, "前", px(0.5) - 6, oy - 22, 13, 0.6);
    text(g, "後", px(0.5) - 6, oy + S + 32, 13, 0.6);

    // 場地
    g.set_source_rgba(1, 1, 1, 0.05); g.rectangle(ox, oy, S, S); g.fill();
    g.set_source_rgba(1, 1, 1, 0.25); g.set_line_width(1); g.rectangle(ox, oy, S, S); g.stroke();
    g.set_source_rgba(1, 1, 1, 0.08);
    g.move_to(px(0.5), oy); g.line_to(px(0.5), oy + S); g.stroke();
    g.move_to(ox, py(0.5)); g.line_to(ox + S, py(0.5)); g.stroke();

    // 喇叭：圈的大小＝音量
    for (i = 0; i < 4; i++) {
        var X = px(SPK[i][0]), Y = py(SPK[i][1]), R = 10 + 70 * Math.sqrt(Math.min(1, smooth[i]));
        g.set_source_rgba(0.45, 0.80, 1.0, 0.16); g.arc(X, Y, R, 0, 6.2832); g.fill();
        g.set_source_rgba(1, 1, 1, i === homeIdx ? 1 : 0.7); g.arc(X, Y, 7, 0, 6.2832); g.fill();
        if (i === homeIdx) { g.set_source_rgba(1, 0.8, 0.3, 1); g.set_line_width(2); g.arc(X, Y, 12, 0, 6.2832); g.stroke(); }
        text(g, tr(SPK_NAME[i]) + (i === homeIdx ? tr("「家」") : ""), X + (SPK[i][0] ? -30 : -40), Y + (SPK[i][1] ? 34 : -22), 12, 0.8);
    }

    // 聲音事件
    for (i = 0; i < events.length; i++) {
        var e = events[i], L = LAYERS[e.layer], age = (now - e.t0) / e.dur, al = Math.max(0, 1 - age);
        var ex = px(e.x), ey = py(e.y);
        if (e.px !== undefined) {                              // 回聲：細線連回上一次
            g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.8 * al); g.set_line_width(1.5);
            g.move_to(px(e.px), py(e.py)); g.line_to(ex, ey); g.stroke();
        }
        if ((e.kind === 4 || e.kind === 5) && e.x2 !== undefined) {   // 拉長並移動、重組的移動：淡線是整條路，亮點沿著線走
            var u = Math.min(1, age), cx2 = px(e.x + (e.x2 - e.x) * u), cy2 = py(e.y + (e.y2 - e.y) * u), fade = Math.min(1, 3 * (1 - age) + 0.15);
            g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.22 * fade); g.set_line_width(1);
            g.move_to(ex, ey); g.line_to(px(e.x2), py(e.y2)); g.stroke();
            g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.7 * fade); g.set_line_width(2.5);
            g.move_to(ex, ey); g.line_to(cx2, cy2); g.stroke();
            g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.2 * fade); g.arc(cx2, cy2, L.r + 9, 0, 6.2832); g.fill();
            g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.95 * fade); g.arc(cx2, cy2, L.r * 0.7 + 2, 0, 6.2832); g.fill();
            continue;
        }
        g.set_source_rgba(L.rgb[0], L.rgb[1], L.rgb[2], 0.85 * al);
        if (e.kind === 1 || e.kind === 3) {                    // 回聲：空心小圈
            g.set_line_width(1.5); g.arc(ex, ey, Math.max(4, L.r * 0.8), 0, 6.2832); g.stroke();
            g.arc(ex, ey, 1.6, 0, 6.2832); g.fill();
        } else if (e.layer === 5 || e.layer === 1) {           // 鐘與清楚的句子：往外擴的圈
            g.set_line_width(2); g.arc(ex, ey, L.r + 26 * age, 0, 6.2832); g.stroke();
            g.arc(ex, ey, L.r * 0.45, 0, 6.2832); g.fill();
        } else { g.arc(ex, ey, L.r, 0, 6.2832); g.fill(); }
        if (e.kind === 2 || e.kind === 3) {                    // 反向：朝左的小三角形
            var tx = ex + L.r + 5, ty = ey - L.r - 3;
            g.move_to(tx, ty); g.line_to(tx + 8, ty - 5); g.line_to(tx + 8, ty + 5); g.close_path(); g.fill();
        }
    }

    // 音量重心與軌跡
    g.set_line_width(1.5);
    for (i = 1; i < trail.length; i++) {
        g.set_source_rgba(1, 1, 1, 0.5 * i / trail.length);
        g.move_to(px(trail[i - 1][0]), py(trail[i - 1][1])); g.line_to(px(trail[i][0]), py(trail[i][1])); g.stroke();
    }
    g.set_source_rgba(1, 1, 1, 0.95); g.arc(px(cx), py(cy), 5, 0, 6.2832); g.fill();

    // 圖例
    var lx = ox + S + 40, ly = oy + 6;
    text(g, "圖例", lx, ly, 13, 0.95);
    for (i = 0; i < LAYERS.length; i++) {
        var c = LAYERS[i].rgb;
        g.set_source_rgba(c[0], c[1], c[2], 0.95); g.arc(lx + 7, ly + 24 + i * 22, 6, 0, 6.2832); g.fill();
        text(g, LAYERS[i].name, lx + 22, ly + 28 + i * 22, 12);
    }
    var y2 = ly + 28 + LAYERS.length * 22 + 10;
    g.set_source_rgba(1, 1, 1, 0.95); g.arc(lx + 7, y2 - 4, 5, 0, 6.2832); g.fill();
    text(g, "音量重心與軌跡", lx + 22, y2, 12);
    g.set_source_rgba(0.45, 0.80, 1.0, 0.35); g.arc(lx + 7, y2 + 18, 7, 0, 6.2832); g.fill();
    text(g, "喇叭的音量", lx + 22, y2 + 22, 12);
    // 效果的畫法
    var y3 = y2 + 52;
    text(g, "效果", lx, y3, 13, 0.95);
    g.set_source_rgba(0.95, 0.77, 0.30, 0.9); g.set_line_width(1.5); g.arc(lx + 7, y3 + 20, 5, 0, 6.2832); g.stroke();
    g.set_line_width(1); g.move_to(lx + 12, y3 + 20); g.line_to(lx + 20, y3 + 14); g.stroke();
    text(g, "回聲：小圈，線連回上一次", lx + 22, y3 + 24, 12);
    g.set_source_rgba(0.95, 0.77, 0.30, 0.9); g.move_to(lx + 2, y3 + 42); g.line_to(lx + 12, y3 + 36); g.line_to(lx + 12, y3 + 48); g.close_path(); g.fill();
    text(g, "反向：多一個小三角形", lx + 22, y3 + 46, 12);
    g.set_source_rgba(0.95, 0.77, 0.30, 0.35); g.set_line_width(1); g.move_to(lx, y3 + 64); g.line_to(lx + 16, y3 + 64); g.stroke();
    g.set_source_rgba(0.95, 0.77, 0.30, 0.95); g.arc(lx + 9, y3 + 64, 4, 0, 6.2832); g.fill();
    text(g, "拉長：亮點沿著線移動", lx + 22, y3 + 68, 12);
    text(g, "基底四顆都有，不畫點", lx, y3 + 96, 11, 0.55);
    if (themeText !== "") text(g, tr("主題：") + (LANG === "en" ? themeText.split(" ")[0] : themeText), 20, h - 32, 12, 0.8);   // 英文只顯示主題代碼
    if (fragVal >= 0) text(g, tr("破碎度 ") + fragVal.toFixed(2), 20, h - 12, 12, 0.8);
}

function onresize() { mgraphics.redraw(); }
