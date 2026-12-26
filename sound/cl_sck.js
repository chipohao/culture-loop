// Culture Loop 主控：Max 自己讀 Smart Citizen 的讀值（v1.9）。展場不跑 Python。
// 只顯示，不改變聲音：這支 js 和指揮（cl_conductor.js）是分開的物件，它出錯或沒有網路都不影響聲音。
//
// 每 60 秒用 v8 內建的 XMLHttpRequest 讀一次 https://api.smartcitizen.me/v0/devices/<裝置編號>，
// 取七項環境讀值，算第八格 Deviation，送給 cl_sensorview.js（jsui）畫成八格。
// 八格的內容、單位、Deviation 的公式與刻度照 2026-11-17 概念影片（工具/示範影片/韓國方進度版/merge_narrative.py）：
//   Deviation = sqrt( 七項的 ((現在的值 − 基準值) / 刻度)² 取平均 )。
//   基準＝這支 js 啟動後讀到的第一筆，或按「把這一筆設成基準」時畫面上的那一筆。重開程式後，基準改用重開後的第一筆。
//   它是「七項讀值和基準差多少」的示範指數，不是預測誤差，也不含 pH。有幾項沒有值時只用有值的那幾項算（畫面會寫出幾項）。
// 每一項另外用 messnamed 送到 sck.<名稱>（和 03_製作與技術/Max_SmartCitizen 那個 patch 同名），之後要接聲音可以直接收。
//   所以同一台 Max 不要同時開 Max_SmartCitizen 的 CultureLoop_SCK.maxpat，也不要開兩份主控：兩邊都會送 sck.*。
//
// 收的訊息（遠端：工具/送訊息.py send cl_sck <訊息>）：
//   bang（立刻讀一次）、baseline（把畫面上這一筆設成基準）、baselineundo（換回上一個基準）、
//   device <編號>（臨時換裝置）、every <秒>（20 到 3600）、stop、start、info（把現在的狀態寫進紀錄）、
//   api <網址>（測試用：改讀別的位址，拿來演練「連不上」「逾時」；只送 api 不帶網址就換回原本的；重開也會回到原本的）
//   其他函式都設成只供內部使用（檔尾的 local），從外面送同名訊息不會有作用。
// 出口 1：給 cl_sensorview.js：tile <第幾格 0–7> <值或 none> <走勢…>、devn <綜合偏離用了幾項>、ph <值或 none>、
//          fresh <1 正常／0 讀值是舊的或現在讀不到>、note <文字>、status <文字>

//   sck <七項> <deviation> <ph> <讀值是幾分鐘前>：只有裝置上傳了新的一筆才寫，幾分鐘沒有這一行是正常的
//   sck-error <原因> <連續第幾次> <細節或 ->：第一次、原因變了、每十次各記一筆
//   sck-baseline <auto 啟動後第一筆／manual 按鈕／undo 換回上一個> <基準是哪一筆的時間> <七項>；沒有東西可做時只寫 sck-baseline none（還沒有讀值）或 sck-baseline noprev（沒有上一個基準可以換）
//   sck-info <裝置> <在讀 1/0> <讀值時間> <上次連線成功是幾秒前，沒有連上過是 -1> <連續失敗幾次> <錯誤或 ok> <有請求還沒回來 1/0> <每幾秒讀一次> <讀值是幾分鐘前，沒有讀值是 -1> <現在讀的位址> <裝置編號的來源 default／file／bad-file／message>

//   sck-api <位址>：api 訊息換了位址；sck-api bad <收到的字>：網址不合格，沒有換
autowatch = 1;
inlets = 1;
outlets = 2;

