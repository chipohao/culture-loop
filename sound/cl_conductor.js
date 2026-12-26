// Culture Loop 主控：指揮（v8）
// ------------------------------------------------------------------
// 這支 js 決定「什麼時候、播哪個檔、用什麼參數、從哪顆喇叭出來」。
// 它不發聲，只把指令送給 patch 裡的聲部（poly~ cl_voice）、基底與混音。
//
// 規則來源：11/12 給叡平的 demo（2026-11-12_demo_給叡平/render_rules_v2.py，第四版）
//          加上 11/14 的方向：話語改用韓語合成總庫，依主題每 20 分鐘輪換。
// 判斷來源：破碎度、跳動、回來由外部送進來（資料驅動模擬/sim.py，之後換成現場感測），
//          也可以在面板上手動推；v1.6 起也可以在面板右上選「模擬資料」，由這支自己播放事先算好的一週（見 SIM）。
//
// 要改聲音的性格，先看最上面的 PARAMS、LEVEL、RULES、FX，大部分調整都在這四塊；
// 鐘聲的處理在「事件：跳動、回來」一節的 BELL（搜尋 var BELL）。
// ------------------------------------------------------------------

autowatch = 1;
inlets = 1;
outlets = 6;
setinletassist(0, "控制訊息：live（外部控制輸入 的資料）、datasource、sim、frag、manual、source、jump、back、themeset、nexttheme、thememinutes、volume、rec、init…");
setoutletassist(0, "質地聲部 poly~ 64（話語片段、氣泡、身體聲）");
setoutletassist(1, "前景聲部 poly~ 24（浮出的句子、事件、呼吸：長而重要，不和氣泡搶聲部）");
setoutletassist(2, "拉長聲部 poly~ cl_stretch 8（放慢、音高不變的那一份）");
setoutletassist(3, "Dicy2 重組聲部（poly~ cl_voice 16；v1.8）。混音由 messnamed 送 cl_gate、cl_master、cl_volume、cl_record、cl_rec_…");
setoutletassist(4, "畫面顯示");
setoutletassist(5, "紀錄（OSC /cl/log，給 udpsend 與 print）");

// ================================================================ 可調參數
// 開檔（或這支 js 重新載入）時從哪個主題開始。"random" = 每次隨機挑一個（2026-11-21 起的預設）；
// 要固定就寫主題代碼，例如 "02"。原本一律從輪播順序的第一個（02）開始，每次打開聽到的都是同一個主題。
var START_THEME = "random";
// 起伏與密度用哪一套做法（v1.14，2026-12-05）："1.14" = 新做法（預設）；"1.13" = 回到 v1.13 的做法。
// 臨時切換送 style 1.13／style 1.14（也收 old／new；面板「新做法」打叉＝1.14）。restore（每天開館也會送）會回到這裡寫的值，
// 要長期用舊做法就把這裡改成 "1.13"。兩套差在哪幾個數字見下面的 STYLES。
var START_STYLE = "1.14";
var PARAMS = {
    themeMinutes: 20,      // 一輪多長（分鐘）。要長期改成 15 就改這裡；開檔時面板的數字框會顯示這個值。面板上改的是臨時的
    autoTheme: 1,          // 1 = 循環結束自動換下一個主題
    periodHoldMin: 0,      // 按了時期按鈕幾分鐘後自動回到聽資料（0 = 不自動；展場怕有人按了就走，可以設 10。用 param 臨時改最多 10，要更長改這裡）
    cycleArc: 1,           // 1 = 用循環的起伏（見 newCycle、arc）；0 = 破碎度直接等於資料
    liveWeight: 0.5,       // 循環進行中，資料又變了多少，要加多少進起伏
    blend: 0.5,            // 循環後段，有多少機率改用下一個主題的句子（主題逐步交錯）
    home: 0,               // 「家」喇叭是第幾聲道（0 = 第 1 聲道，前左）
    fragRampSec: 6,        // 破碎度變化時，多少秒滑到新值
    recentAvoid: 12,       // 最近用過的幾句先不重複
    tapeStopChance: 0.25,  // 話語片段停帶的機率 = 這個數 × 破碎度

    cloudFrom: 0.5,        // 破碎度超過這個值，開始把一段話切成交疊的一串
    cloudGrains: 5,        // 破碎度 1 時，一串最多再多幾顆（一串 = 1 + 這個數以內）
    cloudLen: [0.35, 0.55],// 每一顆多長（秒）
    cloudOverlap: 0.5,     // 相鄰兩顆交疊多少（0.5 = 一半）
    cloudFade: 0.4,        // 每一顆的淡入、淡出各佔它長度的多少（0.4 = 接近鐘形，聽不到切口）
    cloudRev: 0.95,        // 破碎度 1 時送進水下殘響的量（平常是 0.6）
    cloudSlow: 0.9,        // 破碎度 1 時這一串放慢到幾倍（音高跟著低一點，像往下沉）
    echoMinLen: 0.6,       // 話語片段短於這個長度（秒）不加回聲（太短的片段加回聲，聽起來像同一小段一直重複）
    camAttFull: 0.3,       // 影像光衰減到多少算「最濁」（範圍還沒在現場量過）
    camRoundFull: 8,       // 圓形候選（像氣泡）幾個算「很多」
    minPool: 20,           // 主題句子少於這個數，借下一個主題的句子補（見 themePool）
    jumpMinGapSec: 3,      // 兩次跳動音效至少隔幾秒
    localReturn: 1,        // 手動模式時，自己判斷「回來」（破碎度曾 ≥ 0.6，之後 ≤ 0.3）
    returnFrom: 0.6,
    returnTo: 0.3,
    // ---- 起伏與密度（v1.14，2026-12-05，照 2026-11-17 概念影片三時期 0.08／0.5／0.95 的對比；_調查/06_聲音動態對照與改法.md 改法 1、3、4）
    // 括號裡是 v1.13 的值（style 1.13 會一次換回去，見 STYLES）
    depthBase: 0.75,       // 每一輪最破碎到多深 = depthBase + depthGain × 資料 ± 0.08（0.3）。沒有資料時 v1.13 最深只到 0.22 到 0.38，三時期的後兩段平常聽不到
    depthGain: 0.25,       // （0.65）
    arcPeaks: 3,           // 一輪裡「清楚 → 破碎 → 清楚」走幾次（1）。3 = 20 分鐘裡約每 6 分鐘一次起落；主題輪換、收束與「回來」不變
    roughMin: 0.10,        // 起伏上的小抖動最少多少（0.04）
    densityMax: 70,        // 破碎度 1 時話語每分鐘幾段（45）；破碎度 0 仍是 5
    peakExtra: 0.12        // arcPeaks 大於 1 時，一輪裡最深的那一次再深多少（arcPeaks = 1 時不用）
};

// 每一層的音量（素材都先拉到 -24 dBFS，這裡再乘）
var LEVEL = {
    speech: 1.5,
    surface: 0.65, // 浮出的句子（2026-12-09 光州現場從 0.9 降：太清楚、太大聲）
    bubbles: 0.34, // 氣泡（v1.7 從 0.45 降：經過磁帶機，退到背景）
    body: 0.45,    // 咀嚼、吞嚥、消化（v1.7 從 0.8 降：像隔著水聽到，不外顯；2026-12-10 開幕日從 0.55 降：館方說太大聲、中低頻少一點）
    breath: 0.26,
    water: 0.24,   // 水流、深海、低音 pad（2026-12-09 加，waterSwell；走呼吸那一層的通道；2026-12-10 從 0.3 降：中低頻少一點）
    crystal: 0.45, // 跳動的水晶聲
    bowl: 0.45,    // 回來的缽（和水晶、清楚的那句疊在「家」喇叭，太大會破音）
    bedBase: 0.28, // 水下基底（2026-12-10 從 0.35 降：中低頻少一點）
    bedFerment: 0.2, // 發酵底聲（隨破碎度變厚，見 bedTick）
    bedWomb: 0.22, // 胎音
    bedBreath: 0.09, // 呼吸磁帶（聲徜實驗的 Dicy2 Memory；2026-12-09 從 0.14 降）
    dicy: 0.55     // 2026-12-09 光州現場從 0.65 降（有時太大聲）。Dicy2 重組的第一層（v1.8；第二、三層的音量是它的幾倍，見 DICY）。0.8 時實測和浮出的句子一樣大聲（探針 0.29 對 0.34），調到比它小一點
};

// ================================================================ 八條規則（只看破碎度 f，0 到 1）
function lerp(a, b, u) { return a + (b - a) * u; }
function explerp(a, b, u) { return Math.exp(lerp(Math.log(a), Math.log(b), u)); }
var RULES = {
    segLen:   function (f) { return explerp(3.5, 0.3, f); },  // 話語每段多長（秒）
    density:  function (f) { return lerp(5, PARAMS.densityMax, f); },   // 話語多密（每分鐘幾段；上限 PARAMS.densityMax，v1.13 是 45）
    lowpass:  function (f) { return explerp(4000, 1400, f); },
    tape:     function (f) { return lerp(10, 90, f); },       // 磁帶變形（正負幾音分）
    surface:  function (f) { return lerp(1.6, 0.5, f); },     // 浮出清楚的關鍵句（每分鐘幾次）
    bubbles:  function (f) { return explerp(2.5, 16, f); },   // 氣泡（每秒幾顆）
    body:     function (f) { return lerp(4, 12, f); },        // 咀嚼、吞嚥、消化（每分鐘幾次）
    spread:   function (f) { return lerp(0.45, 0.9, f); }     // 聲音散開：離開「家」喇叭的機率（2026-12-09 從 0.1 起改 0.45 起：現場聽四聲道移動不明顯）
};
function unisonOf(c) { return c < 30 ? 1 : (c < 60 ? 3 : 5); }   // 磁帶變形大時，同一段疊成幾份

// ================================================================ 效果：回聲、反向、拉長並移動（v1.4）
// 比例：多少聲音加上這個效果。實際機率 = 比例 × (0.3 + 0.7 × 破碎度)：清楚的時候少，破碎的時候多。
// wet：效果聲相對原聲的音量。效果聲和原聲走同一層（同一條通道條、同一個分軌）。
// 面板上可以改這些數字（臨時的，重開回到這裡的值）；要長期改就改這裡。
var FX = {
    on: 1,             // 效果總開關（0 = 全部不加）
    echoProb: 0.3,     // 回聲比例。會加回聲的聲音：話語片段、浮出的句子、腸胃聲與咀嚼、跳動的鐘
    echoCount: 3,      // 回聲幾次。每一次換到下一顆喇叭（ping-pong delay 繞著四顆走）
    echoTime: 380,     // 兩次之間隔多久（毫秒）。每個聲音在正負三成內變化
    echoDecay: 0.6,    // 每一次是前一次的幾倍音量；每一次也更悶一點
    echoWet: 0.7,      // 第一次回聲相對原聲的音量
    echoRev: 0.3,      // 回聲裡多少比例倒著播（reverse delay）
    revProb: 0.15,     // 話語片段多少比例整段倒著播
    revSend: 1,        // 每個聲音送進水下殘響的量，全部乘上這個倍數
    stretchProb: 0.12, // 拉長比例：同一段聲音另外播一份放慢、音高不變的，從原來的喇叭滑到另一顆
    stretchX: 3,       // 拉長幾倍
    stretchWet: 0.8,   // 拉長那一份相對原聲的音量
    echoTail: 0.9,     // 話語的回聲只重複最後這幾秒；鐘與身體聲重複開頭這幾秒（面板上沒有）
    stretchSrc: 1.2    // 拉長只取聲音開頭這幾秒（面板上沒有）
};
var FX_DEFAULT = JSON.parse(JSON.stringify(FX));
var PARAMS_DEFAULT = JSON.parse(JSON.stringify(PARAMS)), LEVEL_DEFAULT = JSON.parse(JSON.stringify(LEVEL));   // restore 用

// ================================================================ 總輸出的動態：閃避（sidechain）、壓縮、限幅（v1.5）
// 這些數字在指揮啟動時送給 patch 裡的 gen~ cl_duck 與 gen~ cl_dyn（在 p 總輸出 裡）。要改就改這裡，或送 dyn <名稱> <值> 臨時試。
var DYN = {
    duck: 3,           // 2026-12-09 從 6 降：浮出的句子不要跳出來太多。閃避：講話（話語片段、浮出的句子，含回來的那一句）出聲時，其他層（含鐘）最多壓低幾 dB（0 = 不閃避）。

    duckThresh: -40,   // 前景超過這個音量（dBFS）才開始壓
    duckRelease: 600,  // 前景停了之後，其他層多快回來（毫秒）
    compOn: 1,         // 壓縮（0 = 關）
    compThresh: -24,   // 從多大聲開始壓（dBFS）。2026-12-09 從 -20 改：現場有時太大聲
    compRatio: 3,      // 壓縮比（2026-12-09 從 2.5 改）
    compMakeup: 2,     // 壓完補回幾 dB
    limOn: 1,          // 限幅（0 = 關）
    ceiling: -1.5      // 限幅的上限（dBFS）。提前看 4 毫秒，音量在峰值到之前就降下來
};
var DYN_RANGE = { duck: [0, 24], duckThresh: [-80, 0], duckRelease: [10, 5000], compOn: [0, 1], compThresh: [-60, 0],
    compRatio: [1, 20], compMakeup: [0, 12], limOn: [0, 1], ceiling: [-12, -0.1] };   // dyn 訊息可以設的範圍（v1.6 保護）
var DYN_MAP = { duck: ["cl_duck_set", "amount"], duckThresh: ["cl_duck_set", "thresh"], duckRelease: ["cl_duck_set", "release"],
    compOn: ["cl_dyn_set", "compOn"], compThresh: ["cl_dyn_set", "thresh"], compRatio: ["cl_dyn_set", "ratio"], compMakeup: ["cl_dyn_set", "makeup"],
    limOn: ["cl_dyn_set", "limOn"], ceiling: ["cl_dyn_set", "ceiling"] };
function dyn(k, v) {     // dyn <名稱> <值>
    if (!DYN_MAP.hasOwnProperty(k)) { post("主控：沒有這個動態參數 " + k + "\n"); return; }
    v = parseFloat(v); if (!isFinite(v)) return;
    v = Math.max(DYN_RANGE[k][0], Math.min(DYN_RANGE[k][1], v));      // 保護：超出範圍就夾住（v1.6）
    DYN[k] = v; messnamed(DYN_MAP[k][0], DYN_MAP[k][1], v); log("dyn-set", k, v);
}
var DYN_DEFAULT = JSON.parse(JSON.stringify(DYN));   // restore 用


// 面板的「音量 dB」送 savevolume：馬上套用，也記在 主控/音量設定.json（每台電腦各一份，不推、不進 git、不帶到隨身碟）。
// Max 重開、每天開館（restore）都回到記住的值；沒存過就用 VOLUME_DEFAULT。最大 0 dB：這裡在限幅之後，再往上推會破音。
// OSC 或測試工具送 volume 是臨時的，不記；送 volume saved 回到記住的值。
var VOLUME_DEFAULT = -24, VOLUME_MIN = -70, VOLUME_MAX = 0;
var volumeKept = VOLUME_DEFAULT, volumeLoaded = false;
function clampVol(v) { return Math.max(VOLUME_MIN, Math.min(VOLUME_MAX, v)); }
function volumePath() { return BASE + "音量設定.json"; }
function setVolume(v) { mix("volume", v); messnamed("cl_ui_volume", "set", v); }
function loadVolume() {
    volumeLoaded = true;
    try {
        var f = new File(volumePath(), "read"), there = f.isopen; f.close();
        if (!there) return;
        var v = parseFloat(readJSON(volumePath()).volume);
        if (isFinite(v)) volumeKept = clampVol(v);
    } catch (err) { post("主控：讀不到 音量設定.json，用預設 " + VOLUME_DEFAULT + " dB\n"); }
}
function saveVolumeNow() {
    if (!BASE) return;
    var d0 = new Date(), z = function (n) { return (n < 10 ? "0" : "") + n; };
    var at = d0.getFullYear() + "-" + z(d0.getMonth() + 1) + "-" + z(d0.getDate()) + " " + z(d0.getHours()) + ":" + z(d0.getMinutes()) + ":" + z(d0.getSeconds());
    try { var d = new Dict(); d.parse(JSON.stringify({ volume: volumeKept, saved: at })); d.export_json(volumePath()); log("volume-save", volumeKept); }
    catch (err) { post("主控：存不了 音量設定.json：" + err + "\n"); }
}
var volumeSave = new Task(saveVolumeNow, this);
function savevolume(v) {   // 面板的音量：套用並記住（拖數字框時一路送，停手 1.5 秒後才寫檔）
    v = parseFloat(v); if (!isFinite(v)) return;
    volumeKept = clampVol(v); setVolume(volumeKept);
    volumeSave.cancel(); volumeSave.schedule(1500);
}
function dynShow() { for (var k in DYN) messnamed(DYN_MAP[k][0], DYN_MAP[k][1], DYN[k]); }
var dynPeak = { duck: 1, comp: 0, lim: 0 };      // 這 10 秒內：閃避增益的最小值、壓縮與限幅各壓了最多幾 dB
function dynmeter(name, v) {
    if (name === "duck") { if (v > 0.001) dynPeak.duck = Math.min(dynPeak.duck, v); }      // 聲音剛開、gen~ 還沒跑時讀到 0，不算
    else if (name in dynPeak) dynPeak[name] = Math.max(dynPeak[name], v);
}
// 每個數字可以設的範圍（面板的數字框用同樣的範圍，在 工具/建立patch.py 的 FXC；要改兩邊一起改）
var FX_RANGE = { on: [0, 1], echoProb: [0, 1], echoCount: [0, 6], echoTime: [60, 2000], echoDecay: [0, 0.95], echoWet: [0, 1.5], echoRev: [0, 1],
    revProb: [0, 1], revSend: [0, 2], stretchProb: [0, 1], stretchX: [1.5, 6], stretchWet: [0, 1.5], echoTail: [0.1, 3], stretchSrc: [0.2, 4] };
function fxChance(p, f) { return FX.on ? p * lerp(0.3, 1, f === undefined ? state.eff || 0 : f) : 0; }

// ================================================================ 資料來源：即時資料或模擬資料（v1.6，2026-11-19）
// 破碎度、跳動、回來有兩個來源，面板右上的「資料來源」選一個（訊息 datasource 0／1）：
//   即時資料：外部控制輸入 送來的（sim.py --udp、即時橋.py、之後的判斷層）。① 輸入把 /cl/hour、/cl/frag、/cl/jump、/cl/back 加上 live 送給指揮。
//   模擬資料：指揮自己播放事先算好的一週，不必跑任何 Python。資料在 主控/模擬資料/<情境>.json，
//            由 demo.py 從 ../資料驅動模擬/output_模擬/<情境>/timeline.csv 轉成（每分鐘一格）。
// 兩邊的破碎度、小時都各自記著，指揮只用選中的那一邊；切換時馬上改用那一邊最後的值（和手動推桿的切換一樣）。
// 選模擬資料時，外部控制輸入 的跳動、回來不理，破碎度、小時只記著不用（都算進每 10 秒統計的「忽略即時」）。

// 播放的規則（2026-11-19 定）：
//   從中間開始播，前面的跳動、回來不補送；起點那一分鐘的破碎度與事件會送（和 sim.py --from 一樣）。破碎度是從開缸一路算過來的，起點的值和整週連著播一樣。
//   只在播放中送資料。暫停時指揮停在最後收到的值；暫停時改起點只移動播放位置，按「播放」才從那裡送。
//   按「播放」會把資料來源切到模擬資料；資料來源切回即時資料時，模擬自動暫停。
//   改情境、第幾天、幾時、幾分＝改起點：播放中就直接跳過去，從新的起點繼續播。
var SIM = {
    scenario: "demo", // 開檔時選好的情境（選單的內容在 模擬資料/清單.json，由 demo.py 產生）
    day: 1, hh: 10, mm: 0,  // 開檔時的起點：開缸後第幾天（1 到 7，第 1 天是開缸那天）、幾時幾分。第 1 天 10:00 就是開缸那一刻（開缸時間在模擬資料裡）
    speed: 1,               // 開檔時的播放速度（倍）。1 = 真實速度，一分鐘的資料播一分鐘
    loop: 1                 // 播完第 168 小時：1 = 從開缸那一刻再播（像每週換液後的新一批）；0 = 停住，破碎度停在最後的值
};
// 面板「播放速度」選單：倍數與選單上的字。啟動時由指揮填進選單；工具/建立patch.py 的 SIM_SPEEDS 是開檔前先顯示的同一份，改這裡也一起改那裡
var SIM_SPEEDS = [[1, "×1 真實速度"], [10, "×10（1 小時＝6 分鐘）"], [60, "×60（1 小時＝1 分鐘）"], [360, "×360（1 天＝4 分鐘）"], [2016, "×2016（一週＝5 分鐘）"]];

// ================================================================ 狀態
var M = null;              // 素材清單（cl_material.json）
var BASE = "";             // 主控資料夾的絕對路徑，結尾有 /
var state = {
    source: "manual",         // osc = 聽外部送來的；manual = 面板的推桿
    target: 0, frag: 0,    // 目標破碎度、目前（滑動中的）破碎度
    fragB: 0, hour: -1,
    themeIdx: 0, themeStart: 0,
    recent: [],
    blockedUntil: 0,       // 「回來」進行中，到這個時間前不出新的質地聲
    lastJump: 0,
    wasHigh: false,
    cycle: null, eff: 0, jumpsSince: 0,
    next: {}, queue: [],
    count: {}, running: false, last: 0,
    fgUntil: 0,            // 浮出的句子（或「回來」那一句）播到這個時間：這段期間不起新的 Dicy2 重組（v1.8）
    period: 0,             // 面板按了第幾個時期（1 到 3；0 = 沒有）。手動拉推桿、切回聽資料、還原時歸零
    serial: 0,             // 換時期就加一：之前排好、還沒發生的重組疊層不播
    dicyUntil: 0,          // 已經送出的重組最晚響到什麼時候（「回來」用它決定重組那一層多久後才放回來）
    demoUntil: 0           // 試聽重組：上一次還沒播完不接受下一次
};
var tick = new Task(onTick, this);
// 同一台 Max 只能有一個主控在跑（不小心開兩次，聲音會加倍）。用 Global 記誰在跑、最後心跳時間。
var G = new Global("cl_public_main");
var MY_ID = Math.random().toString(36).slice(2);
tick.interval = 20;

