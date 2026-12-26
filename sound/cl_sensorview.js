// Culture Loop 主控：感測讀值的八格畫面（jsui，v1.9）。資料由 cl_sck.js 送來，這裡只負責畫。
// 八格的內容、單位、小數位數照 2026-11-17 概念影片：兩排各四格，每格有名稱、數值、單位與一條小走勢線。
//   tile <第幾格 0–7> <值或 none> <走勢…>　devn <綜合偏離用了幾項>　ph <值或 none>
//   fresh <1 正常／0 讀值是舊的或現在讀不到：數字變暗、狀態列變黃>　status <文字…>　note <文字…>
// 用 jsui 畫而不用數字框，是因為這些字一直在變，放在訊息盒或註解裡 Max 會把 patch 當成改過。
autowatch = 1;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// 名稱、英文（影片上的字）、單位、小數位數
var TILES = [
    ["空氣溫度", "Air temperature", "°C", 2],
    ["濕度", "Humidity", "%", 2],
    ["氣壓", "Air pressure", "kPa", 2],
    ["光線", "Light", "lux", 0],
    ["環境音量", "Sound level", "dBA", 1],
    ["總揮發性有機物", "TVOC", "ppb", 0],
    ["等效二氧化碳", "eCO₂", "ppm", 0],
    ["綜合偏離", "Deviation", "", 2]
];
var val = [], hist = [], statusLine = "正在讀第一筆", noteLine = "", phv = null, devN = 7, isFresh = 1;
for (var i = 0; i < TILES.length; i++) { val.push(null); hist.push([]); }

function tile(i) {
    i = parseInt(i); if (!(i >= 0 && i < TILES.length)) return;
    var a = arrayfromargs(arguments);
    val[i] = (typeof a[1] === "number" && isFinite(a[1])) ? a[1] : null;
    var h = [];
    for (var k = 2; k < a.length; k++) if (typeof a[k] === "number" && isFinite(a[k])) h.push(a[k]);
    hist[i] = h;
    mgraphics.redraw();
}
function status() { statusLine = arrayfromargs(arguments).join(" "); mgraphics.redraw(); }
function note() { noteLine = arrayfromargs(arguments).join(" "); mgraphics.redraw(); }
function ph(v) { phv = (typeof v === "number" && isFinite(v)) ? v : null; mgraphics.redraw(); }
function devn(n) { n = parseInt(n); devN = (n >= 0) ? n : 7; mgraphics.redraw(); }
function fresh(v) { v = v ? 1 : 0; if (v === isFresh) return; isFresh = v; mgraphics.redraw(); }

function items() { return (devN === 7 || devN === 0) ? "七項" : devN + " 項"; }   // 綜合偏離用了幾項（有的沒有值時不是七項）
// 一行字太長時把字縮小到放得下（最小 8.5），不讓它超出視窗
function fit(g, txt, size, avail) {
    g.set_font_size(size);
    while (size > 8.5 && g.text_measure(txt)[0] > avail) { size -= 0.5; g.set_font_size(size); }
}

function paint() {
    var g = mgraphics, w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
    g.set_source_rgba(0.13, 0.14, 0.15, 1); g.rectangle(0, 0, w, h); g.fill();
    var foot = 46, pad = 10, cols = 4, rows = 2;
    var tw = (w - pad * (cols + 1)) / cols, th = (h - foot - pad * (rows + 1)) / rows;
    var dim = isFresh ? 1 : 0.45;                                    // 讀值是舊的或現在讀不到：數字與走勢變暗
    for (var i = 0; i < TILES.length; i++) {
        var x = pad + (i % cols) * (tw + pad), y = pad + Math.floor(i / cols) * (th + pad), T = TILES[i], dev = (i === TILES.length - 1);
        g.set_source_rgba(0.19, 0.20, 0.22, 1); g.rectangle_rounded(x, y, tw, th, 8, 8); g.fill();
        // 名稱
        g.select_font_face("PingFang TC"); g.set_font_size(13);
        g.set_source_rgba(1, 1, 1, 0.9); g.move_to(x + 12, y + 22); g.show_text(T[0]);
        var sub = dev ? "Deviation：" + items() + "讀值和基準差多少" : T[1];
        g.set_source_rgba(1, 1, 1, 0.45); fit(g, sub, 10.5, tw - 24);
        g.move_to(x + 12, y + 37); g.show_text(sub);
        // 數值
        var txt = val[i] === null ? "…" : val[i].toFixed(T[3]);
        g.select_font_face("Helvetica Neue"); fit(g, txt, 30, tw - 24 - (T[2] ? 44 : 0));
        if (dev) g.set_source_rgba(1, 0.78, 0.42, val[i] === null ? 0.5 : dim); else g.set_source_rgba(1, 1, 1, val[i] === null ? 0.4 : 0.97 * dim);
        g.move_to(x + 12, y + 74); g.show_text(txt);
        var tx = g.text_measure(txt)[0];
        g.select_font_face("PingFang TC"); g.set_font_size(12); g.set_source_rgba(1, 1, 1, 0.55);
        g.move_to(x + 18 + tx, y + 74); g.show_text(T[2]);
        // 走勢線
        var H = hist[i], sx = x + 12, sw = tw - 24, sy = y + th - 12, sh = Math.max(10, th - 96);
        g.set_source_rgba(1, 1, 1, 0.08); g.move_to(sx, sy + 0.5); g.line_to(sx + sw, sy + 0.5); g.set_line_width(1); g.stroke();
        if (H.length >= 2) {
            var lo = Math.min.apply(null, H), hi = Math.max.apply(null, H), span = Math.max(hi - lo, Math.abs(hi) * 0.002, 1e-6);
            g.set_line_width(1.5);
            if (dev) g.set_source_rgba(1, 0.78, 0.42, 0.95 * dim); else g.set_source_rgba(0.55, 0.8, 1, 0.9 * dim);
            for (var k = 0; k < H.length; k++) {
                var px = sx + sw * k / Math.max(1, H.length - 1), py = sy - sh * (H[k] - lo) / span;
                if (k) g.line_to(px, py); else g.move_to(px, py);
            }
            g.stroke();
        }
    }
    // 底下兩行：來源與時間（讀值不新時變黃）；pH、上次連線、說明
    g.select_font_face("PingFang TC");
    if (isFresh) g.set_source_rgba(1, 1, 1, 0.8); else g.set_source_rgba(1, 0.78, 0.42, 0.95);
    fit(g, statusLine, 12, w - 2 * (pad + 2));
    g.move_to(pad + 2, h - foot + 16); g.show_text(statusLine);
    var line2 = "pH " + (phv === null ? "沒有讀值" : phv.toFixed(2)) + "（不在八格裡）　｜　" + (noteLine ? noteLine + "　｜　" : "") + "綜合偏離是" + (items() === "七項" ? "" : " ") + items() + "讀值和基準差多少，不是預測誤差。";
    g.set_source_rgba(1, 1, 1, 0.5); fit(g, line2, 12, w - 2 * (pad + 2));
    g.move_to(pad + 2, h - foot + 36); g.show_text(line2);
}
function onresize() { mgraphics.redraw(); }