// Off by default. A positive device ID in the local settings file enables polling.
var DEVICE0 = 0;
var DEVICE = DEVICE0;
var DEVICE_SRC = "default";                      // default（預設）、file（本機 感測設定.json）、bad-file（本機檔讀不到或內容不對，用預設）、message（device 訊息臨時換的）
var SETFILE = "感測設定.json";
var SELF = this;
var API0 = "https://api.smartcitizen.me/v0/devices/";   // 原本的位址
var API = API0;                                  // 現在讀的位址（api 訊息可以臨時換掉，測試用）
var EVERY_MS = 60000;                            // 多久讀一次（裝置大約 1 到 4 分鐘上傳一批；讀到同一筆不會重複算）
var TIMEOUT_MS = 15000;                          // 一次請求最多等多久
var KEEP = 60;                                   // 走勢留幾筆（影片是 60 筆）
var STALE_MIN = 10;                              // 讀值超過幾分鐘沒有更新就標出來
var NAME_MAX = 16;                               // 裝置名稱最多顯示幾個字
// 七項環境讀值：名稱、Smart Citizen 的感測器編號、Deviation 用的刻度
var CH = [
    { key: "temp", id: 55, scale: 1 },
    { key: "hum", id: 56, scale: 5 },
    { key: "pressure", id: 58, scale: 1 },
    { key: "light", id: 14, scale: 20 },
    { key: "noise", id: 53, scale: 6 },
    { key: "tvoc", id: 113, scale: 20 },
    { key: "eco2", id: 112, scale: 100 }
];
var PH_ID = 43;                                  // pH 不在八格裡，另外顯示一行

var S = fresh();
var xhr = null, xhrAt = 0, lastTry = 0, timer = null, boot = null, running = false, stopped = false;   // XMLHttpRequest 與 Task 要放在全域，區域變數會被回收

function topPath() {
    var p = SELF.patcher; while (p && p.parentpatcher) p = p.parentpatcher;
    var fp = p ? p.filepath : ""; if (!fp) return "";
    var vol = /^([^\/]+):(\/.*)$/.exec(fp);          // 「磁碟名稱:/路徑」：開機磁碟去掉名稱，外接磁碟換成 /Volumes/名稱
    if (vol) {
        var ext = "/Volumes/" + vol[1] + vol[2], probe = new File(ext, "read");
        if (probe.isopen) { probe.close(); fp = ext; } else fp = vol[2];
    }
    return fp.substring(0, fp.lastIndexOf("/") + 1);
}
function loadDevice() {                          // 開機時讀本機 感測設定.json；沒有就用展場預設
    DEVICE = DEVICE0; DEVICE_SRC = "default";
    try {
        var base = topPath(); if (!base) return;
        var f = new File(base + SETFILE, "read"); if (!f.isopen) return; f.close();
        var d = new Dict(); d.import_json(base + SETFILE); var x = JSON.parse(d.stringify());
        var n = parseInt(x.device);
        if (n > 0) { DEVICE = n; DEVICE_SRC = "file"; post("感測：照本機 " + SETFILE + " 讀 Smart Citizen " + n + "（預設是 " + DEVICE0 + "）\n"); }
        else { DEVICE_SRC = "bad-file"; post("感測：" + SETFILE + " 裡沒有正確的 device，用預設 " + DEVICE0 + "\n"); }
    } catch (e) { DEVICE = DEVICE0; DEVICE_SRC = "bad-file"; post("感測：讀 " + SETFILE + " 失敗，用預設 " + DEVICE0 + " " + e + "\n"); }
}
function fresh() {
    return { name: "", vals: {}, base: null, baseAt: 0, prev: null, prevAt: 0, hist: {}, dev: null, devN: 0, devHist: [],
             ph: null, readAt: 0, noTime: false, okAt: 0, fails: 0, error: "" };
}
function now() { return Date.now(); }
function num(v) { return (typeof v === "number" && isFinite(v)) ? v : null; }           // null、字串、NaN 都當成沒有（isFinite(null) 是 true，要先擋）
function two(n) { return ("0" + n).slice(-2); }
function ago(min) { return min <= 0 ? "剛剛" : min < 60 ? min + " 分鐘前" : min < 48 * 60 ? Math.round(min / 60) + " 小時前" : Math.round(min / 1440) + " 天前"; }
function hhmm(ms) { var d = new Date(ms); return two(d.getHours()) + ":" + two(d.getMinutes()); }
function hms(ms) { var d = new Date(ms); return hhmm(ms) + ":" + two(d.getSeconds()); }
function when(ms) {                              // 今天的只寫時分，不是今天的加上日期（連跑幾天後才看得出是哪一天的）
    var d = new Date(ms), n = new Date(now());
    var today = d.getFullYear() === n.getFullYear() && d.getMonth() === n.getMonth() && d.getDate() === n.getDate();
    return (today ? "" : (d.getMonth() + 1) + "/" + d.getDate() + " ") + hhmm(ms);
}
function whens(ms) { var w = when(ms); return w + ":" + two(new Date(ms).getSeconds()); }   // 同 when()，多了秒
function log() { outlet(1, ["/cl/log"].concat(Array.prototype.slice.call(arguments))); }
function oops(msg, detail) { var e = new Error(msg); e.cl = 1; e.detail = detail; return e; }   // 預料中的讀不到：msg 是畫面上的白話，detail 只進紀錄
function row(vals) { var r = []; for (var i = 0; i < CH.length; i++) { var v = vals ? vals[CH[i].key] : null; r.push((v === null || v === undefined) ? "none" : v); } return r; }
function same(a, b) { for (var i = 0; i < CH.length; i++) if (a[CH[i].key] !== b[CH[i].key]) return false; return true; }