// ================================================================ 工具
function rnd(a, b) { return a + Math.random() * (b - a); }
function rint(n) { return Math.floor(Math.random() * n); }
function choice(arr) { return arr[rint(arr.length)]; }
function expo(rate) { return -Math.log(1 - Math.random()) / rate; }     // 平均每秒 rate 次的間隔（秒）
function now() { return Date.now(); }
function cents(c) { return Math.pow(2, c / 1200); }
function log() { var a = ["/cl/log"].concat(Array.prototype.slice.call(arguments)); outlet(5, a); }
function bump(k) { state.count[k] = (state.count[k] || 0) + 1; }
function later(ms, fn, keep) { state.queue.push({ t: now() + ms, fn: fn, keep: keep }); }   // keep：「回來」清佇列時不要清掉
// 送到 patch 裡的 receive（不用接線）：mix("gate", 0, 1500) → [r cl_gate]
function mix(name) { messnamed.apply(null, ["cl_" + name].concat(Array.prototype.slice.call(arguments, 1))); }
var LAYER_KEYS = ["speech", "dicy", "surface", "bubbles", "body", "breath", "events", "beds", "reverb"];   // dicy：Dicy2 重組（v1.8，自己一層）
// 這幾層走前景聲部（另一組 poly~）：聲音長、不能被大量氣泡擠掉（2026-11-14 發現浮出的句子常被搶走聲部）
var FG_VOICES = { surface: 1, events: 1, breath: 1 };   // 聲部分組用；和總輸出閃避的前景（工具/建立patch.py 的 FOREGROUND：話語片段、浮出的句子）是不同的名單
var LAYER_NAMES = { speech: "話語片段", dicy: "Dicy2重組", surface: "浮出的句子", bubbles: "氣泡", body: "身體聲", breath: "呼吸", events: "事件", beds: "基底", reverb: "水下殘響" };
var VIZ_LAYERS = { speech: 0, surface: 1, bubbles: 2, body: 3, breath: 4, events: 5, dicy: 6 };   // 空間顯示（cl_spaceview.js）的顏色順序
var SELF = this;

function resolve(rel) {   // 把 ../ 解開，Max 讀檔才不會出錯
    var parts = (BASE + rel).split("/"), out = [];
    for (var i = 0; i < parts.length; i++) {
        if (parts[i] === "..") out.pop(); else if (parts[i] !== "." ) out.push(parts[i]);
    }
    return out.join("/");
}

function gains(ch, g) { var v = [0, 0, 0, 0]; v[ch] = g === undefined ? 1 : g; return v; }
function pickCh(f) { return Math.random() > RULES.spread(f) ? PARAMS.home : (PARAMS.home + 1 + rint(3)) % 4; }

// 送一個聲音給聲部。out：0 質地、1 事件。
// item：素材清單裡的一筆；startSec、durSec 是素材上的位置與長度；rate 播放速度。
// o.wobble 磁帶漂移幅度（音分）、o.center 固定偏移（音分）、o.stopMs 停帶（最後幾毫秒音高往下掉到停）。
// o.bus 分層名稱：speech 話語片段、surface 浮出的句子、bubbles 氣泡、body 身體聲、breath 呼吸、events 事件。
//   每一層在 patch 裡有自己的通道條（FX 插槽、音量、靜音、分軌錄音）。
// o.reverse 倒著播；o.gainsEnd 結束時四個聲道的音量（和 o.gains 不同時，聲音在這段時間內從一邊滑到另一邊）；
// o.stretch 交給拉長聲部（o.rate 變成「速度」，音高不變）；o.kind、o.parent 只給空間顯示用。
// 回傳這個聲音的編號（空間顯示用它把回聲和原聲連起來）。
var EVID = 0;
// 磁帶機（v1.7）：氣泡、身體聲、呼吸三層的 FX 插槽裡內嵌的 gen~（程式在 建立patch.py 的 TAPE_CODE）。amt 晃動與飽和的量，drop 斷續（斑駁）的量，tone 磁頭高頻流失（Hz）。
// 啟動與還原時由 tapeInit() 送出；臨時改用 tape <層> <名稱> <值>，例如 tape bubbles amt 1.4

// amt 降一半、drop 降到三到四成；wow、flut 乘上 amt 才是實際的晃動，所以跟著加倍，磁帶的晃動感不變。原值 bubbles 1.2/0.9/1.2/1.0、body 0.9/0.7/1.0/0.8、breath 0.8/0.6/1.0/0.6
var TAPE = { bubbles: { amt: 0.6, drop: 0.35, wow: 2.4, flut: 2.0, tone: 2600 },
             body:    { amt: 0.5, drop: 0.3, wow: 1.8, flut: 1.44, tone: 2200 },
             breath:  { amt: 0.5, drop: 0.25, wow: 1.6, flut: 0.96, tone: 2400 } };
var TAPE_DEFAULT = JSON.stringify(TAPE);
var TAPE_RANGE = { amt: [0, 2], drop: [0, 1], wow: [0, 3], flut: [0, 3], tone: [500, 12000] };
function tapeInit() { for (var k in TAPE) for (var n in TAPE[k]) messnamed("cl_tape_" + k, n, TAPE[k][n]); }
function tape(k, n, v) {
    k = String(k); n = String(n); v = parseFloat(v);
    if (!TAPE[k] || !TAPE_RANGE[n] || !isFinite(v)) { post("主控：tape <bubbles|body|breath> <amt|drop|wow|flut|tone> <值>\n"); return; }
    TAPE[k][n] = Math.max(TAPE_RANGE[n][0], Math.min(TAPE_RANGE[n][1], v)); messnamed("cl_tape_" + k, n, TAPE[k][n]); log("tape", k, n, TAPE[k][n]);
}
// 示範用：暫時不產生某一層的聲音（layer <層> 0 關、1 開）。和面板的靜音不同：關掉的層連空間顯示也不畫。基底與水下殘響不經過這裡，用面板的靜音
var LAYER_ON = {};
function layer(key, v) { LAYER_ON[String(key)] = (v === 0 || v === "0") ? 0 : 1; log("layer", String(key), LAYER_ON[String(key)]); }
function play(out, item, startSec, durSec, o) {
    o = o || {};
    if (LAYER_ON[o.bus || (out === 1 ? "events" : "speech")] === 0) return 0;
    var rate = o.rate || 1;
    var durMs = Math.max(30, durSec / rate * 1000);
    var cap = durMs * (o.fadeCap || 1 / 3);       // 淡入、淡出各最多佔長度的多少（預設三分之一；交疊的一串用 0.5）
    var fin = Math.min(o.fadeIn === undefined ? 15 : o.fadeIn, cap);
    var fout = Math.min(o.fadeOut === undefined ? 40 : o.fadeOut, cap);
    var g = (o.gain === undefined ? 1 : o.gain) * (item.gain || 1);
    var ch = o.gains || [1, 0, 0, 0], ce = o.gainsEnd || ch;
    var stopMs = o.stopMs || 0, stopAt = stopMs > 0 ? Math.max(1, durMs - stopMs) : 0;
    // lores~ 的截止頻率太接近取樣率的一半會不穩、把高頻放大（水晶聲曾因此破音），上限 12 kHz
    var lp = Math.min(o.lp || 12000, 12000);
    var bus = o.bus || (out === 1 ? "events" : "speech");
    var id = ++EVID, kind = o.kind || (o.reverse ? 2 : 0);
    // 倒著播：從這一段的尾端開始，速度給負的
    var startMs = (o.reverse ? Math.min(startSec + durSec, (item.dur || startSec + durSec) - 0.005) : startSec) * 1000;
    if (bus === "dicy") state.dicyUntil = Math.max(state.dicyUntil, now() + durMs);
    outlet(o.stretch ? 2 : (bus === "dicy" ? 3 : (FG_VOICES[bus] ? 1 : 0)), "note", 1, startMs, durMs, o.reverse ? -rate : rate, lp, g,
        ch[0], ch[1], ch[2], ch[3], ce[0], ce[1], ce[2], ce[3], fin, Math.max(0, durMs - fin - fout), fout,
        o.wobble || 0, o.center || 0, (o.rev || 0) * FX.revSend, stopAt, stopMs || 600,
        "L_" + bus, resolve(item.path));
    // 空間顯示視窗：層、開始的四個音量、長度、編號、原聲的編號、種類（0 一般 1 回聲 2 反向 3 反向的回聲 4 拉長）、結束的四個音量
    messnamed("cl_viz", "ev", VIZ_LAYERS[bus], ch[0], ch[1], ch[2], ch[3], durMs, id, o.parent || 0, kind, ce[0], ce[1], ce[2], ce[3]);
    return id;
}

// ---------------------------------------------------------------- 效果
function mainCh(g) { var k = 0; g = g || [1, 0, 0, 0]; for (var i = 1; i < 4; i++) if (g[i] > g[k]) k = i; return k; }
// 回聲（ping-pong delay）：把聲音的一小段在接下來幾顆喇叭各播一次，一次比一次小聲、悶。
// head = true 重複開頭（鐘、身體聲這類一敲就響的聲音）；否則重複尾巴（話語：像最後幾個字被留住）。
// o 是原聲的參數（rate、lp、gain、gains、wobble、rev、bus），parent 是原聲的編號。
function echoes(out, item, startSec, durSec, o, parent, head) {
    var rate = o.rate || 1, playT = durSec / rate, T = Math.min(playT, FX.echoTail);
    var back = !!o.reverse, fromStart = head ? !back : back;     // 原聲倒著播時，最後聽到的是素材的開頭
    var src0 = fromStart ? startSec : startSec + (playT - T) * rate, t0 = head ? 0 : (playT - T) * 1000;
    var step = Math.max(60, FX.echoTime) * rnd(0.7, 1.3), from = mainCh(o.gains), dir = Math.random() < 0.5 ? 1 : 3;
    var n = Math.min(6, Math.round(FX.echoCount)), g0 = (o.gain === undefined ? 1 : o.gain) * FX.echoWet, prev = { id: parent };
    if (n < 1 || g0 < 0.02) return;                               // 次數或 wet 是 0：沒有回聲，也不計數
    for (var k = 1; k <= n; k++) {
        var gk = g0 * Math.pow(FX.echoDecay, k - 1);
        if (gk < 0.02) break;
        (function (k, gk) { later(t0 + k * step, function () {
            var flip = Math.random() < FX.echoRev, rv = flip !== back;   // flip：這一次和原聲的方向相反（reverse delay）
            prev.id = play(out, item, src0, T * rate, { rate: rate, reverse: rv, lp: Math.max(250, Math.min(o.lp || 12000, 6000) * Math.pow(0.8, k)), gain: gk,   // 每次更悶，但不低於 250 Hz（再低就聽不出是同一句）
                gains: gains((from + dir * k) % 4), wobble: (o.wobble || 0) + 6, center: o.center || 0, rev: Math.max(o.rev || 0, 0.3),
                fadeIn: 10, fadeOut: Math.min(150, T * 300), bus: o.bus, kind: flip ? 3 : 1, parent: prev.id });
        }); })(k, gk);
    }
    bump("回聲"); log("fx", "echo", o.bus || "", n, Math.round(step));
}
// 拉長並移動：同一段聲音另外播一份放慢的（音高不變），從原來那顆喇叭滑到另一顆。
function stretched(item, startSec, durSec, o, parent) {
    var L = Math.min(durSec, FX.stretchSrc), X = Math.max(1.2, FX.stretchX);
    var from = mainCh(o.gains), to = (from + 1 + rint(3)) % 4;
    bump("拉長"); log("fx", "stretch", o.bus || "", X, from + 1, to + 1);
    // 拉長聲部的速度不影響音高，所以另外告訴它原聲的音高（center，音分）：原聲用 0.6 倍速播，音高低約 884 音分，拉長那一份也低這麼多
    return play(0, item, startSec, L, { rate: (o.rate || 1) / X, stretch: 1, center: 1200 * Math.log(o.rate || 1) / Math.LN2, lp: Math.min(o.lp || 12000, 5000),
        gain: (o.gain === undefined ? 1 : o.gain) * FX.stretchWet, gains: gains(from), gainsEnd: gains(to),
        wobble: (o.wobble || 0) + 8, rev: Math.max(o.rev || 0, 0.35), fadeIn: 120, fadeOut: 700, bus: o.bus, kind: 4, parent: parent });
}
// 試聽（面板的三顆按鈕）：挑一句話，在事件層從「家」喇叭播一次，加上指定的效果
function findSpeech(id) {          // 用句子編號找句子（例如 W012）；找不到回 null
    if (!M || id === undefined || id === null || id === 0 || id === "") return null;
    for (var i = 0; i < M.speech.length; i++) if (M.speech[i].id === String(id)) return M.speech[i];
    return null;
}
function fxdemo(kind, rate, id) {  // rate（選用，0 = 不指定）：原聲的播放速度，例如 0.6；id（選用）：指定哪一句
    if (!M) return;
    var s = findSpeech(id) || pickSpeech(4), d = Math.min(s.dur, 2.2);
    var base = { lp: 6000, gain: LEVEL.surface, gains: gains(PARAMS.home), wobble: 8, rev: 0.2, fadeIn: 20, fadeOut: 80, bus: "events" };
    rate = parseFloat(rate); if (isFinite(rate) && rate > 0.2 && rate < 2) base.rate = rate;
    var o = {}; for (var k in base) o[k] = base[k];
    if (kind === "reverse") o.reverse = true;
    var id = play(1, s, 0, d, o);
    if (kind === "echo") echoes(1, s, 0, d, base, id);
    if (kind === "stretch") stretched(s, 0, d, base, id);
    log("fxdemo", String(kind), s.id);
    outlet(4, "event", "set", "試聽 " + kind + "  " + clock());
}
function say(id) {                 // 播一句完整、清楚的話（示範用；從「家」喇叭出來，走浮出的句子那一層）。id（選用）：指定哪一句
    if (!M) return;
    var s = findSpeech(id);
    if (!s) { surfaceSentence(Math.min(state.eff || 0, 0.4)); return; }
    play(0, s, 0, s.dur, { lp: 9000, gain: LEVEL.surface, gains: gains(PARAMS.home), wobble: 8, rev: 0.12, fadeIn: 60, fadeOut: 300, bus: "surface" });
    state.fgUntil = Math.max(state.fgUntil, now() + s.dur * 1000);
    bump("浮出"); log("surface", s.id, s.theme, s.voice, s.ko, s.zh);
}
// ================================================================ Dicy2 重組（v1.8）
// 素材：音檔/07_Dicy2重組/（工具/產生Dicy2試聽.py --library 產生；清單在 cl_material.json 的 dicy）。
//   順序是事先讓 Dicy2 伺服器排的（cl_dicy2.json，工具/產生Dicy2序列.py），展場不跑 Dicy2。每個檔是一串重組好的話語，分五級：
//   1 最接近原句（照原順序走得久、播整段）到 5 最碎（0.2 秒的片段重疊七成）。
// 播哪一級：v1.14 起預設看起伏後的破碎度（state.eff，DICY.levelEff = 1）；levelEff = 0 是 v1.13 的做法，只看資料的落差（state.frag，面板上括號裡的「資料」）。手動時兩個都是推桿。
// 怎麼播（v1.10 起預設改用「連續播法」，見下面那一節；這裡寫的是 DICY.flow = 0 時的舊播法）：
//   從檔裡取一截（起點、終點對齊片段），走自己的一層（面板「Dicy2 重組」）與自己的聲部（出口 4）。
//   疊層照 2026-11-17 概念影片（工具/示範影片/韓國方進度版/stages_demo.py:131-155）：第二層同一截晚 1.9 秒、較悶、從隔壁喇叭；
//   第三層每三個片段取一個倒著播、晚 3.4 秒、更悶、從另一邊。接近預測（第 1、2 級）只播一層，才是「一句一句」。
// 和其他人聲的分工：水下的話語片段最悶（900 到 320 Hz）、浮出的句子最清楚（9000 Hz），重組在中間；浮出的句子在響的時候不起新的重組。
var DICY = {
    on: 1,                                  // 0 = 不播重組
    amount: 1,                              // 面板「多常出現」：各級比例一起乘的倍數（0 到 2；0 = 不播）
    share: [0.25, 0.3, 0.45, 0.4, 0.35],    // 各級：話語事件裡多少比例改播重組
    layers: [1, 1, 3, 2, 1],                // 各級疊幾層（第 5 級的檔本身已經同時約三個聲音）
    wait: [1.0, 1.0, 0.8, 0.8, 0.8],        // 播了重組之後，下一個話語事件至少等這一截長度的幾倍
    stack: 1,                               // 面板「疊層」：0 = 每一級都只播第一層
    edges: [0.2, 0.4, 0.6, 0.8],            // 資料到幾算下一級（三個時期 0.08、0.5、0.95 是第 1、3、5 級）
    edgeHold: 0.03,                         // 換級要多過分界這麼多才換（往上、往下都一樣；0 = 一過分界就換）。資料停在分界附近上下抖的時候不會一直換級：
                                            //   每換一次級，排好的那一句就中斷，而且小段的紀錄是每一級各自記的，剛換過去的那一級等於沒播過（v1.10 第二輪複查）
    lenClear: 6, lenFar: 2,                 // 每次取多長（秒）：資料 0 到 1，上下三成
    again: 3,                               // 同一截（連續播法：同一個檔、同一小段）至少隔幾分鐘才可以再播（0 = 不管）。這一格都在這段時間內播過，就不播重組：舊播法改播規則切的話語片段，連續播法留空。
                                            //   2026-11-22 從 4 改成 3：連續播法連小段也管之後，4 分鐘時第 1 級只有兩成半到四成半的時間有重組，3 分鐘是三成半到六成（素材少的主題比較少）
    lpClear: 3200, lpFar: 1200,             // 第一層的低通（Hz）：資料 0 到 1
    clear: 0,                               // 面板「放清楚」：1 = 低通改用下面這一組（和試聽頁差不多清楚）
    lpOpenClear: 5000, lpOpenFar: 1800,
    revClear: 0.4, revFar: 0.8,             // 送進水下殘響的量：資料 0 到 1
    l2delay: 1.9, l2lp: 0.55, l2gain: 0.4,              // 第二層：晚幾秒、低通是第一層的幾倍、音量是第一層的幾倍
    l3delay: 3.4, l3lp: 0.38, l3gain: 0.34, l3every: 3, // 第三層：每幾個片段取一個倒著播
    // ---- 連續播法（v1.10，2026-11-22）。說明見下面「連續播法」一節
    flow: 1,                                // 面板「連續」：1 = 整個檔從頭播到尾、一個接一個交疊；0 = 上面的舊播法（話語事件的一部分改播重組的一截）
    flowTakes: [2, 4],                      // 一句接幾個檔（最少、最多），之後留一段空
    flowXfade: 2,                           // 前後兩個檔交疊幾秒
    flowRest: [4, 9],                       // 兩句之間至少空幾秒（最少、最多；再除以面板的「多常出現」）。這一格可以播的檔不夠時會等更久（見 flowShare）
    flowShare: [0.2, 0.25, 0.4, 1, 1],      // 各級：一個檔的小段裡，最多有多少比例是 again 分鐘內才在別的檔播過的，超過就先不播這個檔（1 = 不管小段，只看這個檔自己）。
                                            //   第 1、2 級是整句整段的話，同一段話隔沒多久又出現聽得出來，所以管得嚴；第 4、5 級是 0.2 到 0.35 秒的碎片，每個檔之間本來就共用四成，不管
    flowLpClear: 6500, flowLpFar: 2400,     // 低通（Hz）：破碎度 0 到 1。面板「放清楚」打開時一律用 flowLpClear。2026-12-09 13:04 曾整體降到 3600、1600，傍晚改成只有 cl_tame.json 名單裡的檔降（見 TAME），這裡回到原值
    flowUnder: 0.5,                         // 連續的重組在響的時候，水下的話語片段只留這個比例（不然兩種人聲一直疊在一起）。v1.13 是 0.25；v1.14 改 0.5，兩種人聲疊得起來（影片的做法）
    levelEff: 1,                            // 第幾級看哪個數字（v1.14）：1 = 起伏後的破碎度（state.eff，面板上前面那個數字），沒有資料時也會走到第 3 到 5 級；0 = 只看資料（state.frag，v1.13 的做法）
    female: 1,                              // 面板「女聲優先」：1 = 同一格裡女聲佔比低的檔比較少播
    femaleBias: 0.7,                        // 女聲優先的強度：女聲佔比比這一格最高的檔少 0.6 以上的，被挑到時只有 1 − 這個數 的機率真的播（差得少的按比例）
    fx: 1,                                  // 面板「效果量」（0 到 2）：磁帶、走音、音高錯開一起乘的倍數。0 = 都不加
    fxPitch: 1,                             // 音高錯開：每個檔整個偏移，最多正負 RULES.tape × 效果量 × 這個數（音分），相鄰兩個檔一高一低
    fxMin: 0,                               // 效果的下限（音分），所有檔共用，0 = 不設下限（破碎度 0 時是 10 音分）。名單裡的檔另外用 TAME.fxMin（2026-12-09 加）
    fxDetune: 0.3,                          // 走音：同一個檔疊幾份，每一份和主要那一份差 RULES.tape × 效果量 × 這個數（音分）。音高是用速度改的，所以越播越錯開
    fxCopies: 3,                            // 最多疊幾份（1 到 3；1 = 不疊）。面板「疊層」關掉時只播一份。實際疊幾份看效果的大小，有機率（見 flowTake）
    fxWobble: 0.35,                         // 磁帶：音高慢慢晃的幅度 = RULES.tape × 效果量 × 這個數（音分）
    fxStop: 0.35                            // 磁帶：檔尾停帶（音高往下掉到停）的機率 = 這個數 × 破碎度（一句的最後一個檔加倍）
};
var DICY_RANGE = { on: [0, 1], amount: [0, 2], again: [0, 120], share: [0, 1], layers: [1, 3], wait: [0, 3], stack: [0, 1], edges: [0, 1], edgeHold: [0, 0.2], lenClear: [1, 15], lenFar: [0.5, 15],
    lpClear: [300, 12000], lpFar: [300, 12000], clear: [0, 1], lpOpenClear: [300, 12000], lpOpenFar: [300, 12000], revClear: [0, 1], revFar: [0, 1],
    l2delay: [0, 8], l2lp: [0.1, 1], l2gain: [0, 1], l3delay: [0, 8], l3lp: [0.1, 1], l3gain: [0, 1], l3every: [1, 12],
    levelEff: [0, 1], flow: [0, 1], flowTakes: [1, 8], flowXfade: [0, 6], flowRest: [0, 120], flowShare: [0, 1], flowLpClear: [300, 12000], flowLpFar: [300, 12000], flowUnder: [0, 1],
    female: [0, 1], femaleBias: [0, 1], fx: [0, 2], fxPitch: [0, 3], fxDetune: [0, 2], fxCopies: [1, 3], fxWobble: [0, 2], fxStop: [0, 1], fxMin: [0, 90] };
