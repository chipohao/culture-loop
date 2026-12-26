// Culture Loop 主控：狀態顯示（jsui）
// 每一行是一個標籤加一段文字。用在面板上兩個地方：
//   最上面四行（沒有參數）：主題、破碎度與循環進度、這一輪剩多久、最近事件。由 cl_conductor.js 的第 5 個出口送：
//     theme set <文字>、frag set <文字>、info set <文字>、event set <文字>
//   右上的資料來源與模擬資料（參數是每一行的標籤：資料來源 播放 播到 下一個事件）。由 cl_conductor.js 送到 r cl_simview：
//     line <第幾行，從 0 開始> <文字>

// 用 jsui 畫而不用訊息盒，是因為訊息盒的文字一變，Max 就把 patch 當成「改過」，每次關閉都會問要不要存檔。
autowatch = 1;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var ARGS = jsarguments.slice(1), MINX = 76;
if (ARGS.length && typeof ARGS[0] === "number") MINX = ARGS.shift();      // 第一個參數是數字：文字從這個位置開始（標籤短、位置窄的地方用，例如面板的 Dicy2 重組那一行）
var LABELS = ARGS.length ? ARGS.map(String) : ["主題", "破碎度", "這一輪", "最近事件"];
var lines = LABELS.map(function (x, i) { return i ? "" : "（還沒啟動）"; });

function put(i, a) {
    if (!(i >= 0 && i < lines.length)) return;
    if (a.length && a[0] === "set") a.shift();
    lines[i] = a.join(" "); mgraphics.redraw();
}
function theme() { put(0, arrayfromargs(arguments)); }
function frag() { put(1, arrayfromargs(arguments)); }
function info() { put(2, arrayfromargs(arguments)); }
function event() { put(3, arrayfromargs(arguments)); }
var prog = -1, mark = 0.5;                        // 「這一輪」那一行下方的進度條（progress <0–1> <開始混入下一個主題的位置>）
function progress(p, m) { prog = +p; mark = m === undefined ? 0.5 : +m; mgraphics.redraw(); }
function line(i) { put(parseInt(i), arrayfromargs(arguments).slice(1)); }
var BG = [0.13, 0.14, 0.15];
function bg(r, g, b) { BG = [+r, +g, +b].map(function (v) { return isFinite(v) ? Math.max(0, Math.min(1, v)) : 0.13; }); mgraphics.redraw(); }

function paint() {
    var g = mgraphics, w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1], n = LABELS.length, row = h / n;
    g.set_source_rgba(BG[0], BG[1], BG[2], 1); g.rectangle(0, 0, w, h); g.fill();
    g.select_font_face("PingFang TC"); g.set_font_size(12.5);
    var x = MINX;                                   // 文字從這裡開始；標籤比較長時往右移
    for (var k = 0; k < n; k++) x = Math.max(x, 20 + g.text_measure(LABELS[k])[0]);
    for (var i = 0; i < n; i++) {
        var y = row * i + row * 0.68;
        g.set_source_rgba(1, 1, 1, 0.45); g.move_to(8, y); g.show_text(LABELS[i]);
        g.set_source_rgba(1, 1, 1, 0.95); g.move_to(x, y); g.show_text(lines[i]);
        if (i) { g.set_source_rgba(1, 1, 1, 0.07); g.move_to(0, row * i); g.line_to(w, row * i); g.stroke(); }
        if (i === 2 && prog >= 0) {                   // 進度條：亮的是已走完的部分；後半段（混入下一個主題）用暖色；直線標出開始混入的位置
            var bx = x, bw = w - x - 10, by = row * (i + 1) - 4, p = Math.max(0, Math.min(1, prog));
            g.set_source_rgba(1, 1, 1, 0.10); g.rectangle(bx, by, bw, 2); g.fill();
            g.set_source_rgba(0.55, 0.8, 1, 0.8); g.rectangle(bx, by, bw * Math.min(p, mark), 2); g.fill();
            if (p > mark) { g.set_source_rgba(1, 0.75, 0.4, 0.9); g.rectangle(bx + bw * mark, by, bw * (p - mark), 2); g.fill(); }
            g.set_source_rgba(1, 1, 1, 0.5); g.rectangle(bx + bw * mark - 0.5, by - 3, 1, 8); g.fill();
        }
    }
}
function onresize() { mgraphics.redraw(); }