// 回傳 { v: 綜合偏離或 null, n: 用了幾項 }
function deviation(vals, base) {
    if (!base) return { v: null, n: 0 };
    var sum = 0, n = 0;
    for (var i = 0; i < CH.length; i++) {
        var v = num(vals[CH[i].key]), b = num(base[CH[i].key]);
        if (v === null || b === null) continue;
        var z = (v - b) / CH[i].scale; sum += z * z; n++;
    }
    return { v: n ? Math.sqrt(sum / n) : null, n: n };
}
function setDev() { var d = deviation(S.vals, S.base); S.dev = d.v; S.devN = d.n; }
function setBase(how) {                          // 基準＝畫面上這一筆。留著上一個，baselineundo 可以換回去
    if (S.base !== S.vals) { S.prev = S.base; S.prevAt = S.baseAt; }   // 畫面上這一筆已經是基準（連按兩下）：上一個基準留著不動
    S.base = S.vals; S.baseAt = S.readAt;
    setDev();
    log.apply(null, ["sck-baseline", how, when(S.baseAt)].concat(row(S.base)));
}

// 解析一次回應。回傳 true＝有新的讀值。丟出的錯由 done() 接住
function handle(status, text, kind, detail) {
    if (status === 0) throw (kind === "timeout" ? oops("逾時（" + Math.round(TIMEOUT_MS / 1000) + " 秒沒有回應）") : oops("連不上（沒有網路？）", detail));
    if (status === 404) throw oops("找不到這個裝置編號（伺服器回 404）");
    if (status !== 200) throw oops("Smart Citizen 伺服器回 " + status);
    var o;
    try { o = JSON.parse(text); } catch (e) { throw oops("收到的不是感測資料", String(text).slice(0, 60)); }
    var list = o && o.data && o.data.sensors;
    if (!list || !list.length) throw oops("回應裡沒有感測器資料");
    var byId = {};
    for (var i = 0; i < list.length; i++) if (list[i]) byId[list[i].id] = num(list[i].value);
    var vals = {}, got = 0;
    for (var k = 0; k < CH.length; k++) { var v = byId[CH[k].id]; vals[CH[k].key] = (v === undefined ? null : v); if (vals[CH[k].key] !== null) got++; }
    if (!got) throw oops("七項讀值都是空的");
    S.okAt = now();                                                              // 連上了，回應也是感測資料
    if (typeof o.name === "string") S.name = o.name.slice(0, NAME_MAX);
    var ph = byId[PH_ID]; S.ph = (ph === undefined ? null : ph);
    var t = Date.parse(o.last_reading_at), noTime = !isFinite(t);
    if (noTime) { if (S.readAt && same(vals, S.vals)) return false; t = now(); }   // 回應沒有讀值時間：內容和上一筆一樣就當成同一筆
    else if (t === S.readAt) return false;                                        // 裝置還沒上傳新的一筆
    S.readAt = t; S.noTime = noTime; S.vals = vals;
    if (!S.base) setBase("auto");                                                 // 啟動後的第一筆當基準
    setDev();
    for (var j = 0; j < CH.length; j++) push(CH[j].key, vals[CH[j].key]);
    if (S.dev !== null) { S.devHist.push(S.dev); if (S.devHist.length > KEEP) S.devHist.shift(); }
    for (var m = 0; m < CH.length; m++) if (vals[CH[m].key] !== null) messnamed("sck." + CH[m].key, vals[CH[m].key]);
    if (S.ph !== null) messnamed("sck.ph", S.ph);
    if (S.dev !== null) messnamed("sck.deviation", S.dev);
    log.apply(null, ["sck"].concat(row(vals), [S.dev === null ? "none" : Math.round(S.dev * 1000) / 1000, S.ph === null ? "none" : S.ph, Math.max(0, Math.round((now() - t) / 60000))]));
    return true;
}
function push(key, v) {
    if (v === null) return;
    var h = S.hist[key] || (S.hist[key] = []);
    h.push(v); if (h.length > KEEP) h.shift();
}