var DICY_DEFAULT = JSON.stringify(DICY);
// 收斂（2026-12-09 傍晚）：光州現場聽完，13:04 把話語整體變糊變小聲不需要，只要「特別清楚、特別大聲」的那幾個檔變糊。
// 哪些檔由 工具/分析收斂素材.py 挑（最高約 15%），寫進 cl_tame.json（speech 與 dicy 兩組 id）；指揮啟動時讀。沒有這個檔就是沒有名單，全部不收斂。
// 名單裡的檔：低通、效果下限、疊一份副本都維持 13:04 的糊，再小聲 gainDb dB。名單外的檔：低通回 6500、2400（DICY.flowLp*）、效果不設下限、浮出的句子清楚（9000 Hz、不疊副本）。
// 移動（gains 到 gainsEnd、副本跟著主聲走同一條路）、LEVEL、DYN 與收斂無關，所有檔都照現在的做。
var TAME = { gainDb: -3, flowLpClear: 3600, flowLpFar: 1600, fxMin: 30, surfLpWhole: 4500, surfLp: [2200, 3200], surfWobble: 14, surfRev: [0.3, 0.45], copyGain: 0.45, copyLp: 0.8 };
var TAME_GAIN = Math.pow(10, TAME.gainDb / 20);
var TAME_IDS = {};              // id → 1，speech 與 dicy 兩組的 id 不會相同（A-H01 對 02_L1_01）
function tameLoad() {           // 讀 cl_tame.json；讀不到、壞掉都當沒有名單
    TAME_IDS = {};
    try {
        var d = new Dict(); d.import_json(BASE + "cl_tame.json"); var o = JSON.parse(d.stringify()), n = 0;
        ["speech", "dicy"].forEach(function (g) { asList(o && o[g]).forEach(function (id) { TAME_IDS[String(id)] = 1; n++; }); });
        post("主控：收斂名單 " + n + " 個（cl_tame.json）\n"); log("tame-load", n);
    } catch (err) { TAME_IDS = {}; post("主控：讀不到收斂名單，全部照清楚的做：" + err + "\n"); log("tame-load", 0); }
}
function isTame(it) { return !!(it && TAME_IDS[String(it.id)]); }
var D2 = null;                  // 讀進來的素材：{ by: { 主題代碼: { 1: [...], …, 5: [...] } }, n: 檔數, missing: 缺幾個 }
var dicyWaits = 0, dicyPrev = "", dicyStart = {}, dicyFails = 0, dicyOff = false, dicyOffAt = 0, dicyErrs = 0, dicyForce = false, dicyLast = "", dicyLast10 = 0, dicyByLevel = [0, 0, 0, 0, 0];
var DICY_REP = [0.08, 0.3, 0.5, 0.7, 0.95];      // 各級的代表破碎度（試聽指定級別時，長度、低通、殘響照這個算；1、3、5 級就是三個時期）
function dicyInit(keep) {       // init 時呼叫。讀不到、是空的、出錯，都當成沒有素材：不播重組，其他照常。keep：重掃時不動出錯狀態與最近播過的
    var was = {};                              // 重掃（keep）時，內容沒變的檔沿用「取到哪裡、每個片段上次什麼時候播」：缺檔時每 10 分鐘重掃一次，不能每次都從頭來
    if (keep && D2) for (var a0 in D2.by) for (var b0 in D2.by[a0]) D2.by[a0][b0].forEach(function (x) { was[x.id] = x; });
    if (!keep) dicyStart = {};
    var heard0 = keep && D2 && D2.heard ? D2.heard : {};   // 每一小段上次在整檔裡播出的時間（連續播法用）；重掃時留著
    D2 = null;
    if (!keep) { dicyFails = 0; dicyOff = false; dicyLast = ""; }
    try {
        var list = asList(M.dicy), by = {}, n = 0, missing = 0, bad = 0;
        for (var i = 0; i < list.length; i++) {
            var it = list[i], lv = parseInt(it.level), ps = asList(it.ps), ok = isFinite(+it.dur) && +it.dur > 0.3 && lv >= 1 && lv <= 5 && it.path && ps.length >= 2 && ps.length % 2 === 0;
            for (var k = 0; ok && k < ps.length; k += 2) if (!isFinite(+ps[k]) || !isFinite(+ps[k + 1]) || +ps[k] < 0 || +ps[k] + (+ps[k + 1]) > +it.dur + 0.05) ok = false;
            if (!ok) { bad++; continue; }
            var f = new File(resolve(String(it.path)), "read"), there = f.isopen; f.close();
            if (!there) { missing++; continue; }
            var th = String(it.theme);
            if (!by[th]) by[th] = {};
            if (!by[th][lv]) by[th][lv] = [];
            // pass：這個檔是 Dicy2 第幾輪排出來的（同一輪的檔合起來，主題的每一小段只出現一次）。
            // cur：這個檔下一次從第幾個片段接著取；pl：每個片段上次播出的時間（0 = 這次開檔以來還沒播過）。重掃清單時從頭記
            // fem：這個檔裡女聲佔多少（0 到 1；清單沒有這一欄記 -1，「女聲優先」就不管這個檔所在的那一格）
            // th：這個檔屬於哪個主題；sg：這個檔用到哪些小段（同一個主題同一級裡的編號；清單沒有這一欄就是空的，連續播法對這個檔只看檔本身上次什麼時候播過）
            var rec = { id: String(it.id), path: String(it.path), dur: +it.dur, gain: +it.gain || 1, level: lv, pass: parseInt(it.pass) > 0 ? parseInt(it.pass) : 1, fem: (it.fem === undefined || it.fem === null || !isFinite(+it.fem)) ? -1 : clamp01(+it.fem),
                th: th, sg: asList(it.sg).map(Number).filter(function (x) { return x >= 0 && x === Math.floor(x); }), ps: ps.map(Number), cur: 0, pl: ps.slice(0, ps.length / 2).map(function () { return 0; }) };
            var w0 = was[rec.id];
            if (w0 && w0.path === rec.path && w0.dur === rec.dur && w0.pass === rec.pass && w0.ps.length === rec.ps.length && w0.ps.every(function (x, q) { return x === rec.ps[q]; })) { rec.cur = w0.cur; rec.pl = w0.pl; }
            by[th][lv].push(rec); n++;
        }
        if (n) D2 = { by: by, n: n, missing: missing, heard: heard0 };
        post("主控：Dicy2 重組 " + n + " 個檔" + (missing ? "，缺 " + missing + " 個（音檔沒同步過來？）" : "") + (bad ? "，格式不對 " + bad + " 個" : "") + (n ? "" : "：沒有素材，不播重組") + "\n");
        log("dicy-load", n, missing, bad);
    } catch (err) { D2 = null; post("主控：讀 Dicy2 重組素材出錯，不播重組：" + err + "\n"); log("error", "dicy-load", String(err)); }
}
// 素材不齊（沒有素材或缺檔）時每 10 分鐘重讀一次清單與音檔：同步到展場那台時，程式常比音檔早到，指揮啟動當下讀到的是不完整的
function dicyRescan() {
    if (D2 && !D2.missing) return;
    try { var d = new Dict(); d.import_json(BASE + "cl_material.json"); var o = JSON.parse(d.stringify()); if (o && o.dicy) M.dicy = o.dicy; } catch (err) { return; }
    var before = D2 ? D2.n : 0; dicyInit(true);
    if ((D2 ? D2.n : 0) !== before) dicyView();
}
function dicyLevelOf(v) {       // 分界要由小到大；遇到第一個沒過的分界就停（分界設反了也不會讓低的資料跳到高的級）
    var n = 1;
    for (var i = 0; i < DICY.edges.length; i++) { if (v >= DICY.edges[i]) n = i + 2; else break; }
    return Math.max(1, Math.min(5, n));
}
// 現在第幾級：看資料（或手動推桿），不看循環的起伏。換級有遲滯（DICY.edgeHold）：要比分界多過一點才換，回頭也一樣
var dicyLvNow = 0;
function dicyV() { return Math.round(DICY.levelEff) ? (state.eff === undefined ? state.frag : state.eff) : state.frag; }   // 級別與舊播法的長度看哪個數字（v1.14）
function dicyLevel() {
    var v = dicyV(), raw = dicyLevelOf(v), h = DICY.edgeHold;
    if (!dicyLvNow || !(h > 0)) dicyLvNow = raw;
    else if (raw > dicyLvNow) { var up = dicyLevelOf(v - h); if (up > dicyLvNow) dicyLvNow = up; }
    else if (raw < dicyLvNow) { var dn = dicyLevelOf(v + h); if (dn < dicyLvNow) dicyLvNow = dn; }
    return dicyLvNow;
}
function dicyShare(lv) { return DICY.on && !dicyOff && D2 && LAYER_ON.dicy !== 0 ? Math.max(0, Math.min(1, DICY.share[lv - 1] * DICY.amount)) : 0; }
// 在「當下主題 × 這一級」那一格裡挑一截（2026-11-21 改，為了不讓同一截一直重複）：
//   每個檔照順序往下取：這次取到哪裡，下次從那裡接著取，取到檔尾再從頭。每個片段記上次播出的時間。
//   候選是「每個檔接下來要取的那一截」。有還沒播過的：照輪的順序（一輪播完才換下一輪；從哪一輪開始是開檔時隨機抽的），在那一輪的檔之間亂數挑
//   （有別的檔可挑就不連續兩次取同一個檔）；都播過了，挑最久沒播的那一截。
//   最久沒播的那一截也在 DICY.again 分鐘內播過：回傳 wait（這次不播重組，由呼叫的地方改播規則切的話語片段）。
//   any = true（試聽按鈕）不管隔多久，一定挑一截。這一格是空的才借別的主題的同一級。
// 回傳 null（沒有素材）、{ wait: true }、或 { it, from, i0, i1, iz, st, len }（i0 到 i1 是這一截的片段，iz 是下一截從第幾個片段開始）。這裡不動任何紀錄，真的播出去之後由 dicyMark() 記。
function dicyWindow(it, want) {                  // 這個檔接下來要取的那一截：起點對齊片段的起點，終點取最接近目標長度的片段終點
    var ps = it.ps, np = ps.length / 2, i0 = it.cur < np ? it.cur : 0;
    // 剩下的尾巴太短（不到目標的一半，也不到 1.5 秒）就不取，從頭開始
    if (i0 > 0 && it.dur - ps[2 * i0] < Math.max(1.5, want * 0.5)) i0 = 0;
    var st = ps[2 * i0], en = it.dur - 0.01, bd = Infinity, i1 = np - 1;
    for (var j = i0; j < np; j++) { var e = ps[2 * j] + ps[2 * j + 1], dd = Math.abs(e - (st + want)); if (dd < bd) { bd = dd; en = Math.min(e, it.dur - 0.01); i1 = j; } }
    if (en - st < 0.3) { i0 = 0; st = 0; en = Math.min(it.dur - 0.01, want); i1 = np - 1; }   // 保險：片段表怪怪的就從檔頭取一截
    // 第 2 級以上的檔，片段之間本來就有重疊（下一個片段在上一個結束前就開始）。「這一截用到的片段」算到起點落在這一截裡的每一個，
    // 下一截從第一個起點不在這一截裡的片段開始：兩截在檔裡的時間不重疊
    var iz = i1 + 1;
    while (iz < np && ps[2 * iz] < en - 0.02) iz++;
    var last = 0;
    for (var k = i0; k < iz; k++) if (it.pl[k] > last) last = it.pl[k];
    return { it: it, i0: i0, i1: i1, iz: iz, st: st, len: en - st, last: last };
}
function dicyCell(lv) {                          // 「當下主題 × 這一級」那一格；空的才借別的主題的同一級。回傳 { cell, from } 或 null
    var th = curTheme().code, cell = D2.by[th] && D2.by[th][lv];
    if (cell && cell.length) return { cell: cell, from: th };
    var ks = Object.keys(D2.by).filter(function (k) { return D2.by[k][lv] && D2.by[k][lv].length; });
    if (!ks.length) return null;
    var from = ks[rint(ks.length)];
    return { cell: D2.by[from][lv], from: from };
}
function dicyPick(lv, want, any) {
    var c = dicyCell(lv); if (!c) return null;
    return dicyChoose(c.cell, c.from, lv, function (it) { return dicyWindow(it, want); }, any);
}
// 在一格裡挑：win(檔) 回傳這個檔的候選（舊播法是「接下來要取的那一截」，連續播法是整個檔）
function dicyChoose(cell, from, lv, win, any) {
    var fresh = [], oldest = null;
    for (var i = 0; i < cell.length; i++) {
        var w = win(cell[i]);
        if (w.last === 0) fresh.push(w);
        else if (!oldest || w.last < oldest.last) oldest = w;
    }
    if (fresh.length > 1) {
        // 一輪播完才換下一輪：同一輪的檔之間沒有共用的小段，照輪播，同一小段再出現時至少隔了一整輪。
        // 從哪一輪開始，每一格在開檔後第一次用到時隨機抽（dicyStart）：不然每次重開都先播第 1 輪，常重開的話後面幾輪很少輪到
        var P = [], key = from + "|" + lv;
        for (var a = 0; a < cell.length; a++) if (P.indexOf(cell[a].pass) < 0) P.push(cell[a].pass);
        P.sort(function (x, y) { return x - y; });
        if (dicyStart[key] === undefined) dicyStart[key] = rint(1000000);
        var s0 = dicyStart[key] % P.length, rank = function (w) { return (P.indexOf(w.it.pass) - s0 + P.length) % P.length; }, r0 = Infinity;
        for (var b = 0; b < fresh.length; b++) if (rank(fresh[b]) < r0) r0 = rank(fresh[b]);
        fresh = fresh.filter(function (w) { return rank(w) === r0; });
        var others = fresh.filter(function (w) { return w.it.id !== dicyPrev; });   // 還有別的檔可以挑，就不連續兩次取同一個檔
        if (others.length) fresh = others;
    }
    var pick = fresh.length ? choice(fresh) : oldest;
    if (!pick) return null;
    if (!any && pick.last > 0 && DICY.again > 0 && now() - pick.last < DICY.again * 60000) return { wait: true };
    pick.from = from;
    return pick;
}
function dicyMark(w) {                           // 這一截播出去了：記時間，下次從它後面接著取
    var t = now();
    for (var k = w.i0; k < w.iz; k++) w.it.pl[k] = t;
    w.it.cur = w.iz < w.it.ps.length / 2 ? w.iz : 0;
    dicyPrev = w.it.id;
}
// 播一段重組。lv：第幾級；demo：試聽（從「家」喇叭）。回傳第一層的長度（毫秒）；沒有可播的回傳 0
function dicyEvent(lv, demo, vfix) {
    if (!D2 || LAYER_ON.dicy === 0) return 0;
    var v = clamp01(vfix === undefined ? dicyV() : vfix), want = lerp(DICY.lenClear, DICY.lenFar, v) * rnd(0.7, 1.3);
    var pk = dicyPick(lv, want, !!demo); if (!pk) return 0;
    if (pk.wait) { dicyWaits++; dicyLast = "這一格都剛播過"; dicyView(); return 0; }     // 每一截都剛播過：這次不播重組（呼叫的地方會改播規則切的話語片段）
    var it = pk.it, ps = it.ps, np = ps.length / 2, i0 = pk.i0, i1 = pk.i1, st = pk.st, len = pk.len;
    var c = RULES.tape(v), drift = cents(c * 0.3 * (Math.random() < 0.5 ? -1 : 1) * 0.5);      // 只帶磁帶漂移，不疊聲（疊聲是話語片段的事）
    var ch0 = demo ? PARAMS.home : pickCh(v), dir = Math.random() < 0.5 ? 1 : 3;
    var lp1 = (DICY.clear ? lerp(DICY.lpOpenClear, DICY.lpOpenFar, v) : explerp(DICY.lpClear, DICY.lpFar, v)) * camLowpass();
    var rv = lerp(DICY.revClear, DICY.revFar, v), nl = DICY.stack ? Math.round(DICY.layers[lv - 1]) : 1, ser = state.serial;
    if (!play(0, it, st, len, { rate: drift, lp: lp1, gain: LEVEL.dicy, gains: gains(ch0), wobble: c * 0.3, rev: rv, fadeIn: 150, fadeOut: 300, bus: "dicy" })) return 0;
    dicyMark(pk);
    if (nl >= 2 && DICY.l2gain > 0) later(DICY.l2delay * 1000, function () {
        if (ser !== state.serial) return;
        play(0, it, st, len, { rate: drift, lp: lp1 * DICY.l2lp, gain: LEVEL.dicy * DICY.l2gain, gains: gains((ch0 + dir) % 4), wobble: c * 0.4 + 6, rev: Math.min(1, rv + 0.2), fadeIn: 150, fadeOut: 300, bus: "dicy" });
    });
    if (nl >= 3 && DICY.l3gain > 0 && np) {
        var every = Math.max(1, Math.round(DICY.l3every));
        for (var q = i0; q <= i1; q += every) {
            (function (ts, td) {
                if (td < 0.12 || ts + td > it.dur) return;
                later(DICY.l3delay * 1000 + (ts - st) / drift * 1000, function () {
                    if (ser !== state.serial) return;
                    play(0, it, ts, td, { rate: drift, lp: lp1 * DICY.l3lp, gain: LEVEL.dicy * DICY.l3gain, gains: gains((ch0 + 4 - dir) % 4), wobble: c * 0.4 + 8, rev: Math.min(1, rv + 0.3),
                        reverse: true, fadeIn: td * 400, fadeOut: td * 400, fadeCap: 0.4, bus: "dicy" });
                });
            })(ps[2 * q], ps[2 * q + 1]);
        }
    }
    dicyByLevel[lv - 1]++; dicyLast = it.id + (pk.from !== curTheme().code ? "（借）" : "");
    bump("重組"); log("dicy", it.id, curTheme().code, lv, Math.round(len * 100) / 100, nl, ch0 + 1, pk.from, Math.round(st * 100) / 100);   // 最後一欄：這一截在檔裡的起點（秒）
    dicyView();
    return len / drift * 1000;
}
// ---------------------------------------------------------------- 連續播法（v1.10，2026-11-22）

//   做效果例如 tape 跟 detune 跟音高錯開」。那兩段和平常的差別：重組的話語整個檔從頭播到尾、一個接一個（前後交疊約 2 秒）、聲音亮（低通 6500 Hz 上下）、
//   每個檔從一顆喇叭滑到另一顆、以女聲為主；水下的話語片段與浮出的句子很少或沒有。
// 做法（DICY.flow 是 1 時；0 回到上面的舊播法）：
//   時間：重組自己排（state.next.flow、flowTick），不再從話語事件裡分出來。一「句」是連續 2 到 4 個檔，之後留一段空，等這一格又有檔可以播才開始下一句。
//   同一段話不要隔沒多久又出現（2026-11-22 複查後加）：同一格的檔是用同一批句子重組的，不同輪的檔會用到同一小段。只管「同一個檔隔 again 分鐘」時，
//     第 1 級幾乎一直在響，量到約一半的內容是 4 分鐘內才在別的檔聽過的（舊播法約 4%）。所以另外記每一小段上次播出的時間（D2.heard），
//     一個檔的小段裡 again 分鐘內播過的超過 DICY.flowShare 的比例，就先不播它。結果是第 1 到 3 級大約播一句、空一兩句的時間；空的時候是水、身體聲與其他人聲。
//     想多播一點：把 again 調小，或把 flowShare 調大（代價是同一段話比較快再出現）。
//   挑檔：和舊播法同一份紀錄（每個片段上次播出的時間、照輪播、不連續挑同一個檔），只是一次用掉整個檔，而且只在「可以播」的檔裡挑。
//   女聲優先：同一格裡，女聲佔比比最高的那個檔低的，被挑到時有一定機率略過（當成播過、不出聲），所以男聲多的檔比較少輪到。整格都是男聲的主題不受影響。
//   效果：大小跟著破碎度（state.eff，和其他層用的是同一個數字；試聽指定級別時用那一級的代表值）乘上面板的「效果量」。
//     磁帶＝音高慢慢晃，偶爾在檔尾停帶；音高錯開＝每個檔整個高一點或低一點，相鄰兩個一高一低；
//     走音＝同一個檔疊 2 到 3 份，各差幾個音分、從不同的喇叭出來。音高是用速度改的，所以幾份之間越播越錯開（開頭像齊唱，後面像回音）。
//   和其他人聲：浮出的句子等一句（連續幾個檔）快播完才出來，它在響的時候不起新的一句；重組在響的時候，水下的話語片段只留 DICY.flowUnder。
// 播哪一級仍然看資料（state.frag），和舊播法一樣。已經送出的檔停不下來（聲部沒有中途停止的指令），正在播的那個檔一定會播完：
//   按時期按鈕時，新的一句 0.6 秒後就開始，和它疊在一起（最久十幾秒）；資料或推桿讓級別改變、換主題時，新的一句等它播完、空一段才開始，不會疊。
// until：最後送出的那個檔（主要那一份）播到什麼時候；left：這一句還要接幾個檔；plan：這一句排好、還沒播的檔；key：這一句是哪個主題哪一級排的；from：素材的主題；
// ends：還在響的檔（主要那一份）各自播到什麼時候；since：從什麼時候開始等這一格有檔可以播（0 = 沒在等）；want：這一句想接幾個檔；ch：上一個檔結束在哪顆喇叭；
// sign：下一個檔音高往上還是往下；rest：上一次兩句之間至少要空幾秒；skips：這 10 秒因為女聲優先略過幾個檔；
// told：這一次等素材已經在面板與統計記過了；nextKey：下一句的時間是照哪個主題哪一級算的（換了主題或級別就重算）；
// force：按了時期按鈕，下一句不管「剛播過」；forced：正在播的這一句是這樣排的
var FLOW0 = JSON.stringify({ until: 0, left: 0, plan: [], key: "", from: "", ends: [], since: 0, want: 2, told: 0, nextKey: "", force: 0, forced: 0, ch: -1, sign: 1, dir: 1, rest: 0, skips: 0 });
var flow = JSON.parse(FLOW0);
function flowOn() { return !!(Math.round(DICY.flow) && DICY.on && !dicyOff && D2 && LAYER_ON.dicy !== 0 && DICY.amount > 0); }
function flowBusy(t) { return t < flow.until - 1500 || (flow.left > 0 && t < flow.until + 500); }   // 一句還沒播完（最後一個檔剩不到 1.5 秒算快播完）
function dicyWhole(it) {                         // 整個檔當一截
    var np = it.ps.length / 2, last = 0;
    for (var k = 0; k < np; k++) if (it.pl[k] > last) last = it.pl[k];
    return { it: it, i0: 0, i1: np - 1, iz: np, st: 0, len: it.dur - 0.01, last: last };
}
function flowTop(cell) {                         // 這一格女聲佔比最高是多少；有檔沒記佔比就回 -1（這一格不分男女）
    var top = -1;
    for (var i = 0; i < cell.length; i++) { if (cell[i].fem < 0) return -1; if (cell[i].fem > top) top = cell[i].fem; }
    return top;
}
function flowKeep(it, top) {                     // 女聲優先：這個檔被挑到時真的播出的機率
    if (!Math.round(DICY.female) || !(DICY.femaleBias > 0) || it.fem < 0 || top < 0) return 1;
    return 1 - DICY.femaleBias * clampR((top - it.fem) / 0.6, 0, 1);
}
// 這個檔什麼時候可以再播（毫秒時間；小於等於現在就是可以播）。兩個條件都要過：
//   檔本身上次播出（或被女聲優先略過）已經隔滿 again 分鐘；它的小段裡，again 分鐘內在任何一個整檔播過的，不超過 flowShare 的比例。
// used（選用）：這一句前面已經排進去的小段，當成剛播過。again 是 0 就都不管。小段的編號每個主題每一級各自編，紀錄也照主題與級分開
function flowReadyAt(it, t, used) {
    var gap = DICY.again * 60000; if (!(gap > 0)) return 0;
    var last = 0, k;
    for (k = 0; k < it.pl.length; k++) if (it.pl[k] > last) last = it.pl[k];
    var ready = last > 0 ? last + gap : 0, H = D2.heard[it.th + "|" + it.level], n = it.sg.length;
    if (n && (H || used)) {
        var ex = [];                                                     // 還沒隔滿的小段，各自什麼時候隔滿
        for (k = 0; k < n; k++) {
            var i = it.sg[k], h = H ? (H[i] || 0) : 0;
            if (used && used[i]) ex.push(t + gap); else if (h > 0 && t - h < gap) ex.push(h + gap);
        }
        var allow = Math.floor(clampR(DICY.flowShare[it.level - 1], 0, 1) * n + 1e-9);
        if (ex.length > allow) { ex.sort(function (a, b) { return a - b; }); ready = Math.max(ready, ex[ex.length - allow - 1]); }
    }
    return ready;
}
// 這一格什麼時候有 k 個檔各自可以播（毫秒時間）。只是估計：它們彼此會不會共用太多小段、女聲優先會不會略過，要到排的時候才知道
function flowNextAt(lv, t, k) {
    var c = dicyCell(lv); if (!c) return t + 60000;
    var r = c.cell.map(function (it) { return flowReadyAt(it, t); }).sort(function (a, b) { return a - b; });
    return r[Math.min(Math.max(1, k), r.length) - 1];
}
// 排一句：從這一格挑最多 n 個可以接著播的檔，後面的不能和前面挑的共用太多小段。回傳 { list, from, size（這一格幾個檔）}，沒有素材回傳 null。
// force（按了時期按鈕）：不管隔多久，從沒播過的、最久沒播的挑起。按鈕按下去要馬上聽得到那一級，寧可這一句和幾分鐘前的重複
// 挑的順序和舊播法同一套（照輪播、先挑沒播過的、不連續挑同一個檔）。女聲優先在這裡擲：沒過的當場記成播過（只記在檔上，不記小段，因為沒有出聲）；
// 過了的記在檔上（ok），到它真的播出之前不再擲（這一句排不成、過幾秒重排時，不會越擲越少）
function flowPlan(lv, t, n, force) {
    var c = dicyCell(lv); if (!c) return null;
    var pool = c.cell.slice(), top = flowTop(c.cell), used = {}, list = [], k;
    while (list.length < n) {
        var can = force ? pool : pool.filter(function (it) { return flowReadyAt(it, t, used) <= t; });
        if (!can.length) break;
        var pk = dicyChoose(can, c.from, lv, dicyWhole, !!force);
        // 可以播的檔都播過了：dicyChoose 會挑最久沒播的那一個，每一輪的順序就固定下來（第 4、5 級每格 12 個檔，量到九成的相鄰兩個檔和上一輪一樣）。
        // 改成在比較久沒播的那一半裡隨機挑（至少兩個）。按時期按鈕的那一句（force）照舊挑最久沒播的
        if (!force && pk && !pk.wait && pk.last > 0) {
            var olds = can.map(dicyWhole).sort(function (x, y) { return x.last - y.last; });
            pk = choice(olds.slice(0, Math.max(2, Math.ceil(olds.length / 2))));
        }
        if (!pk || pk.wait) break;
        var it = pk.it;
        pool = pool.filter(function (x) { return x !== it; });
        if (!it.ok) {
            if (Math.random() < flowKeep(it, top)) it.ok = 1;
            else { for (k = 0; k < it.pl.length; k++) it.pl[k] = t; it.cur = 0; flow.skips++; continue; }   // 略過
        }
        list.push(it);
        for (k = 0; k < it.sg.length; k++) used[it.sg[k]] = 1;
    }
    return { list: list, from: c.from, size: c.cell.length };
}
function flowHeard(it, t) {                      // 整個檔播出去了：記下它的每一小段
    it.ok = 0;
    if (!it.sg.length) return;
    var key = it.th + "|" + it.level, H = D2.heard[key] || (D2.heard[key] = []);
    for (var k = 0; k < it.sg.length; k++) H[it.sg[k]] = t;
}
function flowWaiting() {                         // 這一格可以播的檔不夠，要等：面板那一行寫出來，統計的「等」加一（同一次等只記一次）
    if (flow.told) return;
    flow.told = 1; dicyWaits++; dicyLast = "這一格都剛播過"; dicyView();
}
// 一句結束（end：最後一個檔播到什麼時候）：下一句最早什麼時候開始。至少空 flowRest 秒（除以「多常出現」），而且等到這一格又有檔可以播。
// 最晚 10 分鐘後一定再看一次（保險：設定中途被改、時鐘跳動時，不會卡在很久以後）
function flowAfter(t, end) {
    var a = DICY.flowRest[0], b = Math.max(a, DICY.flowRest[1]);
    flow.rest = rnd(a, b) / Math.max(0.05, DICY.amount);
    var lv = dicyLevel(), rest = end + flow.rest * 1000, ready = flowNextAt(lv, t, Math.round(DICY.flowTakes[0]));
    flow.nextKey = curTheme().code + "|" + lv;
    if (ready > rest + 3000) later(Math.max(0, end - t) + 300, function () { if (flow.left <= 0 && now() >= flow.until) flowWaiting(); }, true);   // 等最後這個檔播完才寫「這一格都剛播過」（播的時候面板要看得到檔名）
    return Math.min(Math.max(rest, ready), Math.max(rest, t + 600000));
}
// 播一個整檔。lv：第幾級；o.it、o.from：播哪個檔、素材的主題（排好的那一句給的）；o.demo：試聽（沒給檔就自己挑一個，不管隔多久；主要那一份固定在「家」喇叭）；
// o.v：指定破碎度（試聽指定級別時）；o.last：一句的最後一個檔。回傳主要那一份的長度（毫秒）；沒有可播的回傳 0
function flowTake(lv, o) {
    o = o || {};
    if (!D2 || LAYER_ON.dicy === 0) return 0;
    var it = o.it, from = o.from;
    if (!it) {
        var cc = dicyCell(lv), pk = cc ? dicyChoose(cc.cell, cc.from, lv, dicyWhole, true) : null;
        if (!pk || pk.wait) return 0;
        it = pk.it; from = cc.from;
    }
    var e = clamp01(o.v === undefined ? state.eff : o.v), amt = clampR(DICY.fx, 0, 2);
    var tame = isTame(it);                                                        // 在收斂名單裡：維持 13:04 的糊再小聲（見 TAME）
    var c = Math.max(RULES.tape(e), DICY.fxMin, tame ? TAME.fxMin : 0) * amt;     // 效果的大小（音分）：破碎度 0 到 1 是 10 到 90（下限 fxMin；名單裡的檔下限 TAME.fxMin），再乘效果量
    var sign = flow.sign; flow.sign = -flow.sign;
    var pitch = c * DICY.fxPitch * rnd(0.3, 1) * sign;                            // 音高錯開：這個檔整個偏移幾音分
    // 走音：疊幾份。效果越大越常疊，但不是每個檔都疊（有時候只有一份，聽得到原本的樣子）：
    //   第二份的機率從 14 音分起、到 41 音分是九成；第三份從 40 音分起、最多七成五。破碎度 0.08 約 8% 疊兩份，0.5 約九成疊、其中約兩成三份，0.95 約九成疊、其中約七成五三份
    var n = 1 + (Math.random() < clampR((c - 14) / 30, 0, 0.9) ? 1 : 0); if (n === 2 && Math.random() < clampR((c - 40) / 50, 0, 0.75)) n = 3;
    if (!DICY.stack) n = 1;
    n = Math.max(1, Math.min(n, Math.round(DICY.fxCopies)));
    var det = c * DICY.fxDetune * rnd(0.7, 1);                                    // 疊的那幾份和主要那一份差幾音分（一份高、一份低）
    var lp0 = DICY.clear ? DICY.flowLpClear : lerp(DICY.flowLpClear, DICY.flowLpFar, e);
    if (tame) lp0 = Math.min(lp0, DICY.clear ? TAME.flowLpClear : lerp(TAME.flowLpClear, TAME.flowLpFar, e));
    var lp = lp0 * camLowpass();
    var rv = lerp(DICY.revClear, DICY.revFar, e), wob = c * DICY.fxWobble;
    var stop = Math.random() < DICY.fxStop * e * Math.min(1, amt) * (o.last ? 2 : 1);   // 檔尾停帶
    // 喇叭：主要那一份從上一個檔結束的那顆開始，滑到隔壁那顆；同一句的方向固定（flow.dir），一個檔接一個檔就繞著四顆轉。
    // 疊的幾份跟著同一條路走，各落後一顆（像拖著尾巴），不再固定在其他喇叭上把移動蓋掉（2026-12-09 光州現場：移動不明顯）
    var dir = flow.dir || 1;
    var ch0 = o.demo ? PARAMS.home : (flow.ch >= 0 ? flow.ch : PARAMS.home);
    var ch1 = o.demo ? PARAMS.home : (ch0 + dir + 4) % 4;
    // 疊幾份時每一份小聲一點：幾份在不同的喇叭上，加起來的能量和單獨一份差不多（兩份時主要那一份是 0.77 倍、三份時 0.65 倍，疊的那幾份再乘 0.7）。
    // 2026-11-22 在 Max 實測：原本除得比較多（0.8 次方），第 3、5 級疊三份時這一層的探針只有 0.07 到 0.13（第 1 級單份是 0.15 到 0.27），效果被其他層蓋住
    var g0 = LEVEL.dicy / Math.pow(1 + 0.7 * (n - 1), 0.5) * (tame ? TAME_GAIN : 1), rate0 = cents(pitch), ser = state.serial, len = it.dur - 0.01;
    var mk = function (k) {                                                       // 第 k 份的參數（0 是主要那一份）
        var r = k === 0 ? rate0 : rate0 * cents(det * (k === 1 ? 1 : -1)), ms = len / r * 1000;
        return { rate: r, lp: k === 0 ? lp : lp * 0.85, gain: k === 0 ? g0 : g0 * 0.7, gains: gains((ch0 - k * dir + 8) % 4), gainsEnd: gains((ch1 - k * dir + 8) % 4),
            wobble: wob + (k ? 4 : 0), rev: Math.min(1, rv + (k ? 0.15 : 0)), fadeIn: 700, fadeOut: stop ? 250 : 1100, stopMs: stop ? Math.min(900, ms * 0.12) : 0, bus: "dicy",
            kind: ch1 !== ch0 ? 5 : 0 };                               // 空間顯示：主要那一份畫成從起點移到終點（種類 5，見 cl_spaceview.js）   // 停帶時淡出縮短，音高往下掉才聽得到
    };
    if (!play(0, it, 0, len, mk(0))) return 0;
    dicyMark(dicyWhole(it)); flowHeard(it, now());
    for (var k = 1; k < n; k++) (function (k) {                                   // 疊的幾份晚一點點進來（幾十毫秒），之後因為速度不同越差越多
        later(k * rnd(20, 60 + c), function () { if (ser === state.serial) play(0, it, 0, len, mk(k)); });
    })(k);
    if (!o.demo) flow.ch = ch1;
    var pc = Math.round(pitch);
    dicyByLevel[lv - 1]++; dicyLast = it.id + (from !== curTheme().code ? "（借）" : "") + (n > 1 ? " ×" + n : "") + (pc ? " " + (pc > 0 ? "+" : "") + pc : "");
    // 前八欄和舊播法一樣（檔、主題、級、長度、份數、起點的喇叭、素材的主題、檔內起點），後面是連續播法才有的：flow、終點的喇叭、女聲佔比、整個偏移幾音分、疊的幾份差幾音分、有沒有停帶、有沒有收斂（1 = 在收斂名單裡）
    bump("重組"); log("dicy", it.id, curTheme().code, lv, Math.round(len * 100) / 100, n, ch0 + 1, from, 0, "flow", ch1 + 1, it.fem, pc, n > 1 ? Math.round(det) : 0, stop ? 1 : 0, tame ? 1 : 0);
    dicyView();
    return len / rate0 * 1000;
}
// 每一拍看一次：到時間就接下一個檔，或排新的一句
function flowTick(t) {
    var N = state.next;
    // 正在等下一句的時候換了主題或級別（循環結束、資料變了）：新的那一格可能馬上有檔可以播，不必等舊的那一格
    if (flow.left <= 0 && flow.nextKey && t < N.flow && flow.nextKey !== curTheme().code + "|" + dicyLevel()) {
        flow.nextKey = ""; flow.since = 0; N.flow = Math.min(N.flow, Math.max(t + 500, flow.until + flow.rest * 1000));
    }
    if (t < N.flow) return;
    if (!flowOn()) { N.flow = t + 1000; flow.left = 0; flow.since = 0; return; }
    // 「回來」進行中、重組的閘門還沒放回來、完整的句子還在響：等它們過了再說
    var hold = Math.max(state.blockedUntil, state.dicyGate || 0, state.fgUntil + 400);
    if (t < hold) { N.flow = hold; return; }
    // 已經有三個檔在響（輪流按時期按鈕、試聽時會這樣；平常接檔最多兩個）：等其中一個播完，不然整檔一個疊一個，聲部會不夠（三個檔各疊三份是 9 個聲部，上限 16）
    flow.ends = flow.ends.filter(function (x) { return x > t + 300; });
    if (flow.ends.length >= 3) { N.flow = Math.min.apply(null, flow.ends); return; }
    var lv = dicyLevel(), key = curTheme().code + "|" + lv, ms = 0;
    // 播到一半換了主題或級別（資料變了、拉了推桿、循環結束換主題）：這一句到此為止，照常空一段，再從新的那一格排。
    // 按時期按鈕不走這裡：period() 自己把這一句結束、排好 0.6 秒後開始
    if (flow.left > 0 && flow.key !== key) { flow.left = 0; N.flow = Math.max(t + 500, flowAfter(t, flow.until)); return; }
    if (flow.left <= 0) {
        var a = Math.max(1, Math.round(DICY.flowTakes[0])), b = Math.max(a, Math.round(DICY.flowTakes[1]));
        flow.want = flow.since ? clampR(flow.want, a, b) : a + rint(b - a + 1);   // 這一句想接幾個檔（等的時候不重抽；中途改了 flowTakes 就夾在新的範圍裡）
        var forced = !!flow.force; flow.force = 0;
        var pl = flowPlan(lv, t, flow.want, forced);
        if (!pl) { N.flow = t + 5000; return; }                          // 沒有素材
        // 可以接著播的檔還不夠：等，每 3 秒再排一次。一個檔一個檔零星地播就不是「連續」了。
        // 湊到想要的個數就開始；等了 25 秒還湊不到，有最少的個數（flowTakes[0]）就開始；等了 60 秒，有一個也播（不然某些格子可能很久都湊不到彼此不重複的檔）
        var got = pl.list.length, waited = flow.since ? t - flow.since : 0;
        if (!(got >= Math.min(flow.want, pl.size) || (waited > 25000 && got >= Math.min(a, pl.size)) || (waited > 60000 && got >= 1))) {
            if (!flow.since) {
                var r0 = flowNextAt(lv, t, a);
                flow.nextKey = key;                                      // 記下是在等哪一格：等的時候換了主題或級別，上面會重算
                if (r0 > t + 3000) { flowWaiting(); N.flow = Math.min(r0, t + 600000); return; }   // 還要很久：等到估計有檔可以播的時候再排（最晚 10 分鐘後再看）
                flow.since = t;
            }
            flowWaiting(); N.flow = t + 3000;
            return;
        }
        flow.since = 0; flow.plan = pl.list; flow.from = pl.from; flow.key = key; flow.left = got; flow.forced = forced ? 1 : 0;
        flow.dir = Math.random() < 0.5 ? 1 : -1;                                   // 這一句往哪個方向繞（2026-12-09）
    }
    var it = null;                                                       // 排好的檔在這段時間變成不能播（例如中間按了試聽）就跳過
    while (flow.plan.length && !it) { var x = flow.plan.shift(); if (flow.forced || flowReadyAt(x, t) <= t) it = x; }
    flow.left = flow.plan.length;
    if (it) { try { ms = flowTake(lv, { it: it, from: flow.from, last: flow.left === 0 }); if (ms > 0) dicyFails = 0; } catch (err) { dicyFail(err); ms = 0; } }
    if (ms <= 0) {                                                       // 沒播成（排好的都不能播了、出錯）：這一句到此為止
        flow.left = 0; N.flow = Math.max(t + 5000, flowAfter(t, Math.max(flow.until, t)));
        return;
    }
    flow.until = t + ms; flow.ends.push(t + ms); flow.told = 0;
    if (flow.left > 0) N.flow = t + Math.max(1500, ms - DICY.flowXfade * 1000);
    else N.flow = flowAfter(t, t + ms);                                  // 一句播完：至少空 flowRest 秒，而且等到這一格又有檔可以播
}
function dicyFail(err) {        // 重組出錯：照舊播規則切的話語片段；連續錯三次（中間沒有成功過）就關掉重組，其他照常；30 分鐘後自己再試一次（見 summary）
    dicyFails++; dicyErrs++; log("error", "dicy", String(err));
    if (dicyFails >= 3 && !dicyOff) { dicyOff = true; dicyOffAt = now(); post("主控：Dicy2 重組連續出錯三次，先關掉重組（其他照常）：" + err + "\n"); dicyView(); }
}
function dicyView() {           // 面板「Dicy2 重組」那一行
    var txt = !D2 ? "沒有素材（音檔/07_Dicy2重組）" : dicyOff ? "出錯已關掉，30 分鐘後再試" : DICY.amount <= 0 || !DICY.on ? "關著（多常出現是 0）" :
        Math.round(DICY.flow) ? "連續 第 " + dicyLevel() + " 級" + (dicyLast ? " · " + dicyLast : "") :                  // 連續播法：檔名後面是疊幾份、整個偏移幾音分
        "第 " + dicyLevel() + " 級 · 10 秒 " + dicyLast10 + " 段" + (dicyLast ? " · " + dicyLast : "");       // 這一行只有 220 px 寬；段數是上一個完整的 10 秒
    messnamed("cl_dicyview", "line", 0, txt);
}
function dicyShow() {
    messnamed("cl_ui_dicy_amount", "set", DICY.amount); messnamed("cl_ui_dicy_stack", "set", DICY.stack); messnamed("cl_ui_dicy_clear", "set", DICY.clear);
    messnamed("cl_ui_dicy_flow", "set", Math.round(DICY.flow)); messnamed("cl_ui_dicy_female", "set", Math.round(DICY.female)); messnamed("cl_ui_dicy_fx", "set", DICY.fx);
    dicyView();
}
// 面板或 OSC：dicy <名稱> <值>（例如 dicy amount 0.5）；各級一組的用 dicy <名稱> <第幾級> <值>（例如 dicy share 3 0.6、dicy edges 1 0.15）。臨時的，還原或重開回到 DICY
function dicy(k, a, b) {
    k = String(k);
    if (!DICY_RANGE.hasOwnProperty(k)) { post("主控：dicy <" + Object.keys(DICY_RANGE).join("|") + "> <值>\n"); return; }
    var r = DICY_RANGE[k], cl = function (x) { return Math.max(r[0], Math.min(r[1], x)); }, wasOn = flowOn();
    if (Array.isArray(DICY[k])) {
        var i = parseInt(a) - 1, v = parseFloat(b);
        if (!(i >= 0 && i < DICY[k].length) || !isFinite(v)) { post("主控：dicy " + k + " <第幾個，從 1 起> <值>\n"); return; }
        DICY[k][i] = cl(v); log("dicy-set", k, i + 1, DICY[k][i]);
        if (k === "edges") dicyLvNow = 0;                                        // 分界改了：現在第幾級重新照新的分界算
        if (k === "edges") for (var e = 1; e < DICY.edges.length; e++) if (DICY.edges[e] < DICY.edges[e - 1]) { post("主控：Dicy2 的分界不是由小到大（" + DICY.edges.join("、") + "），高的級不會出現\n"); break; }
    } else {
        var x = parseFloat(a); if (!isFinite(x)) return;
        DICY[k] = cl(x); log("dicy-set", k, DICY[k]);
        if (k === "levelEff") dicyLvNow = 0;                                     // 換了看哪個數字：級別重新算
    }
    dicyShow();
    if (k === "flow" || !flowOn()) flow.left = 0;                                // 切換播法、關掉重組：這一句到此為止
    if (flowOn()) {                                                              // 連續播法：正在響就等下一個檔套用新設定；空著的時候提早開始下一句（這一格都剛播過就不提早）
        dicyForce = false;
        if (!wasOn && M && state.running) state.next.flow = Math.max(state.next.flow, now() + 300, state.dicyUntil + 100);   // 剛切到連續播法：等舊播法那一截播完
        else if (M && state.running && flow.left <= 0)                         // 例如把 again 從 120 改回 3：原本排在兩小時後的下一句要跟著提前。一句的最後一個檔還在響也重算（等它播完、加上原本的空檔）
            state.next.flow = Math.min(state.next.flow, Math.max(now() + 300, state.dicyUntil + 100, now() < flow.until ? flow.until + flow.rest * 1000 : 0, flowNextAt(dicyLevel(), now(), Math.round(DICY.flowTakes[0]))));
        return;
    }
    dicyForce = !!(M && state.running && dicyShare(dicyLevel()) > 0);          // 改了設定，照新設定播一段，馬上聽得到（關掉的話就不播）
    if (dicyForce) {                                                             // 這一格每一截都剛播過（或沒有素材）：不硬插，免得連續送設定時每 0.3 秒多出一個話語片段
        var pk0 = dicyPick(dicyLevel(), lerp(DICY.lenClear, DICY.lenFar, clamp01(dicyV())), false);
        if (!pk0 || pk0.wait) dicyForce = false;
    }
    // 上一段重組還在響就等它播完：連續拖數字框、連續送設定不會疊出一串（v1.8 複查：拖 6 秒曾疊到 20 段）
    if (dicyForce) state.next.speech = Math.min(state.next.speech, Math.max(now() + 300, state.dicyUntil + 100, state.fgUntil + 300));
}
function dicydemo(lv) {         // 面板「試聽重組」：dicydemo（照現在的級）或 dicydemo <1 到 5>
    if (!M) return;
    if (!D2) { post("主控：沒有 Dicy2 重組的素材（音檔/07_Dicy2重組）\n"); outlet(4, "event", "set", "沒有 Dicy2 重組的素材  " + clock()); return; }
    var t = now(); if (t < state.demoUntil) return;                       // 上一次還沒播完
    var given = parseInt(lv); lv = given >= 1 && given <= 5 ? given : dicyLevel();
    var ms = 0, vfix = given >= 1 && given <= 5 ? DICY_REP[lv - 1] : undefined;                // 指定級別：長度、低通、殘響、效果也照那一級
    try { ms = Math.round(DICY.flow) ? Math.max(0, flowTake(lv, { demo: true, v: vfix })) : dicyEvent(lv, true, vfix); } catch (err) { dicyFail(err); }
    if (Math.round(DICY.flow) && ms > 0) {             // 連續播法：試聽的這個檔播完才接下一句；它在響的時候也算「重組在響」（浮出的句子等它、水下的話語片段變少）
        flow.left = 0; flow.until = Math.max(flow.until, t + ms); flow.ends.push(t + ms); state.next.flow = Math.max(state.next.flow || 0, t + ms + 500);
    }
    state.demoUntil = t + Math.max(1000, ms);
    outlet(4, "event", "set", "試聽 Dicy2 重組 第 " + lv + " 級  " + clock()); log("dicydemo", lv, Math.round(ms));
}
function fx(k, v) {      // 面板或 OSC：fx <名稱> <值>
    if (!FX_RANGE.hasOwnProperty(k)) { post("主控：沒有這個效果參數 " + k + "\n"); return; }
    v = parseFloat(v); if (!isFinite(v)) return;
    v = Math.max(FX_RANGE[k][0], Math.min(FX_RANGE[k][1], v));      // 超出範圍就夾住（OSC 送來的值不經過面板的數字框）
    FX[k] = v; messnamed("cl_ui_fx_" + k, "set", v); log("fx-set", k, v);
}
function fxShow() { for (var k in FX) messnamed("cl_ui_fx_" + k, "set", FX[k]); }   // 把 FX 的值顯示在面板上（set 不會再送出）