function failed(msg, detail) {                   // 算一次讀不到。第一次、原因變了、每十次各記一筆，不洗版
    var changed = msg !== S.error;
    S.fails++; S.error = msg;
    if (S.fails === 1 || changed || S.fails % 10 === 0) log("sck-error", msg, S.fails, detail ? String(detail).slice(0, 120) : "-");
}
function done(status, text, kind, detail) {
    var at = S.readAt, vals = S.vals;
    try { handle(status, text, kind, detail); S.fails = 0; S.error = ""; }
    catch (err) {
        if (err && err.cl) failed(err.message, err.detail);
        else { S.readAt = at; S.vals = vals; failed("程式出錯（細節在紀錄裡）", String(err)); }   // 沒預料到的錯：畫面只寫短句，原文進紀錄；這一筆不算讀過，下次再試
    }
    show();
}
function finish(x, status, text, kind, detail) { // 一次請求只算一次；被放棄的那一次晚回來不採用
    if (xhr !== x) return;
    xhr = null;
    done(status, text, kind, detail);
}
function drop() {                                // 放棄還沒回來的那一次。先清掉參照再 abort：Max 的 abort() 會當場回呼，順序反了會被算成一次讀不到
    var old = xhr; xhr = null;
    if (old) { try { old.abort(); } catch (e) {} }
}
function why(ev) { try { var e = ev && ev.error; return e ? String(e.message || e) : ""; } catch (x) { return ""; } }

function fetchNow() {
    if (!(DEVICE > 0)) return;
    var t = now(), w = t - xhrAt;
    if (xhr && w < 0) { xhrAt = t; lastTry = t; return; }             // 系統時間被往回調、剛好有請求在路上：當成現在才送出，不算卡住
    if (xhr && w < TIMEOUT_MS + 5000) return;                         // 上一次還沒回來
    if (xhr) { drop(); failed("沒有回應"); show(); }                  // 卡太久都沒有回來：放棄那一次，算一次讀不到
    lastTry = t;
    try {
        var x = new XMLHttpRequest();
        xhr = x; xhrAt = t;
        x.timeout = TIMEOUT_MS;
        x.open("GET", API + DEVICE);
        // Max 9.2.1 的順序：readystatechange（4）→ load／error／timeout／abort → loadend。連不上與逾時的 status 都是 0，要靠後面那個事件分辨
        x.onreadystatechange = function () { if (x.readyState === 4 && x.status !== 0) finish(x, x.status, x.responseText, "", ""); };
        x.ontimeout = function () { finish(x, 0, "", "timeout", ""); };
        x.onerror = function (ev) { finish(x, 0, "", "error", why(ev)); };
        x.onloadend = function () { finish(x, x.status, x.responseText, "", ""); };   // 保底：上面都沒接到時
        x.send();
    } catch (err) { xhr = null; done(0, "", "error", String(err)); }
}