// ================================================================ 主題
function curTheme() { return M.themes[state.themeIdx]; }
var booted = false;
function startIdx() {                                    // START_THEME 寫了主題代碼就從那個開始；"random" 或找不到那個代碼就隨機
    var want = String(START_THEME).trim();
    for (var i = 0; i < M.themes.length; i++) if (M.themes[i].code === want) return i;
    if (want !== "random") post("主控：START_THEME 寫的「" + want + "」不是現有的主題代碼（要加引號，例如 \"08A\"），改成隨機開始。現有的代碼：" + M.themes.map(function (t) { return t.code; }).join("、") + "\n");
    return rint(M.themes.length);
}
function themePool() {
    // 句子少於 PARAMS.minPool 的主題，借下一個主題的句子來補（只借差額的一半，主題本身仍佔多數），
    // 也讓主題之間逐步交錯。
    var c = curTheme().code, pool = [], nxt = M.themes[(state.themeIdx + 1) % M.themes.length].code, extra = [];
    for (var i = 0; i < M.speech.length; i++) {
        if (M.speech[i].theme === c) pool.push(M.speech[i]);
        else if (M.speech[i].theme === nxt) extra.push(M.speech[i]);
    }
    var need = Math.ceil((PARAMS.minPool - pool.length) / 2);
    for (var k = 0; k < need && extra.length; k++) pool.push(extra.splice(rint(extra.length), 1)[0]);
    return pool.length ? pool : M.speech;
}
function nextPool() {
    var c = M.themes[(state.themeIdx + 1) % M.themes.length].code, pool = [];
    for (var i = 0; i < M.speech.length; i++) if (M.speech[i].theme === c) pool.push(M.speech[i]);
    return pool.length ? pool : themePool();
}
function pickSpeech(maxDur) {
    var pool = Math.random() < PARAMS.blend * Math.max(0, cyclePhase() - 0.5) * 2 ? nextPool() : themePool(), cand = [];
    for (var i = 0; i < pool.length; i++) {
        var s = pool[i];
        if (state.recent.indexOf(s.id) >= 0) continue;
        if (maxDur && s.dur > maxDur) continue;
        cand.push(s);
    }
    if (!cand.length) cand = pool;
    var s = choice(cand);
    state.recent.push(s.id);
    while (state.recent.length > PARAMS.recentAvoid) state.recent.shift();
    return s;
}
function setTheme(i, why) {
    state.themeIdx = ((i % M.themes.length) + M.themes.length) % M.themes.length;
    state.themeStart = now(); state.recent = [];
    var t = curTheme();
    log("theme", t.code, t.name, t.count, why || "");
    outlet(4, "theme", "set", t.code + " " + t.name + "（" + t.count + " 句）");
    messnamed("cl_thememenu", "set", Math.max(0, MENU.indexOf(state.themeIdx)));   // 面板的主題選單跟著走（set 不會再觸發）
    messnamed("cl_viz", "theme", t.code + " " + t.name);
}

// ================================================================ 20 分鐘的循環
// 每個循環開始時，看當下的資料（和理想比、和修正比、這段時間跳動幾次）決定這一輪的樣子：
//   depth 最破碎到多深、peak 最破碎落在循環的哪裡、rough 起伏抖得多厲害、floor 頭尾有多清楚。
// 循環裡的破碎度 = 起伏曲線 + 資料在這一輪中又變了多少（liveWeight）。
// 所以同樣是 20 分鐘，每一輪會因為資料不同、亂數不同而走成不同的形狀。
function clampR(v, a, b) { return Math.max(a, Math.min(b, v)); }
function newCycle(why) {
    var a = state.target, b = state.fragB;
    var c = {
        start: now(), len: PARAMS.themeMinutes * 60000, a0: state.frag,
        a: a, dj: rnd(-0.08, 0.08), jumps: state.jumpsSince,       // 留著：切換 style 時照新的數字重算 depth、rough（cycleShape）
        peak: clampR(0.45 + 0.25 * b + rnd(-0.08, 0.08), 0.35, 0.8),
        floor: clampR(0.05 + 0.1 * a, 0.05, 0.25),
        pk: [0, 1, 2, 3, 4, 5, 6, 7].map(function () { return rnd(-0.1, 0.04); }),   // 一輪多次起伏時，每一次最深處各差一點（v1.14）；其中一次（前三次裡隨機一次）再深 PARAMS.peakExtra，走到第 5 級（影片時期 3 的 0.95）
        ph1: rnd(0, 6.28), ph2: rnd(0, 6.28), closed: false
    };
    c.pk[Math.floor(rnd(0, Math.min(3, arcPeaks())))] = PARAMS.peakExtra;
    cycleShape(c);
    state.cycle = c; state.jumpsSince = 0;
    log("cycle", why || "", "depth", c.depth.toFixed(2), "peak", c.peak.toFixed(2), "rough", c.rough.toFixed(2), "floor", c.floor.toFixed(2), "data", a.toFixed(2), b.toFixed(2));
}
function cycleShape(c) {
    c.depth = clampR(PARAMS.depthBase + PARAMS.depthGain * c.a + c.dj, 0.2, 1);
    c.rough = clampR(PARAMS.roughMin + 0.03 * c.jumps, Math.min(PARAMS.roughMin, 0.2), 0.2);
}
function arcPeaks() { return Math.max(1, Math.min(8, Math.round(PARAMS.arcPeaks) || 1)); }
function smooth(x) { x = clampR(x, 0, 1); return x * x * (3 - 2 * x); }
function arc(u) {   // 0 到 0.93：清楚 → 最破碎 → 清楚；0.93 之後是收束，交給「回來」
    // v1.14：0.93 之前分成 PARAMS.arcPeaks 段，每一段各走一次「清楚 → 最破碎 → 清楚」（arcPeaks = 1 就是 v1.13 的一輪一個高峰）
    var c = state.cycle, end = 0.93, v, k = arcPeaks(), ul = u, dp = c.depth;
    if (k > 1 && u < end) {
        var seg = Math.min(k - 1, Math.floor(u / end * k));
        ul = (u - seg * end / k) * k;                                  // 這一段裡的位置，換算回 0 到 0.93
        dp = clampR(c.depth + (c.pk ? c.pk[seg] || 0 : 0), 0.2, 1);
    }
    if (ul < c.peak) v = lerp(c.floor, dp, smooth(ul / c.peak));
    else v = lerp(dp, c.floor, smooth((ul - c.peak) / (end - c.peak)));
    v += c.rough * (0.6 * Math.sin(2 * Math.PI * u * 3 + c.ph1) + 0.4 * Math.sin(2 * Math.PI * u * 7 + c.ph2));
    return clampR(v, 0, 1);
}
function cyclePhase() { var c = state.cycle; return c ? clampR((now() - c.start) / c.len, 0, 1) : 0; }

// ================================================================ 各層
function speechFragment(f) {
    var s = pickSpeech(), tame = isTame(s), tg = tame ? TAME_GAIN : 1;     // 收斂名單裡的句子小聲 TAME.gainDb dB（話語片段的低通本來就沒有在 13:04 改，維持原樣）
    var d = Math.min(RULES.segLen(f) * rnd(0.7, 1.3), s.dur - 0.1);
    if (d < 0.15) return;
    var on = s.onsets && s.onsets.length ? choice(s.onsets) : 0;
    var s0 = Math.max(0, Math.min(on, s.dur - d - 0.05));
    var c = RULES.tape(f), n = unisonOf(c);
    var drift = cents(c * 0.6 * (Math.random() < 0.5 ? -1 : 1) * 0.5);
    var c0 = pickCh(f), ch = gains(c0);
    var chEnd = Math.random() < 0.6 ? gains((c0 + (Math.random() < 0.5 ? 1 : 3)) % 4) : ch;   // 六成的片段在這段時間內滑到隔壁那顆（2026-12-09）
    // 停帶：破碎度越高越常發生（第四版 demo 是 0.25 × 破碎度），最後一段音高往下掉到停
    var stopMs = Math.random() < PARAMS.tapeStopChance * f ? Math.min(d / drift * 600, 700) : 0;
    var rv = Math.random() < fxChance(FX.revProb, f), mid = 0;     // 整段倒著播
    var lp = RULES.lowpass(f) * camLowpass();
    // 破碎度高：切成幾顆交疊的片段，沿著句子往後走、一顆換一顆喇叭。不重複同一段，淡入淡出長，多送殘響
    var ck = clampR((f - PARAMS.cloudFrom) / Math.max(0.01, 1 - PARAMS.cloudFrom), 0, 1);
    var grains = (rv || ck <= 0) ? 1 : 1 + Math.round(ck * PARAMS.cloudGrains * rnd(0.6, 1));
    if (grains > 1) {
        var g = rnd(PARAMS.cloudLen[0], PARAMS.cloudLen[1]), hop = g * (1 - PARAMS.cloudOverlap);
        var rate = drift * lerp(1, PARAMS.cloudSlow, ck), ch0 = pickCh(f), dir = Math.random() < 0.5 ? 1 : 3, link = { id: 0 };
        var n2 = Math.min(n, 3), gg = LEVEL.speech / Math.pow(n2, 0.8) * 0.8 * tg, rvb = lerp(0.6, PARAMS.cloudRev, ck);
        var span = ((grains - 1) * hop + g) * rate;                // 這一串在素材上佔多長；太靠近句尾就往前挪，免得後面幾顆都擠在最後一段
        s0 = Math.max(0, Math.min(s0, s.dur - span - 0.02));
        for (var q = 0; q < grains; q++) {
            (function (q) {
                var fire = function () {
                    var st = s0 + q * hop * rate;
                    if (st + g * rate > s.dur - 0.02) st = Math.max(0, s.dur - g * rate - 0.02);      // 走到句尾就停在最後一段
                    var gv = gains((ch0 + dir * q) % 4), first = 0;
                    for (var k2 = 0; k2 < n2; k2++) {
                        var det2 = n2 === 1 ? 0 : c * 0.4 * (k2 / (n2 - 1) * 2 - 1);
                        var id2 = play(0, s, st, g * rate, { rate: rate, center: det2, lp: lp, gain: gg, gains: gv, wobble: c * 0.4, rev: rvb,
                            fadeIn: g * PARAMS.cloudFade * 1000, fadeOut: g * PARAMS.cloudFade * 1000, fadeCap: 0.5, bus: "speech", parent: k2 === 0 ? link.id : 0 });
                        if (k2 === 0) first = id2;
                    }
                    link.id = first;
                };
                if (q === 0) fire(); else later(q * hop * 1000, fire);
            })(q);
        }
        if (!rv && Math.random() < fxChance(FX.stretchProb, f)) stretched(s, s0, Math.max(d, g), { rate: drift, lp: lp, gain: LEVEL.speech * tg, gains: gains(ch0), wobble: c * 0.4, rev: rvb, bus: "speech" }, 0);
        bump("話語"); bump("交疊"); log("speech", s.id, s.theme, s.voice, Math.round((g + (grains - 1) * hop) * 100) / 100, n2, grains, ch0 + 1, dir === 1 ? 1 : -1, Math.round(g * 1000) / 1000, Math.round(hop * 1000) / 1000, tame ? 1 : 0);
        return;
    }
    for (var k = 0; k < n; k++) {
        // 疊聲：每份固定偏移不同，加上各自的漂移，聲音就錯開（齊唱式）
        var det = n === 1 ? 0 : c * 0.4 * (k / (n - 1) * 2 - 1);
        var id = play(0, s, s0, d, { rate: drift, center: det, lp: lp, gain: LEVEL.speech / Math.pow(n, 0.8) * tg,   // 疊聲幾乎同相，除以 n 的 0.8 次方避免破音
            gains: ch, gainsEnd: chEnd, wobble: c * 0.4, rev: 0.6, fadeIn: lerp(15, 60, f), fadeOut: lerp(60, 160, f), stopMs: stopMs, reverse: rv, bus: "speech" });
        if (k === Math.floor(n / 2)) mid = id;
    }
    // 效果只跟著中間那一份（疊聲有好幾份時不要每一份都加）
    var base = { rate: drift, lp: lp, gain: LEVEL.speech * tg, gains: ch, wobble: c * 0.4, rev: 0.6, reverse: rv, bus: "speech" };
    if (rv) { bump("反向"); log("fx", "reverse", "speech"); }
    if (d >= PARAMS.echoMinLen && Math.random() < fxChance(FX.echoProb, f)) echoes(0, s, s0, d, base, mid);
    if (!rv && d >= 0.2 && Math.random() < fxChance(FX.stretchProb, f)) stretched(s, s0, d, base, mid);   // 倒著播的片段不拉長；0.2 秒以下太短
    bump("話語"); log("speech", s.id, s.theme, s.voice, Math.round(d * 100) / 100, n, tame ? 1 : 0);
}

function surfaceSentence(f, out, whole) {
    var s = pickSpeech(9);
    var d = (whole || f < 0.5) ? s.dur : Math.min(s.dur, 1.8);
    // 2026-12-09 光州現場：從「家」滑到隔壁那顆（所有句子都這樣，移動不變）。
    // 清晰度：只有收斂名單（cl_tame.json）裡特別清楚、特別大聲的句子要悶一點（回來的那一句 4500 Hz，其他 2200 到 3200 Hz）、殘響多一點、磁帶晃動大一點、
    // 小聲 TAME.gainDb dB，再疊一份差 12 到 18 音分、更小聲的同一句，走同一條路（走音，整句不會乾乾淨淨）；名單外的句子回到 13:04 以前：9000 Hz、殘響 0.12、晃動 8、不疊副本
    var tame = isTame(s), h = PARAMS.home, to = (h + (Math.random() < 0.5 ? 1 : 3)) % 4, ob = out === undefined ? 0 : out;
    var o = tame ? { lp: whole ? TAME.surfLpWhole : rnd(TAME.surfLp[0], TAME.surfLp[1]), gain: LEVEL.surface * TAME_GAIN, gains: gains(h), gainsEnd: gains(to), wobble: TAME.surfWobble, rev: whole ? TAME.surfRev[0] : TAME.surfRev[1],
            fadeIn: 350, fadeOut: 500, bus: out === 1 ? "events" : "surface", kind: 5 }
        : { lp: 9000, gain: LEVEL.surface, gains: gains(h), gainsEnd: gains(to), wobble: 8, rev: 0.12, fadeIn: 350, fadeOut: 500, bus: out === 1 ? "events" : "surface", kind: 5 };
    var id = play(ob, s, 0, d, o);
    if (tame) {
        var o2 = JSON.parse(JSON.stringify(o));
        o2.center = rnd(12, 18) * (Math.random() < 0.5 ? -1 : 1); o2.gain = o.gain * TAME.copyGain; o2.lp = o.lp * TAME.copyLp; o2.parent = id;
        later(rnd(20, 40), function () { play(ob, s, 0, d, o2); });
    }
    state.fgUntil = Math.max(state.fgUntil, now() + d * 1000);          // 這一句在響的時候不起新的 Dicy2 重組
    if (!whole && Math.random() < fxChance(FX.echoProb, f)) echoes(out === undefined ? 0 : out, s, 0, d, o, id);   // 「回來」那一句完整的話不加效果
    bump("浮出"); log("surface", s.id, s.theme, s.voice, s.ko, s.zh, tame ? 1 : 0);
    return s.dur;
}

// 氣泡密度：規則 × 影像的畫面變動（最多兩倍），上限每秒 16 顆（太密會疊到破音）
function bubbleRate(f) { return Math.min(16, RULES.bubbles(f) * lerp(1, 2, cam.motion)); }
function bubble(f) {
    var ch = gains(rint(4));
    // 越密每一顆越小聲（16 顆／秒時約 0.4 倍），避免十幾顆放慢的水滴疊在一起把總音量推到破音
    var dens = Math.pow(2.5 / bubbleRate(f), 0.5);
    if (Math.random() < 0.05 + 0.1 * cam.round) {   // 偶爾一段連續冒泡；畫面上圓形越多越常出現
        var x = choice(M.bubbly), d = rnd(0.6, 1.8);
        play(0, x, rnd(0, Math.max(0, x.dur - d - 0.1)), d, { rate: rnd(0.45, 0.7), lp: 700, gain: 0.9 * LEVEL.bubbles * dens, gains: ch, fadeIn: 80, fadeOut: 80, rev: 0.3, bus: "bubbles" });
    } else {
        var y = choice(M.drops), d2 = Math.min(y.dur, rnd(0.15, 0.6));
        play(0, y, rnd(0, Math.max(0, y.dur - d2)), d2, { rate: rnd(0.3, 0.6), lp: 700, gain: rnd(0.4, 1.0) * LEVEL.bubbles * dens, gains: ch, fadeIn: 12, fadeOut: 20, rev: 0.3, bus: "bubbles" });
    }
    bump("氣泡");
}

function bodySound() {
    var u = Math.random(), ch = gains(rint(4)), x;
    if (u < 0.3) {                                   // 腸胃咕嚕，每次放慢的程度不同
        x = choice(M.gurgle);
        var og = { rate: rnd(0.45, 0.9), lp: 900, gain: LEVEL.body, gains: ch, fadeIn: 30, fadeOut: 30, rev: 0.45, bus: "body" }, ig = play(0, x, 0, x.dur, og);
        if (Math.random() < fxChance(FX.echoProb)) echoes(0, x, 0, x.dur, og, ig, true);
        if (Math.random() < fxChance(FX.stretchProb)) stretched(x, 0, x.dur, og, ig);
    } else if (u < 0.5) {                            // 吞嚥，一到兩口
        x = choice(M.gulp); var k = 1 + rint(2), t = 0;
        for (var j = 0; j < k; j++) {
            (function (dt) { later(dt, function () { play(0, x, 0, x.dur, { rate: rnd(0.6, 1.0), lp: 1000, gain: LEVEL.body, gains: ch, fadeIn: 25, fadeOut: 40, rev: 0.45, bus: "body" }); }); })(t);
            t += rnd(500, 900);
        }
    } else if (u < 0.65) {                           // 消化：很慢的低沉水滴，一串
        var n = 3 + rint(5), tt = 0;
        for (var i = 0; i < n; i++) {
            (function (dt) { later(dt, function () {
                var y = choice(M.drops); play(0, y, 0, Math.min(y.dur, 0.3), { rate: rnd(0.2, 0.3), lp: 260, gain: 1.4 * LEVEL.body, gains: ch, fadeIn: 10, fadeOut: 30, rev: 0.35, bus: "body" });
            }); })(tt);
            tt += rnd(120, 300);
        }
    } else {                                         // 咀嚼、吸吮、舔
        x = choice(M.chew); var d = Math.min(x.dur, rnd(0.9, 2.2));
        var oc = { rate: rnd(0.8, 0.95), lp: 1200, gain: 1.1 * LEVEL.body, gains: ch, fadeIn: 80, fadeOut: 120, rev: 0.45, bus: "body" }, sc = rnd(0, Math.max(0, x.dur - d)), ic = play(0, x, sc, d, oc);
        if (Math.random() < fxChance(FX.echoProb)) echoes(0, x, sc, d, oc, ic, true);
        if (Math.random() < fxChance(FX.stretchProb)) stretched(x, sc, d, oc, ic);
    }
    bump("身體聲");
}


// 間隔從約 10 秒拉長到 35 到 55 秒（見心跳），音量降；空出來的位置給 waterSwell 的水流與深海。
var BREATH_MAX = 4.5;   // 吸氣、吐氣一次最多播幾秒（素材秒數；放慢時實際長一點）
function breath() {
    var u = Math.random();
    if (u < 0.35) {                                  // 長一點的呼吸（運動後緩和、深呼吸），取一段，隨機一顆
        var y = choice(M.longbreath), d2 = Math.min(y.dur, rnd(3, 5));
        play(0, y, rnd(0, Math.max(0, y.dur - d2)), d2, { lp: 1200, gain: 0.7 * LEVEL.breath, gains: gains(rint(4)), fadeIn: 600, fadeOut: 800, wobble: 12, rev: 0.45, bus: "breath" });
        log("breath", "long", y.name);
    } else {                                         // 吸氣在前方，四秒後吐氣在後方（每次換一個檔、速度稍有不同）

        var a = choice(M.inhale), b = choice(M.exhale), r = rnd(0.85, 1.05), da = Math.min(a.dur, BREATH_MAX), db = Math.min(b.dur, BREATH_MAX);
        play(0, a, 0, da, { rate: r, lp: 1400, gain: LEVEL.breath, gains: [1, 1, 0, 0], wobble: 8, rev: 0.4, fadeIn: 200, fadeOut: da < a.dur ? 700 : 300, bus: "breath" });
        later(4000, function () { play(0, b, 0, db, { rate: r, lp: 1400, gain: LEVEL.breath, gains: [0, 0, 1, 1], wobble: 8, rev: 0.4, fadeIn: 200, fadeOut: db < b.dur ? 700 : 300, bus: "breath" }); });
        log("breath", "inhale", a.name);
    }
    bump("呼吸");
}

// 水流與深海（2026-12-09 光州）：音檔/08_水流與深海/ 的一段（深海環境、鹵水流動、細泡、低音 pad），14 到 26 秒，
// 慢慢淡入淡出，從一顆喇叭滑到相鄰的一顆。走呼吸那一層的通道（同一個磁帶機與分軌），面板關掉「呼吸」也會一起停。
function waterSwell() {
    if (!M.water || !M.water.length) return;
    var x = choice(M.water), d = Math.min(x.dur, rnd(14, 26)), a = rint(4), b = (a + (Math.random() < 0.5 ? 1 : 3)) % 4;
    play(0, x, rnd(0, Math.max(0, x.dur - d)), d, { lp: rnd(1400, 2600), gain: LEVEL.water, gains: gains(a), gainsEnd: gains(b), fadeIn: rnd(4000, 6000), fadeOut: rnd(5000, 7000), fadeCap: 0.45, wobble: 6, rev: 0.5, bus: "breath" });
    log("water", x.name, Math.round(d));
}

// ================================================================ 事件：跳動、回來
// 鐘與碗用聲徜實驗已經過 tape 處理的小水晶碗、小鐘琴，播的時候再經過磁帶機：
// 放慢一點（音高低一點）、只留中低頻、漂移、疊成幾份彼此錯開、送一點水下殘響，有時尾端停帶。
// 讓它和其他層同一種質地，不會太乾淨、太突出。

// 敲下去的那一段（head 秒，素材秒數）照原音量，之後交叉接到同一個檔的後段，小 tailDb dB、再暗一點（tailLp），尾端的下滑照樣播
var BELL = { rate: [0.55, 0.85], lp: 3200, wobble: 28, spread: 14, copies: 3, rev: 0.45, stopChance: 0.4, head: 1.6, headLong: 2.4, tailDb: -7, tailLp: 2000 };
function tapeEvent(out, item, d, o) {
    var n = o.copies || 1, spread = o.spread || 0, mid = 0;
    for (var k = 0; k < n; k++) {
        var c = n === 1 ? 0 : spread * (k / (n - 1) * 2 - 1);
        var id = play(out, item, o.start || 0, d, { rate: o.rate, center: c, lp: o.lp, wobble: o.wobble, rev: o.rev,
            gain: o.gain / Math.pow(n, 0.8), gains: o.gains, fadeIn: o.fadeIn || 30, fadeOut: o.fadeOut || 900, stopMs: o.stopMs || 0, bus: "events" });
        if (k === Math.floor(n / 2)) mid = id;
    }
    return mid;
}
function bell(out, gainsV, level, long, dry) {      // dry：不加回聲（「回來」的兩聲鐘）
    var x = choice(M.crystal), d = long ? x.dur : Math.min(x.dur, rnd(2.5, x.dur));
    var r = rnd(BELL.rate[0], BELL.rate[1]), stop = Math.random() < BELL.stopChance ? 800 : 0, h = long ? BELL.headLong : BELL.head, id;
    var o = function (start, lp, gain, fadeIn, fadeOut, stopMs) { return { start: start, rate: r, lp: lp, wobble: BELL.wobble, spread: BELL.spread,
        copies: BELL.copies, rev: BELL.rev, gain: gain, gains: gainsV, fadeIn: fadeIn, fadeOut: fadeOut, stopMs: stopMs }; };
    if (d > h + 1) {
        id = tapeEvent(out, x, h + 0.8, o(0, BELL.lp, level, 30, 1200, 0));                 // 敲下去那一段，多播 0.8 秒當交叉淡出
        later(h / r * 1000, function () {                                                    // 播到 h 秒時接上後段：小一點、暗一點，尾端照樣停帶
            tapeEvent(out, x, d - h, o(h, BELL.tailLp, level * Math.pow(10, BELL.tailDb / 20), 900, long ? 1500 : 900, stop));
        }, long);
    } else id = tapeEvent(out, x, d, o(0, BELL.lp, level, 30, long ? 1500 : 900, stop));
    // 跳動的鐘有時帶回聲（重複開頭那一下，繞到其他喇叭）；「回來」的兩聲鐘不加，「回來」進行中的跳動也不加
    if (!long && !dry && now() >= state.blockedUntil && Math.random() < fxChance(FX.echoProb)) echoes(out, x, 0, d, { rate: r, lp: BELL.lp, gain: level, gains: gainsV, wobble: BELL.wobble, rev: BELL.rev, bus: "events" }, id, true);
    return x.name;
}
function jump(what) {
    if (!M) return;                                   // 素材還沒讀好（patch 剛開、init 之前）就先不理
    var t = now();
    if (t - state.lastJump < PARAMS.jumpMinGapSec * 1000) { log("jump-skip", what || ""); return; }
    state.lastJump = t; state.jumpsSince++;
    var name = bell(1, gains(rint(4)), LEVEL.crystal, false);
    bump("跳動"); log("jump", what || "", name);
    outlet(4, "event", "set", "跳動 " + (what || "") + "  " + clock());
}

function goBack(why) {
    if (!M) return;
    var t = now();
    if (t < state.blockedUntil) { log("back-skip", why || ""); return; }
    state.blockedUntil = t + 6500;
    state.queue = state.queue.filter(function (q) { return q.keep; });   // 取消還沒發生的連續聲（吞嚥第二口、吐氣）
    mix("gate", 0, 1500);                       // 1.5 秒內收掉
    mix("gate_dicy", 0, 1500);                  // Dicy2 重組那一層有自己的閘門：已經送出的長段要等它播完才放回來，不然閘門重開時會聽到上一段的尾巴
    state.dicyGate = t + Math.max(6500, state.dicyUntil - t + 200); flow.left = 0;                // 連續播法等閘門放回來才接新的檔（v1.10）
    later(state.dicyGate - t, function () { mix("gate_dicy", 1, 3000); }, true);
    later(3000, function () {                         // 留白 1.5 秒後，四顆一起一聲鐘（經過磁帶機），「家」再一聲
        bell(1, [1, 1, 1, 1], LEVEL.bowl, true);
        later(700, function () { bell(1, gains(PARAMS.home), LEVEL.crystal * 0.7, false, true); });
    });
    later(6500, function () {                         // 「家」喇叭播一句完整、清楚的話，再慢慢回來
        mix("gate", 1, 3000);
        surfaceSentence(state.frag, 1, true);
    }, true);
    bump("回來"); log("back", why || "");
    outlet(4, "event", "set", "回來 " + (why || "") + "  " + clock());
}

function clock() { var d = new Date(); return ("0" + d.getHours()).slice(-2) + ":" + ("0" + d.getMinutes()).slice(-2) + ":" + ("0" + d.getSeconds()).slice(-2); }

// ================================================================ 影像（Jetson）
// Jetson 每秒送一包 JSON（/cultureloop/jetson/sample，UDP 9134）。這裡只取三個值，平滑後當成調變：
//   畫面變動 motion → 氣泡變密（最多兩倍）
//   圓形候選 round_candidates → 連續冒泡的機率
//   光衰減 attenuation（濁度）→ 話語更悶（低通最多降到 0.7 倍）
// 5 秒沒收到就慢慢回到中性（相機晚上關掉、Jetson 斷線時不影響聲音）。
var cam = { motion: 0, round: 0, att: 0, last: 0, seq: -1, session: "", raw: {} };
function camera(json) {
    var s;
    try { s = JSON.parse(json); } catch (e) { return; }
    if (!s || !s.vision) return;
    if (s.session !== cam.session) { cam.session = s.session; cam.seq = -1; log("camera", "session", s.session); }
    if (s.seq <= cam.seq) return;
    cam.seq = s.seq;
    var t = now(), dt = cam.last ? Math.min(5, (t - cam.last) / 1000) : 1, k = 1 - Math.exp(-dt / 2);
    cam.last = t;
    var v = s.vision;
    if (typeof v.motion === "number") cam.motion += (clamp01(v.motion / 0.1) - cam.motion) * k;
    if (typeof v.round_candidates === "number") cam.round += (clamp01(v.round_candidates / PARAMS.camRoundFull) - cam.round) * k;
    if (typeof s.attenuation === "number") cam.att += (clamp01(s.attenuation / PARAMS.camAttFull) - cam.att) * k;
    cam.raw = { motion: v.motion, round: v.round_candidates, att: s.attenuation, bright: v.brightness };
}
function camTick() {   // 太久沒收到：每秒往中性靠
    if (cam.last && now() - cam.last > 5000) { cam.motion *= 0.8; cam.round *= 0.8; cam.att *= 0.8; }
}
function camLowpass() { return lerp(1, 0.7, cam.att); }

var peaks = [0, 0, 0, 0], probes = {};
function probe(name, v) { probes[name] = Math.max(probes[name] || 0, v); }
function peak(ch, v) { if (ch >= 1 && ch <= 4) peaks[ch - 1] = Math.max(peaks[ch - 1], v); }

// ================================================================ 基底
var BEDS = [["base", "bedBase", 17, 0], ["ferment", "bedFerment", 23, 1.3], ["womb", "bedWomb", 29, 2.1], ["breath", "bedBreath", 37, 0.7]];
function bedOf(k) { var x = M.beds && M.beds[k]; return (x && x.path) ? x : null; }   // 清單裡缺這個基底就回 null
function bedTick(f, t) {
    for (var i = 0; i < BEDS.length; i++) {
        var B = BEDS[i], x = bedOf(B[0]);
        if (!x) continue;
        var lfo = 0.7 + 0.3 * Math.sin(2 * Math.PI * t / 1000 / B[2] + B[3]);     // 每個基底各自慢慢起伏
        var thick = B[0] === "ferment" ? lerp(0.6, 1.6, f) : 1;                    // 發酵底聲隨破碎度變厚
        mix("bed_" + B[0] + "_gain", LEVEL[B[1]] * x.gain * thick * lfo, 2000);
    }
}
function bedStart() {
    for (var i = 0; i < BEDS.length; i++) {
        var x = bedOf(BEDS[i][0]);
        if (x) mix("bed_" + BEDS[i][0] + "_load", resolve(x.path));
        else post("主控：缺少基底 " + BEDS[i][0] + "（音檔/06_基底/ 的檔名要固定，再跑 demo.py）\n");
    }
    later(2500, function () {   // 等讀檔完成，四個聲道從不同位置開始，彼此不相同
        for (var i = 0; i < BEDS.length; i++) {
            var x = bedOf(BEDS[i][0]);
            if (x) mix("bed_" + BEDS[i][0] + "_play", 0, x.dur * 250, x.dur * 500, x.dur * 750);
        }
    }, true);
}

// ================================================================ 資料來源與模擬播放（v1.6）
// 設定與規則見最上面的 SIM。即時資料由 ① 輸入送進來（live <OSC 位址> <值…>）；
// 模擬資料由這裡的播放器在心跳裡一分鐘一分鐘送：有變的破碎度、那一分鐘的跳動與回來，和 sim.py 用 UDP 送的一樣。
var data = {
    src: "live",                                        // live = 即時資料（外部控制輸入）；sim = 模擬資料
    live: { a: 0, b: 0, hour: -1, got: false, t: 0 },  // 兩邊各自最後收到的：破碎度（a 和理想比、b 和修正比）、開缸後第幾小時、收到的時間
    sim: { a: 0, b: 0, hour: -1, got: false, t: 0 }
};
var player = {
    list: [], files: {}, cur: null,                     // 情境清單（模擬資料/清單.json）、讀過的情境、目前的情境
    day: SIM.day, hh: SIM.hh, mm: SIM.mm,               // 面板上的起點
    startMin: 600,                                      // 開缸那一刻是第 1 天的第幾分鐘（10:00 = 600），從模擬資料讀
    speed: SIM.speed, loop: SIM.loop,
    playing: false, ended: false,
    pos: 0, t0: 0,                                      // 播放位置（開缸後第幾分鐘，可以有小數）與那一刻的時間：播放中的位置 = pos + 經過的時間 × 速度
    done: -1, fresh: true,                              // 已經送到第幾分鐘；fresh = 下一分鐘是起點，送那時的破碎度（平常只送有變的）
    fi: -1, ei: 0                                       // 破碎度、事件清單各走到第幾筆
};
var liveUnknown = {}, simErr = 0;

function asList(x) { return x === undefined || x === null ? [] : (Array.isArray(x) ? x : [x]); }   // Dict 轉回來時，只有一筆的陣列可能變成單一個值
function readJSON(path) { var d = new Dict(); d.import_json(path); return JSON.parse(d.stringify()); }
function z2(n) { return ("0" + n).slice(-2); }
function dayTime(m) {     // 開缸後第 m 分鐘 → 「第 3 天 15:00」（第 1 天是開缸那天）
    var t = player.startMin + Math.max(0, Math.floor(m));
    return "第 " + (Math.floor(t / 1440) + 1) + " 天 " + z2(Math.floor(t % 1440 / 60)) + ":" + z2(t % 60);
}

// 收到一筆破碎度。兩邊的值都記著，只用選中的那一邊；force：不管有沒有變都記一筆紀錄（模擬的起點）
function setData(src, a, b, force) {
    var x = data[src]; a = clamp01(a); b = +b || 0;
    var changed = force || !x.got || x.a !== a || x.b !== b;
    x.a = a; x.b = b; x.got = true; x.t = now();
    if (data.src !== src) { if (src === "live") bump("忽略即時"); return; }
    applyData();
    if (changed) log("frag", a, b, src === "sim" ? "模擬" : "即時", x.hour);
}
function applyData() {    // 指揮改用選中那一邊最後的值
    var x = data[data.src];
    if (data.src === "sim" && !x.got) return;           // 模擬資料還沒播過：先維持現在的值，按「播放」才有資料
    state.oscTarget = x.a; state.fragB = x.b; state.hour = x.hour;
    if (state.source === "osc") state.target = state.oscTarget;
}