// 把現在的狀態送給畫面
function warn() {                                // 讀值不能當成現在的：現在讀不到、已停止、或太久沒有新的
    if (stopped || S.error) return true;
    return S.readAt > 0 && Math.round((now() - S.readAt) / 60000) >= STALE_MIN;
}
function show() {
    for (var i = 0; i < CH.length; i++) {
        var k = CH[i].key, v = S.vals[k];
        outlet(0, ["tile", i, (v === null || v === undefined) ? "none" : v].concat(S.hist[k] || []));
    }
    outlet(0, "devn", S.devN);
    outlet(0, ["tile", CH.length, S.dev === null ? "none" : S.dev].concat(S.devHist));
    outlet(0, "ph", S.ph === null ? "none" : S.ph);
    outlet(0, "fresh", warn() ? 0 : 1);
    outlet(0, ["note"].concat(noteText().split(" ")));
    outlet(0, ["status"].concat(statusText().split(" ")));
}
function noteText() { return S.okAt ? "上次連線成功 " + whens(S.okAt) : "還沒有連上過"; }
function statusText() {
    var t = now(), head = "Smart Citizen " + DEVICE + (S.name ? "（" + S.name + "）" : "") + (API !== API0 ? "（測試位址）" : "");
    var off = "已停止讀取（按「立刻讀一次」恢復）";
    if (!S.readAt) return head + " ｜ " + (stopped ? off : S.error ? "讀不到：" + S.error + "（已試 " + S.fails + " 次，每 " + Math.round(EVERY_MS / 1000) + " 秒再試）" : "正在讀第一筆");
    var age = Math.max(0, Math.round((t - S.readAt) / 60000));
    var s = head + " ｜ 讀值時間 " + (S.noTime ? "不明（" + when(S.readAt) + " 讀到）" : when(S.readAt) + "（" + ago(age) + "）");
    if (stopped) s += " ｜ " + off;
    else if (S.error) s += " ｜ 現在讀不到：" + S.error + "，顯示的是上一筆";
    else if (age >= STALE_MIN) s += " ｜ 感測器沒有上傳新的讀值";
    s += " ｜ 基準 " + (S.base ? when(S.baseAt) + " 的讀值" : "還沒有");
    return s;
}