function live(addr) {
    var a = arrayfromargs(arguments).slice(1).filter(function (v) { return v !== "bang"; });
    var k = String(addr).replace(/^\/cl\//, ""), on = data.src === "live";
    if (k === "frag" || k === "hour" || k === "jump" || k === "back") data.live.t = now();
    if (k === "frag") setData("live", a[0], a[1]);
    else if (k === "hour") { var h = parseFloat(a[0]); data.live.hour = isFinite(h) ? h : -1; if (on) state.hour = data.live.hour; else bump("忽略即時"); }
    else if (k === "jump") { if (on) jump(a.length ? String(a[0]) : ""); else bump("忽略即時"); }
    else if (k === "back") { if (on) back(a.length ? a[0] : undefined); else bump("忽略即時"); }
    else if (!liveUnknown[k]) { liveUnknown[k] = 1; post("主控：外部控制輸入 收到不認得的訊息 " + addr + "（同一種只提醒一次）\n"); }
}
// 面板「資料來源」：0 即時資料、1 模擬資料
function datasource(v) {
    var s = (v === 1 || v === "1" || v === "sim" || v === "模擬資料") ? "sim" : "live";
    if (s === "sim" && !player.cur) { post("主控：沒有模擬資料（主控/模擬資料/），資料來源維持即時資料\n"); s = "live"; }
    var was = data.src; data.src = s;
    if (s === "live") simPause("切回即時資料");         // 切回即時資料時，模擬自動暫停
    applyData();
    messnamed("cl_ui_datasource", "set", s === "sim" ? 1 : 0);
    if (was !== s) log("datasource", s, state.oscTarget || 0, state.fragB || 0);
}
// 模擬資料：sim play、sim pause、sim rewind、sim scenario <名稱或第幾個>、sim day／hh／mm <數字>、sim at <天> <時> <分>、sim speed <倍數>、sim speedmenu <第幾個>、sim loop 0／1
function sim(cmd) {
    var a = arrayfromargs(arguments).slice(1), c = String(cmd);
    if (!player.cur) { post("主控：模擬資料還沒讀好（主控啟動之後才能用；或 主控/模擬資料/ 不見了）\n"); return; }
    if (c === "play") simPlay();
    else if (c === "pause") simPause("暫停");
    else if (c === "rewind") simSeek(simCue(), "回起點");
    else if (c === "scenario") simScenario(a[0]);
    else if (c === "day" || c === "hh" || c === "mm") { var n = parseFloat(a[0]); if (isFinite(n)) { player[c] = n; simCueChanged("改起點"); } }
    else if (c === "at") { player.day = +a[0] || 1; player.hh = +a[1] || 0; player.mm = +a[2] || 0; simCueChanged("改起點"); }
    else if (c === "speed") simSpeed(parseFloat(a[0]));
    else if (c === "speedmenu") { var i = parseInt(a[0]); if (SIM_SPEEDS[i]) simSpeed(SIM_SPEEDS[i][0]); }
    else if (c === "loop") { player.loop = (a[0] === 0 || a[0] === "0") ? 0 : 1; log("sim", "loop", player.loop); }
    else post("主控：不認得的 sim 訊息 " + c + "\n");
}
function simCue() {       // 面板上的起點 → 開缸後第幾分鐘（開缸之前算 0，超過最後一分鐘算最後）
    var m = (player.day - 1) * 1440 + player.hh * 60 + player.mm - player.startMin;
    return Math.max(0, Math.min(player.cur ? player.cur.minutes : 0, m));
}
function simCueChanged(why) {
    player.day = clampR(Math.round(player.day), 1, 8); player.hh = clampR(Math.round(player.hh), 0, 23); player.mm = clampR(Math.round(player.mm), 0, 59);
    var m = simCue();
    simShowCue(m);
    simSeek(m, why);
}
function simShowCue(m) { // 面板的三個數字顯示實際的起點（例如第 1 天 8:00 在開缸之前，會顯示成 10:00）
    var t = player.startMin + m;
    player.day = Math.floor(t / 1440) + 1; player.hh = Math.floor(t % 1440 / 60); player.mm = t % 60;
    messnamed("cl_ui_simday", "set", player.day); messnamed("cl_ui_simhh", "set", player.hh); messnamed("cl_ui_simmm", "set", player.mm);
}
function simSeek(m, why) {   // 移到第 m 分鐘。前面的事件不補送；按播放（或播放中）時，先送這一分鐘的破碎度與事件
    var d = player.cur; if (!d) return;
    m = Math.max(0, Math.min(d.minutes, Math.round(m)));
    player.pos = m; player.done = m - 1; player.fresh = true; player.ended = false; player.t0 = now();
    player.fi = -1; while (player.fi + 1 < d.frag.length && d.frag[player.fi + 1].m <= m) player.fi++;
    player.ei = 0; while (player.ei < d.events.length && d.events[player.ei].m < m) player.ei++;
    log("sim", "seek", d.name, m, dayTime(m), why || "");
}
function simHead(t) { return player.pos + (player.playing ? (t - player.t0) * player.speed / 60000 : 0); }
function simAt() { return Math.max(0, player.playing ? Math.max(player.done, Math.floor(player.pos)) : Math.floor(player.pos)); }   // 面板顯示的「播到第幾分鐘」
function simPlay() {
    if (data.src !== "sim") datasource(1);              // 按「播放」就改聽模擬資料
    if (player.playing) return;
    if (player.ended) simSeek(simCue(), "播完後重播");   // 停在最後（SIM.loop = 0）之後再按播放：從面板的起點重來
    player.playing = true; player.t0 = now();
    log("sim", "play", player.cur.name, simAt(), dayTime(simAt()), player.speed);
}
function simPause(why) {
    if (!player.playing) return;
    player.pos = simHead(now()); player.playing = false;
    log("sim", "pause", player.cur.name, simAt(), dayTime(simAt()), why || "");
}
function simSpeed(x) {
    if (!(x > 0)) return;
    x = Math.min(x, 100000);
    if (player.playing) { player.pos = simHead(now()); player.t0 = now(); }   // 從現在的位置用新的速度繼續
    player.speed = x;
    for (var i = 0; i < SIM_SPEEDS.length; i++) if (SIM_SPEEDS[i][0] === x) messnamed("cl_ui_simspeed", "set", i);
    log("sim", "speed", x);
}
function simLoad(item) {  // 讀一個情境（第一次選到才讀，之後記著）
    if (player.files[item.name]) return player.files[item.name];
    var d = null;
    try { d = readJSON(BASE + "模擬資料/" + item.file); } catch (e) { d = null; }
    if (d) { d.frag = asList(d.frag); d.events = asList(d.events); }
    if (!d || !d.frag.length || !(d.minutes > 0)) { post("主控：讀不到模擬資料 模擬資料/" + item.file + "（重跑 demo.py）\n"); return null; }
    d.name = d.name || item.name; d.label = d.label || item.label || "";
    player.files[item.name] = d;
    return d;
}
function simScenario(v, why) {   // 換情境：名稱（slow_batch）或選單的第幾個；起點不變
    var i = -1, s = String(v);
    for (var k = 0; k < player.list.length; k++) if (player.list[k].name === s) i = k;
    if (i < 0 && /^\d+(\.0+)?$/.test(s)) i = parseInt(s);
    var d = player.list[i] ? simLoad(player.list[i]) : null;
    if (!d) {
        post("主控：沒有這個模擬情境 " + v + "\n");
        if (player.cur) for (k = 0; k < player.list.length; k++) if (player.list[k].name === player.cur.name) messnamed("cl_ui_simscenario", "set", k);
        return false;
    }
    player.cur = d;
    player.startMin = (+d.start_hour || 0) * 60 + (+d.start_minute || 0);
    messnamed("cl_ui_simscenario", "set", i);
    log("sim", "scenario", d.name, d.label);
    simCueChanged(why || "換情境");
    return true;
}
function simDefaults(why) {   // 情境、起點、速度回到 SIM 的值
    player.day = SIM.day; player.hh = SIM.hh; player.mm = SIM.mm; player.loop = SIM.loop;
    if (!player.list.length) return;
    if (!simScenario(SIM.scenario, why)) simScenario(0, why);   // 找不到 SIM.scenario 就用清單的第一個
    simSpeed(SIM.speed);
}
function simInit() {      // 啟動時：讀情境清單、填面板的兩個選單、回到 SIM 的設定
    player.list = []; player.files = {}; player.cur = null; player.playing = false;
    try { player.list = asList(readJSON(BASE + "模擬資料/清單.json").scenarios).filter(function (s) { return s && s.name && s.file; }); }
    catch (e) { player.list = []; }
    messnamed("cl_ui_simscenario", "clear");
    for (var i = 0; i < player.list.length; i++) messnamed("cl_ui_simscenario", "append", player.list[i].name + " " + (player.list[i].label || ""));
    messnamed("cl_ui_simspeed", "clear");
    for (var j = 0; j < SIM_SPEEDS.length; j++) messnamed("cl_ui_simspeed", "append", SIM_SPEEDS[j][1]);
    simDefaults("開始");
    messnamed("cl_ui_datasource", "set", data.src === "sim" ? 1 : 0);
    if (player.cur) post("主控：模擬資料 " + player.list.length + " 個情境\n");
    else post("主控：沒有模擬資料（主控/模擬資料/清單.json），面板的「模擬資料」不能用；要用就跑 demo.py\n");
}
// 心跳裡每 20 毫秒叫一次：播放中，把位置經過的每一分鐘依序送出
function simTick(t) {
    if (!player.playing || !player.cur) return;
    var d = player.cur, end = d.minutes, head = simHead(t), k = Math.floor(head);
    if (k - player.done > 1440) {                       // 電腦睡著或 Max 卡住太久（資料上超過一天）：直接跳過去，不把中間的事件一次補送
        var to = player.loop ? k % (end + 1) : Math.min(k, end);
        log("sim", "skip", player.done + 1, k);
        simSeek(to, "跳過"); player.pos = to + (head - k); player.t0 = t; k = to;
    }
    while (player.done < k) {
        var m = player.done + 1;
        if (m > end) {                                  // 播完第 168 小時：從開缸那一刻再播
            player.pos -= end + 1; k -= end + 1;
            player.done = -1; player.fresh = true; player.fi = -1; player.ei = 0;
            log("sim", "loop", d.name);
            continue;
        }
        simStep(m);
        player.done = m;
        if (m === end && !player.loop) {               // SIM.loop = 0：停住，破碎度停在最後的值
            player.playing = false; player.ended = true; player.pos = end;
            log("sim", "end", d.name, end, dayTime(end));
            break;
        }
    }
}
function simStep(m) {     // 送第 m 分鐘：破碎度（有變的，或起點那一分鐘的值）、那一分鐘的事件
    var d = player.cur, x = null, force = player.fresh;
    if (player.fresh) { player.fresh = false; if (player.fi >= 0) x = d.frag[player.fi]; }
    while (player.fi + 1 < d.frag.length && d.frag[player.fi + 1].m <= m) x = d.frag[++player.fi];
    data.sim.hour = m / 60;
    if (x) setData("sim", x.a, x.b, force);
    else if (data.src === "sim" && data.sim.got) state.hour = data.sim.hour;
    while (player.ei < d.events.length && d.events[player.ei].m <= m) {
        var e = d.events[player.ei++];
        if (data.src !== "sim") continue;
        log("sim", "event", e.m, dayTime(e.m), e.kind, e.ch);
        if (e.kind === "跳動") jump(String(e.ch)); else back(String(e.ch));   // 和即時資料一樣：跳動 <感測項目>、回來 all
    }
}
function simSpeedName() { for (var i = 0; i < SIM_SPEEDS.length; i++) if (SIM_SPEEDS[i][0] === player.speed) return SIM_SPEEDS[i][1]; return "×" + player.speed; }
function simView() {      // 面板右上的四行（r cl_simview → cl_status.js）
    var d = player.cur, at = simAt(), L = data.live, row = [];
    var age = L.t ? Math.round((now() - L.t) / 1000) : -1;
    if (data.src === "sim") row[0] = d ? "模擬資料：" + d.name + " " + d.label : "模擬資料";
    else row[0] = "即時資料（外部控制輸入）：" + (age < 0 ? "還沒收到" : "最後收到 " + (age < 120 ? age + " 秒前" : Math.round(age / 60) + " 分鐘前")
        + (L.got ? "，破碎度 " + L.a.toFixed(2) + "／" + L.b.toFixed(2) : "") + (L.hour >= 0 ? "，第 " + L.hour.toFixed(1) + " 小時" : ""));
    if (state.source === "manual") row[0] += "（破碎度現在由手動推桿決定）";
    if (!d) { row[1] = "沒有模擬資料（跑 demo.py）"; row[2] = row[3] = ""; }
    else {
        if (player.playing) row[1] = "播放中 " + simSpeedName();
        else if (player.ended) row[1] = "播完，停在最後（按「播放」從起點重來）";
        else if (data.src !== "sim") row[1] = "暫停（按「播放」會切到模擬資料）";
        else row[1] = data.sim.got ? "暫停" : "還沒播：按「播放」從起點開始";
        row[2] = dayTime(at) + "（開缸後 " + (at / 60).toFixed(1) + " 小時）" + (data.sim.got ? "  最後送出 破碎度 " + data.sim.a.toFixed(2) + "／" + data.sim.b.toFixed(2) : "");
        var e = d.events[player.ei];
        row[3] = e ? dayTime(e.m) + " " + e.kind + " " + e.ch + "（再 " + ((e.m - at) / 60).toFixed(1) + " 小時）" : ("這一週後面沒有事件" + (player.loop ? "（播完從頭再播）" : ""));
    }
    for (var i = 0; i < 4; i++) messnamed("cl_simview", "line", i, row[i]);
}

// ================================================================ 心跳
// 心跳的保護（v1.6）：某一次出錯只記下來、下一次照常跑，不讓整個指揮停住。同樣的錯 60 秒內只記一次。
var tickErr = { msg: "", t: 0, n: 0 };
function onTick() {
    try { tickBody(); }
    catch (err) {
        var m = String(err), t = now(); tickErr.n++;
        if (m !== tickErr.msg || t - tickErr.t > 60000) { tickErr.msg = m; tickErr.t = t; post("主控：心跳出錯（已略過，繼續跑）：" + m + "\n"); log("error", "tick", m, tickErr.n); }
    }
}
function tickBody() {
    var t = now(), dt = t - (state.last || t); state.last = t;
    G.owner = MY_ID; G.alive = t;
    try { simTick(t); }                                 // 模擬資料：播放中，把經過的每一分鐘送出
    catch (err) { player.playing = false; if (!simErr) { simErr = 1; post("主控：模擬播放出錯，先停下來：" + err + "\n"); } log("sim", "error", String(err)); }
    // 破碎度慢慢滑到目標
    var step = dt / (PARAMS.fragRampSec * 1000);
    if (Math.abs(state.target - state.frag) <= step) state.frag = state.target;
    else state.frag += state.target > state.frag ? step : -step;
    var u = cyclePhase();
    var f = (PARAMS.cycleArc && state.source === "osc" && state.cycle)
        ? clampR(arc(u) + PARAMS.liveWeight * (state.frag - state.cycle.a0), 0, 1) : state.frag;
    state.eff = f;
    var free = t >= state.blockedUntil, N = state.next;

    // 延後要做的事
    var due = [], keep = [];
    for (var i = 0; i < state.queue.length; i++) (state.queue[i].t <= t ? due : keep).push(state.queue[i]);
    state.queue = keep;
    for (var j = 0; j < due.length; j++) {             // 一件出錯不拖累同一拍的其他件（v1.8；以前前一件丟錯，後面的都不做，包括「回來」重開閘門）
        try { due[j].fn(); } catch (errL) { log("error", "later", String(errL)); }
    }

    if (t >= N.speech) {
        var gap = 60000 / RULES.density(f) * rnd(0.6, 1.4), dms = 0, dlv = dicyLevel();
        N.speech = t + gap;                             // 先排下一次再出聲：出聲丟錯也不會每一拍重來
        if (free && flowOn()) {
            // 連續播法（v1.10）：重組自己排時間（下面的 flowTick）。它在響的時候，水下的話語片段只留一部分
            dicyForce = false;
            if (t >= flow.until - 800 || Math.random() < DICY.flowUnder) speechFragment(f);
        } else if (free) {
            // 一部分話語事件改播 Dicy2 重組（v1.8）：級別看資料，浮出的句子在響的時候不播
            if (t >= state.fgUntil && dicyShare(dlv) > 0 && ((dicyForce && t >= state.dicyUntil) || Math.random() < dicyShare(dlv))) {
                dicyForce = false;
                try { dms = dicyEvent(dlv); if (dms > 0) dicyFails = 0; } catch (errD) { dicyFail(errD); dms = 0; }
            }
            if (dms > 0) N.speech = t + Math.max(gap, dms * DICY.wait[dlv - 1]);
            else {
                speechFragment(f);
                // 要插的那一段重組被擋住（句子或上一段重組還在響）：等它們播完就來，不必等到下一個話語事件
                if (dicyForce && dicyShare(dlv) > 0) N.speech = Math.min(N.speech, Math.max(t + 300, state.fgUntil + 300, state.dicyUntil + 100));
            }
        }
    }
    try { flowTick(t); } catch (errF) { dicyFail(errF); flow.left = 0; N.flow = t + 5000; }      // 連續播法的重組（v1.10）
    if (t >= N.surface) {
        // 重組還在響：浮出的句子等它播完再出來（最多等兩次，每次最多 4 秒），兩種人聲不疊在一起（v1.8 複查：以前約四分之一的句子起在重組上）
        var fl = flowOn();
        if (free && t < state.fgUntil) N.surface = state.fgUntil + rnd(1500, 4000);                // 上一句完整的話還在響：等它說完（兩句不疊在一起）
        // 連續播法：等這一句（連續幾個檔）快播完才出來，最多等 60 秒；按「接近預測」排的那一句不等（surfaceNow）
        else if (free && fl && !N.surfaceNow && flowBusy(t) && t - (N.surfaceSince || t) < 60000) { if (!N.surfaceSince) N.surfaceSince = t; N.surface = t + 500; }
        else if (free && !fl && t < state.dicyUntil && (N.surfaceHeld || 0) < 2) { N.surface = Math.min(state.dicyUntil + 200, t + 4000); N.surfaceHeld = (N.surfaceHeld || 0) + 1; }
        else { if (free) surfaceSentence(f); N.surface = t + 60000 / RULES.surface(f) * rnd(0.7, 1.3); N.surfaceHeld = 0; N.surfaceSince = 0; N.surfaceNow = 0; }
    }
    if (t >= N.dicyScan) { N.dicyScan = t + 600000; try { dicyRescan(); } catch (errS) { log("error", "dicy-scan", String(errS)); } }
    if (state.period && PARAMS.periodHoldMin > 0 && t - state.periodAt > PARAMS.periodHoldMin * 60000) source(0);      // 時期按鈕按了沒人管：自動回到聽資料
    if (t >= N.bubble)  { if (free) bubble(f); N.bubble = t + expo(bubbleRate(f)) * 1000; }
    if (t >= N.body)    { if (free) bodySound(); N.body = t + 60000 / RULES.body(f) * rnd(0.6, 1.4); }
    if (t >= N.breath)  { if (free) breath(); N.breath = t + rnd(35000, 55000); }       // 2026-12-09 從 9 到 11 秒拉長
    if (t >= (N.water || 0)) { if (free) waterSwell(); N.water = t + rnd(20000, 35000); }
    if (t >= N.bed)     { bedTick(f, t); N.bed = t + 2000; }
    if (t >= N.screen)  { screen(); camTick(); N.screen = t + 500; }
    if (t >= N.summary) { summary(); N.summary = t + 10000; }

    // 循環收束與換輪
    if (state.cycle && !state.cycle.closed && u >= 0.93 && state.source === "osc") { state.cycle.closed = true; goBack("循環收束"); }
    if (state.cycle && u >= 1) { if (PARAMS.autoTheme) setTheme(state.themeIdx + 1, "循環結束"); newCycle("循環結束"); }

    // 手動模式自己判斷回來
    if (PARAMS.localReturn && state.source === "manual") {
        if (f >= PARAMS.returnFrom) state.wasHigh = true;
        if (state.wasHigh && f <= PARAMS.returnTo) { state.wasHigh = false; goBack("手動"); }
    }
}

function screen() {
    var left = state.cycle ? Math.max(0, (state.cycle.len - (now() - state.cycle.start)) / 1000) : 0;
    var src = state.source === "manual" ? (state.period ? "手動（時期 " + state.period + "：" + PERIODS[state.period - 1].name + "）" : "手動") : (data.src === "sim" ? "模擬資料" : "即時資料");
    if (dicyLevel() !== screen.lastLv) { screen.lastLv = dicyLevel(); dicyView(); }
    var when = data.src === "sim" ? (player.cur ? "  " + dayTime(simAt()) : "") : (state.hour >= 0 ? "  第 " + state.hour.toFixed(1) + " 小時" : "");
    outlet(4, "frag", "set", "破碎度 " + state.eff.toFixed(2) + "（資料 " + state.frag.toFixed(2) + "）  循環 " + Math.round(cyclePhase() * 100) + "%  來源 " + src + when);
    // 這一輪和主題的關係寫在同一行（v1.6）：倒數歸零就換下一個主題；過了一半，下一個主題的句子開始混進來
    var u = cyclePhase(), mm = Math.floor(left / 60), ss = Math.floor(left % 60), nx = M ? M.themes[(state.themeIdx + 1) % M.themes.length] : null;
    var mixPct = Math.round(100 * PARAMS.blend * Math.max(0, u - 0.5) * 2);
    var tail = !nx ? "" : PARAMS.autoTheme
        ? "  → 接著換「" + nx.code + " " + (nx.name.length > 12 ? nx.name.slice(0, 11) + "…" : nx.name) + "」" + (mixPct > 0 ? "（已混入約 " + mixPct + "%）" : "")
        : "  → 結束後同一個主題再一輪";
    outlet(4, "info", "set", "剩 " + mm + ":" + (ss < 10 ? "0" : "") + ss + tail + (now() < state.blockedUntil ? "  ｜回來中" : "") + (state.recording ? "  ｜錄音中" : ""));
    outlet(4, "progress", u, 0.5);
    messnamed("cl_viz", "frag", state.eff);
    simView();
}
function summary() {
    var parts = [];
    for (var k in state.count) parts.push(k + " " + state.count[k]);
    log("summary", state.eff.toFixed(3), state.frag.toFixed(3), cyclePhase().toFixed(3), curTheme().code, parts.join("，"),
        "峰值 " + peaks.map(function (p) { return p.toFixed(3); }).join(" "),
        "影像 " + cam.motion.toFixed(2) + " " + cam.round.toFixed(2) + " " + cam.att.toFixed(2),
        "探針 " + Object.keys(probes).map(function (k) { return k + " " + probes[k].toFixed(3); }).join(" "),
        "動態 閃避 " + (-20 * Math.log(Math.max(dynPeak.duck, 0.000001)) / Math.LN10).toFixed(1) + " 壓縮 " + dynPeak.comp.toFixed(1) + " 限幅 " + dynPeak.lim.toFixed(1),
        "資料 " + (data.src === "sim" ? "模擬 " + (player.cur ? player.cur.name + " " + dayTime(simAt()) + (player.playing ? " 播放中 ×" + player.speed : " 暫停") : "") : "即時"),
        "重組 第" + dicyLevel() + "級 各級 " + dicyByLevel.join(" ") + " 缺" + (D2 ? D2.missing : "-") + " 錯" + dicyErrs + " 等" + dicyWaits + " 略" + flow.skips + (Math.round(DICY.flow) ? " 連續" : "") + (D2 ? "" : " 無素材") + (dicyOff ? " 已關" : ""));
    dicyLast10 = state.count["重組"] || 0;
    messnamed("cl_demo_lift_eff", Math.round(state.eff * 1000) / 1000);   // 吊件（v1.15 走法 C）：每 10 秒把起伏後的破碎度送給吊件控制視窗，cl_lift.js 每 180 秒取最新的一個
    if (dicyOff && now() - dicyOffAt > 30 * 60000) { dicyOff = false; dicyFails = 2; log("dicy-retry"); }      // 關掉 30 分鐘後再試一次；再錯一次就再關
    messnamed("cl_fxview", "line", 0, ["回聲", "反向", "拉長"].map(function (k) { return k + " " + (state.count[k] || 0) + " 次"; }).join("　｜　") + "（調了「多常出現」看這裡有沒有變）");   // 面板效果區的「最近 10 秒」
    dynPeak = { duck: 1, comp: 0, lim: 0 };
    probes = {};
    state.count = {}; peaks = [0, 0, 0, 0];
    dicyByLevel = [0, 0, 0, 0, 0]; dicyWaits = 0; flow.skips = 0; dicyView();
}

// ================================================================ 收訊息
// 另一個主控在跑嗎：同一個檔重新載入（autowatch）可以接手；不同路徑的另一份，只要前一份 15 秒內有心跳就算在跑。
// 只看 2 秒不夠：第二份 patch 載入時 Max 忙著讀檔，前一份的心跳可能停好幾秒（2026-11-19 實測兩份都啟動）。
function otherOwner() {
    if (!G.owner || G.owner === MY_ID) return false;
    var age = now() - (G.alive || 0);
    return G.ownerPath === SELF.patcher.filepath ? age < 2000 : age < 15000;
}

var userStopped = false;      // 被 stop 停下（閉館或遠端送 stop）：自動重試不把它叫起來，等開館的 bang 或有人送 init
var dupBlocked = false;       // 這一份是多開的：不重試
var initFail = { why: "", at: 0 };
function init() {
    if (state.running) return;                        // 已經在跑就不重來（patch 的 loadbang、js 自己的開機與重試都會叫 init）
    if (G.closed) {
        outlet(4, "info", "set", "閉館中：照開閉館時間不出聲，要出聲請打開「布展模式」");
        log("init-closed");
        return;
    }
    userStopped = false;
    var why;
    try { why = initCore(); }
    catch (e) { why = "error " + e; tick.cancel(); state.running = false; }
    if (!why) { initFail.why = ""; return; }
    if (why === "duplicate") return;
    outlet(4, "info", "set", "啟動失敗（" + why + "），10 秒後再試");
    var t = now();
    if (why !== initFail.why || t - initFail.at > 300000) { log("init-fail", why); initFail.at = t; }   // 同一個原因 5 分鐘只記一次
    initFail.why = why;
}
function initCore() {                                  // 回傳空字串＝啟動了；其他＝沒啟動的原因
    var fp = SELF.patcher.filepath;
    if (!fp) { post("主控：patch 還沒存檔，找不到素材路徑\n"); return "no-path"; }
    if (otherOwner()) {
        post("主控：已經有另一個主控在跑，這一個不啟動（關掉多開的視窗）\n");
        outlet(4, "info", "set", "已經有另一個主控在跑，這一個不會出聲：請關掉這個視窗");
        log("duplicate", fp);
        dupBlocked = true;
        return "duplicate";
    }
    G.owner = MY_ID; G.ownerPath = SELF.patcher.filepath; G.alive = now();   // 立刻登記：兩份主控同時收到 init 時，後面那一份馬上看得到
    // Max 給的路徑是「磁碟名稱:/路徑」。開機磁碟直接去掉名稱；外接磁碟或隨身碟要換成 /Volumes/磁碟名稱/路徑
    var vol = /^([^\/]+):(\/.*)$/.exec(fp);
    if (vol) {
        var ext = "/Volumes/" + vol[1] + vol[2], probe = new File(ext.substring(0, ext.lastIndexOf("/") + 1) + "cl_material.json", "read");
        if (probe.isopen) { probe.close(); fp = ext; } else fp = vol[2];
    }
    BASE = fp.substring(0, fp.lastIndexOf("/") + 1);
    var d = new Dict();
    d.import_json(BASE + "cl_material.json");
    M = JSON.parse(d.stringify());
    if (!M || !M.themes || !M.speech) { M = null; return "no-material " + BASE + "cl_material.json"; }   // 讀不到（例如 iCloud 正在下載或改寫這個檔）
    M.themes = M.themes.filter(function (t) { return t.count > 0; });   // 句子被全部拿掉的主題不佔一輪
    if (!M.themes.length || !M.speech.length) { post("主控：素材清單裡沒有話語，請跑 demo.py\n"); M = null; return "no-speech"; }
    // 從哪個主題開始：見最上面的 START_THEME。這支 js 載入後第一次啟動才挑；stop 之後再啟動留在原本的主題
    state.themeIdx = booted ? state.themeIdx % M.themes.length : startIdx(); booted = true;
    MENU = menuOrder(M.themes);
    post("主控：讀到 " + M.speech.length + " 句、" + M.themes.length + " 個主題\n");
    messnamed("cl_ui_cycle", "set", PARAMS.themeMinutes);   // 面板「一輪長度」顯示 PARAMS.themeMinutes
    messnamed("cl_ui_source", "set", state.source === "manual" ? 1 : 0);   // 勾選框與指揮實際的來源一致（js 重新載入後回到聽資料）
    fxShow();                                               // 面板的效果數字顯示 FX 的值
    dynShow();                                              // 把閃避、壓縮、限幅的數字送給總輸出
    // 面板的主題選單：patch 裡預設就是完整的 18 個主題。只有主題數不同時（有主題被整個拿掉）才重填，
    // 因為改選單內容會讓 Max 把 patch 當成改過，關閉時問要不要存檔。
    if (M.themes.length !== 18) {
        messnamed("cl_thememenu", "clear");
        for (var i = 0; i < MENU.length; i++) messnamed("cl_thememenu", "append", M.themes[MENU[i]].code + " " + M.themes[MENU[i]].name);
    }
    messnamed("cl_viz", "home", PARAMS.home);
    messnamed("cl_ui_style", "set", state.style === "1.13" ? 0 : 1);   // 面板「新做法」開關（v1.14）
    tameLoad();                                             // 收斂名單（特別清楚、特別大聲的檔）
    dicyInit(); dicyShow();                                 // Dicy2 重組：建索引、檢查音檔在不在（出錯就不播重組，其他照常）
    simInit();                                              // 模擬資料：情境清單、面板的選單與起點（會讓 patch 看起來改過，3 秒後的 clean 會清掉）
    var t = now();
    state.next = { speech: t + 1500, surface: t + rnd(3000, 10000), bubble: t + 200, body: t + rnd(1000, 5000), breath: t + rnd(8000, 20000), water: t + rnd(3000, 10000), bed: t, screen: t, summary: t + 10000, dicyScan: t + 600000, flow: t + 2500 };
    flow = JSON.parse(FLOW0); state.dicyGate = 0; dicyLvNow = 0;
    state.queue = []; state.count = {}; state.last = t;
    messnamed("cl_layers_on", 1);                        // 分層「出聲」全部打叉：patch 被重新載入時 loadmess 不一定再觸發（v1.7）
    tapeInit();
    setTheme(state.themeIdx, "開始");
    newCycle("開始");
    bedStart();
    mix("gate", 1, 2000);
    mix("gate_dicy", 1, 2000);
    if (!volumeLoaded) loadVolume();
    setVolume(volumeKept);                              // v1.18：淡入前先套用記住的音量（沒存過是 -24 dB）
    mix("master", 1, 3000);
    tick.repeat();
    state.running = true;
    log("init", M.speech.length, BASE, D2 ? D2.n : 0);
    later(3000, function () { messnamed("cl_patcher", "clean"); }, true);   // 啟動時的設定不算「改過 patch」，關閉時不必問存檔
    return "";
}
function notifydeleted() { tick.cancel(); retry.cancel(); retryStart.cancel(); if (G.owner === MY_ID) G.alive = 0; }   // 關掉 patch 時讓出
// stop <毫秒>：淡出多久（沒帶就 2 秒；開閉館送 8000）。錄音開著就一併停掉（v1.13，審查 M1：閉館整晚照錄會寫滿磁碟）
function stop(ms) {
    var f = parseFloat(ms); f = isFinite(f) ? Math.max(0, Math.min(60000, f)) : 2000;
    tick.cancel(); state.running = false; userStopped = true;
    mix("master", 0, f);
    if (state.recording) rec(0);
    log("stop", f);
}

// 來源：勾選框決定聽誰。不勾（osc）聽資料（資料來源選的那一邊：即時或模擬）；勾了（manual）才聽推桿。兩邊的值都記著，切換時馬上用。

function frag(a, b) { live("frag", a, b); }
function manual(v) { if (state.period && Math.abs(clamp01(v) - PERIODS[state.period - 1].frag) > 0.001) state.period = 0;   // 拉了推桿就不算在那個時期
    state.manualV = clamp01(v); if (state.source === "manual") state.target = state.manualV; messnamed("cl_ui_manual", "set", state.manualV); }   // 面板的推桿跟著顯示（set 不會再送出）
function source(s) {
    var m = (s === "manual" || s === 1);
    state.source = m ? "manual" : "osc";
    state.target = m ? (state.manualV || 0) : (state.oscTarget || 0);
    state.wasHigh = false;
    if (!m) {
        state.period = 0;
        if (state.running && state.next.surface) {           // 從手動（例如偏離很遠）切回聽資料：浮出的句子與身體聲照資料的值重排，不然最長要等兩分鐘
            var tn = now(), ft = clamp01(state.target);
            state.next.surface = Math.min(state.next.surface, tn + 60000 / RULES.surface(ft) * rnd(0.7, 1.3));
            state.next.body = Math.min(state.next.body, tn + 60000 / RULES.body(ft) * rnd(0.6, 1.4));
        }
    }
    messnamed("cl_ui_source", "set", m ? 1 : 0);   // 面板的勾選框跟著顯示（set 不會再送出）
    log("source", state.source);
}
// 三個時期（v1.8）：2026-11-17 概念影片後半三段對比用的破碎度（工具/示範影片/韓國方進度版/stages_demo.py:27-28）。
// 面板的按鈕切到手動、破碎度直接到位（不滑 6 秒）、各層馬上照新的值重排，按下去一兩秒內聽得到差別。
// 從偏離很遠按回接近預測：直接切過去，不走「回來」，2 秒內浮出一句完整的話（影片那一段的做法）。影片另外把話語密度乘 3，這裡照主控原本的密度。
var PERIODS = [{ name: "接近預測", frag: 0.08 }, { name: "逐漸偏離", frag: 0.5 }, { name: "偏離很遠", frag: 0.95 }];
function period(n) {
    n = parseInt(n); if (!M || !state.running || !(n >= 1 && n <= PERIODS.length)) return;
    var p = PERIODS[n - 1], inBack = now() < state.blockedUntil, t0 = Math.max(now(), state.blockedUntil);
    var same = state.period === n && state.source === "manual";               // 同一顆連按：不重新插一段重組（上一段還在響）
    if (state.source !== "manual") source("manual");
    state.manualV = state.target = state.frag = state.eff = p.frag;         // 直接到位
    messnamed("cl_ui_manual", "set", p.frag);
    state.wasHigh = false; state.period = n; state.periodAt = now(); state.serial++;   // 不觸發「回來」；之前排好的重組疊層不播
    state.next.speech = Math.max(t0 + 300, same && !flowOn() ? state.dicyUntil + 100 : 0);   // 連續播法的檔長十幾秒，不等它（等的話水下的話語片段會停很久）
    // 接近預測：2 秒內浮出一句完整的話，重組排在這一句之後（先重組、句子再疊上去就不是「一句一句」了）。
    // 「回來」進行中按的話不另排這一句：回來自己在第 6.5 秒就有一句完整的話
    if (n === 1 && !inBack) { state.next.surface = t0 + 2000; state.next.surfaceHeld = 2; state.next.surfaceNow = 1; state.fgUntil = Math.max(state.fgUntil, t0 + 2000); }
    else { state.next.surface = t0 + rnd(4000, 9000); state.next.surfaceNow = 0; }
    state.next.surfaceSince = 0;                                             // 重排了浮出的句子：「等重組播完，最多 60 秒」重新算
    state.next.body = Math.min(state.next.body, t0 + rnd(1500, 4000));
    if (dicyShare(dicyLevelOf(p.frag)) > 0) dicyForce = true;               // 第一個話語事件就播這一級的重組
    // 連續播法：從這一級開始新的一句（同一顆連按不重來）。接近預測排在那一句完整的話之後。正在播的那個檔停不下來，會和新的一句疊在一起（最久十幾秒）
    if (flowOn() && !same) { flow.left = 0; flow.force = 1; state.next.flow = n === 1 && !inBack ? t0 + 2100 : t0 + 600; }   // force：這一句不管「剛播過」（見 flowPlan）
    outlet(4, "event", "set", "時期 " + n + "：" + p.name + "  " + clock()); log("period", n, p.frag);
    dicyView();
}
function hour(h) { live("hour", h); }
function back(why) { goBack(why === undefined ? "外部" : String(why)); }
// 面板選單照編號排（01、02、03…08A、08B…16）；播放順序是 M.themes 的順序（由 工具/demo.py 的 THEME_ORDER 決定）。themeset 收的是選單上的位置（v1.7）
var MENU = [];
function themeKey(c) { var n = parseInt(c, 10); return (isNaN(n) ? 999 : n) * 100 + (String(c).replace(/^[0-9]+/, "").charCodeAt(0) || 0); }
function menuOrder(th) { return th.map(function (t, i) { return i; }).sort(function (a, b) { return themeKey(th[a].code) - themeKey(th[b].code); }); }
function themeset(i) { i = parseInt(i); if (!M || isNaN(i) || i < 0 || i >= MENU.length) return; setTheme(MENU[i], "手動"); newCycle("手動選主題"); }
function autotheme(v) { PARAMS.autoTheme = v ? 1 : 0; }
function thememinutes(m) {
    m = parseFloat(m); if (!isFinite(m)) return;
    PARAMS.themeMinutes = Math.max(0.2, Math.min(240, m)); log("thememinutes", PARAMS.themeMinutes);
    messnamed("cl_ui_cycle", "set", PARAMS.themeMinutes);
    if (state.cycle) state.cycle.len = PARAMS.themeMinutes * 60000;
}
function nexttheme() { if (!M) { post("主控：還沒啟動（素材還沒讀好）\n"); return; } setTheme(state.themeIdx + 1, "手動"); newCycle("手動換主題"); }
// param：只收數字；預設是正的不能改成負的；最多預設值的 10 倍（預設 0 或 1 以下的，上限 10）。避免打錯一個數字讓規則算出 NaN 或極端值（v1.6 保護）
function safeNum(v, def) {
    v = parseFloat(v); if (!isFinite(v) || typeof def !== "number") return null;
    var cap = Math.max(Math.abs(def) * 10, 10);
    return Math.max(def >= 0 ? 0 : -cap, Math.min(cap, v));
}
function param(k, v) {
    var o = k in PARAMS ? PARAMS : k in LEVEL ? LEVEL : null;
    if (!o) { post("主控：沒有這個參數 " + k + "\n"); return; }
    var x = safeNum(v, (o === PARAMS ? PARAMS_DEFAULT : LEVEL_DEFAULT)[k]);
    if (x === null) { post("主控：" + k + " 要是數字\n"); return; }
    o[k] = x; log(o === PARAMS ? "param" : "level", k, x);
}
function clamp01(v) { return Math.max(0, Math.min(1, +v || 0)); }

function anything() {     // jump 後面可以接感測項目名稱，例如 jump pH
    if (messagename === "jump") jump(arguments.length ? String(arguments[0]) : "");
    else if (messagename === "record") { var a = arguments; if (a[0] === "open") mix("record", "open", a[1]); else mix("record", a[0] === "start" ? 1 : 0); }
    else if (messagename === "volume") {              // 臨時改音量 dB（OSC、測試工具；不記，送來的可能是字串）。volume saved 回到記住的值（v1.18）
        var v = String(arguments[0]) === "saved" ? volumeKept : parseFloat(arguments[0]);
        if (isFinite(v)) setVolume(clampVol(v));     // 面板的數字框跟著顯示（set 不會再送出）
    }
    else post("主控：不認得的訊息 " + messagename + "\n");
}
function bang() { if (!state.running) init(); }
// 分軌：每一層各錄一個四聲道檔到指定資料夾（stems open 資料夾、stems start、stems stop）
function stems(cmd, dir) {
    for (var i = 0; i < LAYER_KEYS.length; i++) {
        var k = LAYER_KEYS[i];
        if (cmd === "open") mix("rec_" + k, "open", dir + "/" + k + ".wav");
        else mix("rec_" + k, cmd === "start" ? 1 : 0);
    }
    log("stems", cmd, dir || "");
}
// 面板的錄音開關：總輸出加九層分軌（v1.8 多了 Dicy2 重組），存到 主控/錄音/，檔名以時間開頭
function rec(v) {
    if (!BASE) return;
    var i, k;
    if (v) {
        var d = new Date(), z = function (n) { return ("0" + n).slice(-2); };
        var pre = BASE + "錄音/" + d.getFullYear() + z(d.getMonth() + 1) + z(d.getDate()) + "_" + z(d.getHours()) + z(d.getMinutes()) + z(d.getSeconds()) + "_";
        mix("record", "open", pre + "總輸出.wav");
        for (i = 0; i < LAYER_KEYS.length; i++) { k = LAYER_KEYS[i]; mix("rec_" + k, "open", pre + LAYER_NAMES[k] + ".wav"); }
        later(300, function () { mix("record", 1); for (var j = 0; j < LAYER_KEYS.length; j++) mix("rec_" + LAYER_KEYS[j], 1); });
        state.recording = true; log("rec", "start", pre);
    } else {
        mix("record", 0);
        for (i = 0; i < LAYER_KEYS.length; i++) mix("rec_" + LAYER_KEYS[i], 0);
        state.recording = false; log("rec", "stop");
    }
}
// 送任意訊息給 patch 裡的 receive（測試與遠端控制用）：send cl_open_space front
function send() { var a = arrayfromargs(arguments); if (a.length) messnamed.apply(null, a); }
// 測試結束後回到平常的設定：一輪長度回到 PARAMS 的值、聽資料、資料來源回到即時資料（模擬暫停，情境、起點、速度回到 SIM）、音量回到記住的值
var DEFAULT_MINUTES = PARAMS.themeMinutes;
function restore() {
    thememinutes(DEFAULT_MINUTES);
    source(0); messnamed("cl_ui_source", "set", 0);
    datasource(0); simDefaults("restore"); data.sim = { a: 0, b: 0, hour: -1, got: false, t: 0 };
    setVolume(volumeKept);                              // 音量回到記住的值（v1.18；以前回到 0 dB）
    messnamed("cl_monitor", 0);
    messnamed("cl_layers_on", 1);                       // 分層「出聲」全部打叉
    TAPE = JSON.parse(TAPE_DEFAULT); tapeInit();         // 磁帶機回到預設
    DICY = JSON.parse(DICY_DEFAULT); dicyOff = false; dicyFails = 0; dicyForce = false; flow.left = 0; flow.since = 0; flow.told = 0; dicyShow();   // Dicy2 重組回到預設（出錯被關掉的也重開）
    if (state.running) state.next.flow = Math.min(state.next.flow, Math.max(now() + 2500, state.dicyUntil + 100));   // 照舊設定排好的空檔不必等完（例如「多常出現」調得很低時按還原）
    state.period = 0; mix("gate_dicy", 1, 500);                         // 監聽回到四聲道（有人戴耳機試聽選了 binaural 後忘了切回）
    var k;
    for (k in FX_DEFAULT) FX[k] = FX_DEFAULT[k];
    fxShow();
    for (k in PARAMS_DEFAULT) PARAMS[k] = JSON.parse(JSON.stringify(PARAMS_DEFAULT[k]));   // param 改過的值
    for (k in LEVEL_DEFAULT) LEVEL[k] = LEVEL_DEFAULT[k];                                // level（也是經 param 改的）
    for (k in DYN_DEFAULT) DYN[k] = DYN_DEFAULT[k];
    dynShow();                                                                           // 把閃避、壓縮、限幅的值重新送給 gen~
    LAYER_ON = {};
    style(START_STYLE);                                                                  // 起伏與密度的做法回到 START_STYLE（v1.14）
    log("restore");
}
// 兩套做法（v1.14）：style 1.13 一次把下面這幾個數字換回 v1.13；style 1.14 換回檔案最上面 PARAMS、DICY 寫的值（新做法，要長期改新做法就改那裡）。
// 只動這幾個，其他（面板、param、dicy 改過的）不動。
var STYLES = {
    "1.13": { P: { depthBase: 0.3, depthGain: 0.65, arcPeaks: 1, roughMin: 0.04, densityMax: 45 }, D: { levelEff: 0, flowUnder: 0.25 } },
    "1.14": { P: {}, D: {} }
};
(function () { var d = JSON.parse(DICY_DEFAULT), k; for (k in STYLES["1.13"].P) STYLES["1.14"].P[k] = PARAMS_DEFAULT[k]; for (k in STYLES["1.13"].D) STYLES["1.14"].D[k] = d[k]; })();
function styleKey(v) {
    var s = String(v).toLowerCase(), n = parseFloat(v);           // OSC 送來的 1.13 是 32 位元浮點數（1.1299999…），用數字比
    if (s === "old" || s === "舊" || n === 0 || Math.abs(n - 1.13) < 0.002) return "1.13";
    if (s === "new" || s === "新" || n === 1 || Math.abs(n - 1.14) < 0.002) return "1.14";
    return "";
}
function styleApply(key) {      // 只換數字（載入時也用）
    var S = STYLES[key], k; if (!S) return false;
    for (k in S.P) PARAMS[k] = S.P[k];
    for (k in S.D) DICY[k] = S.D[k];
    state.style = key; dicyLvNow = 0;
    if (state.cycle) cycleShape(state.cycle);                    // 這一輪的深度與抖動馬上照新的數字算（不必等下一輪）
    return true;
}
function style(v) {             // style 1.13／style 1.14（old／new；面板的開關送 0／1）
    var key = styleKey(v);
    if (!key) { post("主控：style 1.13（v1.13 做法）或 style 1.14（新做法）\n"); return; }
    styleApply(key);
    messnamed("cl_ui_style", "set", key === "1.14" ? 1 : 0);
    if (state.running) outlet(4, "event", "set", (key === "1.14" ? "新做法 v1.14" : "舊做法 v1.13") + "  " + clock());
    dicyView();
    log("style", key);
}
function testend() { log("testend"); }   // 自動測試用（只在紀錄裡留一筆）

styleApply(START_STYLE) || styleApply("1.14");      // 載入時照 START_STYLE（v1.14）；寫錯就用新做法
// js 自己的開機：patch 剛開、或存檔後 Max 自動重新載入這支 js（autowatch）時，2.6 秒後自己啟動。
// 等 2.6 秒是讓「同一台 Max 只跑一個主控」的檢查不會把重新載入前的自己當成另一個主控。
var boot = new Task(function () { if (!state.running) init(); }, this);
boot.schedule(2600);
// 重試（v1.13，審查 H6）：沒在跑、不是閉館、不是被 stop 停下、不是多開的那一份，就每 10 秒再叫一次 init。
// 以前 init 只有開檔 0.5 秒與 2.6 秒兩次機會，中途出錯就一直不出聲、紀錄也沒有原因。
var retry = new Task(function () {
    if (state.running || G.closed || userStopped || dupBlocked || notOwner()) return;
    init();
}, this);
retry.interval = 10000;
var retryStart = new Task(function () { retry.repeat(); }, this); retryStart.schedule(12600);

// 同一台 Max 多開主控時：s cl_ctl、面板的訊息是全域的，每一份主控都收得到。
// 被擋下的那一份（不是主人、自己沒在跑），一律不處理控制訊息，前一份關掉後也不接手（要重開 patch），避免同一個動作做兩次、紀錄重複。
// 2026-12-05 實測：前一份主控「關掉」（notifydeleted 把 G.alive 設 0）之後在同一台 Max 重開，新的這份在閉館中沒啟動，
// 以前會被當成多開而擋掉所有控制（send dsp、restore…）。現在只擋「多開被擋下的那一份」與「前一份還開著」的情形。
function notOwner() { return !state.running && !!G.owner && G.owner !== MY_ID && (dupBlocked || G.alive !== 0); }   // 被擋下的那一份：前一份關掉後也不接手，要重開 patch（Codex 11/19 複查）
["frag", "manual", "source", "hour", "back", "jump", "themeset", "autotheme", "thememinutes", "nexttheme", "param", "anything",
 "stems", "rec", "send", "restore", "style", "camera", "probe", "peak", "dynmeter", "fx", "fxdemo", "say", "live", "datasource", "sim", "tape", "dicy", "dicydemo", "period", "savevolume"].forEach(function (n) {
    var f = this[n];
    if (typeof f !== "function") return;
    this[n] = function () {
        if (notOwner()) return;
        try { return f.apply(this, arguments); }
        catch (err) { post("主控：處理 " + n + " 出錯（已略過）：" + err + "\n"); log("error", n, String(err)); }   // 一則壞訊息不會讓指揮停住
    };
}, this);