function tick() {
    try {
        if (!running) return;
        var dt = now() - lastTry;
        if (!stopped && (dt < 0 || dt >= EVERY_MS)) fetchNow();       // dt < 0：系統時間被往回調，當成到期。已停止時不讀，只更新畫面
        outlet(0, "fresh", warn() ? 0 : 1);
        outlet(0, ["note"].concat(noteText().split(" ")));
        outlet(0, ["status"].concat(statusText().split(" ")));        // 「幾分鐘前」每 5 秒更新
    } catch (err) { post("感測：" + err + "\n"); }
}
function start() {                               // 開始讀（剛開機，或 stop 之後恢復）
    var was = stopped; stopped = false;
    if (!running) { running = true; timer = new Task(tick); timer.interval = 5000; timer.repeat(); }
    else if (!was) return;                                            // 本來就在讀
    lastTry = 0; show(); fetchNow();
}
function halt() { running = false; if (timer) timer.cancel(); drop(); }   // 整個停下來（物件被刪掉時）
function stop() { stopped = true; drop(); show(); }                   // 不再讀，畫面寫明已停止；計時器留著，「幾分鐘前」照樣更新
function reading() { return running && !stopped; }
function bang() { lastTry = 0; if (!reading()) start(); else fetchNow(); }
function baseline() {                            // 把畫面上這一筆設成基準（讀值是舊的時候，用的就是那筆舊的）
    if (!S.readAt) { log("sck-baseline", "none"); return; }
    setBase("manual"); S.devHist = S.dev === null ? [] : [S.dev];
    show();
}
function baselineundo() {                        // 換回上一個基準（按錯時用；再送一次就換回來）
    if (!S.prev) { log("sck-baseline", "noprev"); return; }
    var b = S.base, at = S.baseAt;
    S.base = S.prev; S.baseAt = S.prevAt; S.prev = b; S.prevAt = at;
    setDev(); S.devHist = S.dev === null ? [] : [S.dev];
    log.apply(null, ["sck-baseline", "undo", when(S.baseAt)].concat(row(S.base)));
    show();
}
function device(n) {                             // 臨時換裝置：清空、放棄還沒回來的那一次、馬上讀新的。重開就回到最上面的 DEVICE
    n = parseInt(n); if (!(n > 0)) return;
    DEVICE = n; DEVICE_SRC = "message"; drop(); S = fresh(); lastTry = 0;
    show(); if (reading()) fetchNow();
}
function every(sec) { sec = parseFloat(sec); if (isFinite(sec)) EVERY_MS = Math.max(20, Math.min(3600, sec)) * 1000; }
function api(u) {                                // 測試用：改讀別的位址（演練連不上、逾時）。不帶網址就換回原本的；重開也會回到原本的
    if (u === undefined) u = API0;
    if (typeof u !== "string" || !/^https?:\/\//.test(u)) { log("sck-api", "bad", String(u)); return; }
    API = u; drop(); lastTry = 0;
    log("sck-api", u);
    show(); if (reading()) fetchNow();
}
function info() {                                // 遠端查看：工具/送訊息.py send cl_sck info
    var t = now();
    log("sck-info", DEVICE, reading() ? 1 : 0, S.readAt ? when(S.readAt) : "none", S.okAt ? Math.round((t - S.okAt) / 1000) : -1, S.fails, S.error || "ok", xhr ? 1 : 0, Math.round(EVERY_MS / 1000),
        S.readAt ? Math.max(0, Math.round((t - S.readAt) / 60000)) : -1, API, DEVICE_SRC);
}
function notifydeleted() { halt(); if (boot) boot.cancel(); }        // 物件被刪掉時：停下來就好，不再往出口送東西

// 只留給外面用的：bang、baseline、baselineundo、device、every、api、info、start、stop（與 Max 自己會叫的 notifydeleted）。
// 其餘設成 local：從 Max 送同名訊息（例如 send cl_sck halt）不會執行，免得誤送把狀態弄亂。
(function () {
    var inner = [topPath, loadDevice, fresh, now, num, two, ago, hhmm, hms, when, whens, log, oops, row, same, deviation, setDev, setBase, handle, push, failed, done, finish, drop, why,
                 fetchNow, warn, show, noteText, statusText, tick, halt, reading];
    for (var i = 0; i < inner.length; i++) inner[i].local = 1;
})();

// 自己開機：patch 剛開或這支 js 存檔後重新載入，1.5 秒後開始
boot = new Task(function () {
    var d = DEVICE; loadDevice(); log("sck-device", DEVICE, DEVICE_SRC);
    if (running && d !== DEVICE) { drop(); S = fresh(); lastTry = 0; show(); if (reading()) fetchNow(); }   // 開機前就被 bang 開始讀了：換成設定檔的裝置重讀
    else if (!stopped) start();
});          // 開機前就收到 stop 的話不要自己開始
boot.schedule(1500);
