{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 2,
   "revision": 1,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   40,
   40,
   620,
   672
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "Culture Loop · Sound / 公開版",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      10,
      900,
      31.0
     ],
     "fontsize": 18,
     "presentation": 1,
     "presentation_rect": [
      10,
      8,
      410,
      28
     ],
     "fontface": 1,
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "由上到下照流程：① 輸入 → ② 操作（含資料來源與模擬資料、效果的比例與 wet）→ ③ 規則（指揮 js）→ ④ 聲源 → ⑤ 分層通道條（routing、FX 插槽、分軌）→ ⑥ 總輸出 → ⑦ 視窗。\n所有輸入與按鈕都送到 s cl_ctl，指揮只有一個入口 r cl_ctl。規則在 cl_conductor.js 最上面（PARAMS、LEVEL、RULES、FX、BELL）。說明見 先讀我.md。⌘⌥E 切換操作面板。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      42,
      1500,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "① 輸入：外部資料全部轉成訊息送到 s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      100,
      520,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "udpreceive 9134",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      275,
      120,
      22
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route /cultureloop/jetson/sample",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      305,
      230,
      22
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend camera",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      335,
      110,
      22
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      365,
      58,
      22
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Jetson 影像（每秒一包 JSON，UDP 9134）\n同一台 Max 不要同時開 CultureLoop_Jetson.maxpat",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      260,
      275,
      320,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 操作：面板上的控制，也都送到 s cl_ctl（⌘⌥E 看操作面板）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600,
      100,
      480,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "開啟 0.5 秒後啟動指揮 ↓",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1440,
      105,
      220,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      600,
      130,
      45,
      45
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      44,
      45,
      45
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "聲音開關",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      650,
      145,
      80,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      60,
      46,
      70,
      20
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "音訊設定（選輸出裝置）",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      770,
      130,
      150,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      702,
      76,
      160,
      22
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "; dsp open",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      770,
      160,
      80,
      22
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "打開 Audio Status",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      770,
      190,
      130,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "qmetro 2000 @active 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      940,
      130,
      140,
      22
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "adstatus cpu",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      940,
      160,
      84,
      22
     ],
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      940,
      190,
      56,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      60,
      70,
      50,
      22
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CPU %",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1000,
      191,
      50,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      114,
      72,
      50,
      20
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      130,
      24,
      24
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      236,
      24,
      24
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_source",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      100,
      96,
      22
     ],
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "① 打叉＝用下面的推桿控制破碎度\n沒打叉＝聽資料（即時或模擬，展出用）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1550,
      134,
      250,
      40
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      680,
      230,
      250,
      40
     ],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "source $1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      175,
      80,
      22
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1100,
      205,
      58,
      22
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1250,
      130,
      180,
      22
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "presentation": 1,
     "presentation_rect": [
      650,
      276,
      400,
      22
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend manual",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1250,
      160,
      110,
      22
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1250,
      190,
      58,
      22
     ],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_manual",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1250,
      100,
      96,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "破碎度（手動）\n0 清楚 → 1 最破碎",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1320,
      186,
      120,
      40
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1058,
      262,
      190,
      40
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1470,
      130,
      70,
      22
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 500",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1470,
      160,
      70,
      22
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1470,
      190,
      40,
      22
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1470,
      220,
      58,
      22
     ],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      600,
      265,
      24,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      314,
      24,
      24
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "跳動\n敲一聲鐘（資料突變）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1810,
      100,
      140,
      40.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      682,
      309,
      164,
      36
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jump 手動",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      600,
      300,
      80,
      22
     ],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      600,
      330,
      58,
      22
     ],
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      265,
      24,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      850,
      314,
      24,
      24
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "回來\n全部靜下，鐘後說一句",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1960,
      100,
      140,
      40.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      882,
      309,
      164,
      36
     ],
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 手動",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      300,
      80,
      22
     ],
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      700,
      330,
      58,
      22
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      800,
      265,
      24,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1050,
      314,
      24,
      24
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "下一個主題\n立刻換主題、重新一輪",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2110,
      100,
      140,
      40.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1082,
      309,
      164,
      36
     ],
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "nexttheme",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      800,
      300,
      80,
      22
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      800,
      330,
      58,
      22
     ],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_thememenu",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      930,
      265,
      96,
      22
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "01",
      "熟成的時機",
      ",",
      "02",
      "泡泡、氣味與眼睛",
      ",",
      "03",
      "溫度、季節與時間",
      ",",
      "04",
      "手的味道與經驗",
      ",",
      "05",
      "味道每個人不一樣",
      ",",
      "06",
      "自動化、預測與控制",
      ",",
      "07",
      "鹽與材料",
      ",",
      "08A",
      "沒有冰箱的年代：井、地底與甕",
      ",",
      "08B",
      "泡菜冰箱與第二台冰箱",
      ",",
      "09",
      "異味、發霉，還能不能吃",
      ",",
      "10",
      "母親的味道與傳承、記憶",
      ",",
      "11",
      "一起醃冬季泡菜（김장）",
      ",",
      "12",
      "熟過頭的泡菜怎麼吃",
      ",",
      "13",
      "市售泡菜與工廠化、標準",
      ",",
      "14",
      "失敗與疑問",
      ",",
      "15A",
      "菌種與發酵階段",
      ",",
      "15B",
      "培養、測量與看不見的變化",
      ",",
      "16",
      "研究者看模型與預測"
     ],
     "patching_rect": [
      930,
      295,
      200,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      352,
      330,
      22
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend themeset",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      930,
      325,
      109,
      22
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      930,
      355,
      58,
      22
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "跳到主題",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      267,
      80,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      986,
      353,
      80,
      20
     ],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1150,
      296,
      56,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      390,
      56,
      22
     ],
     "minimum": 0.2,
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_cycle",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1150,
      268,
      90,
      22
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend thememinutes",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1150,
      324,
      134,
      22
     ],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1150,
      352,
      58,
      22
     ],
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "一輪長度（分鐘）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      297,
      120,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      710,
      391,
      130,
      20
     ],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1335,
      296,
      56,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      108,
      602,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 0.0,
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_volume",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1335,
      268,
      96,
      22
     ],
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend savevolume",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1335,
      324,
      121,
      22
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1335,
      352,
      58,
      22
     ],
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "音量 dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1395,
      297,
      64,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      168,
      603,
      130,
      20
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1500,
      265,
      24,
      24
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      336,
      636,
      24,
      24
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend rec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1500,
      300,
      77,
      22
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1500,
      330,
      58,
      22
     ],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "錄音（平常不打叉，存到 主控/錄音/）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1530,
      262,
      360,
      22
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      364,
      638,
      246,
      20
     ],
     "varname": "cl_rec_label",
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1920,
      268,
      24,
      24
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1070,
      389,
      24,
      24
     ],
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_style",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1920,
      240,
      90,
      22
     ],
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend style",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1920,
      300,
      90,
      22
     ],
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1920,
      330,
      58,
      22
     ],
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "新做法 v1.14（按掉＝v1.13）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1950,
      270,
      200,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1098,
      391,
      176,
      20
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "②b 資料來源與模擬資料：選「模擬資料」時，指揮自己播放事先算好的一週（主控/模擬資料/，不必跑 Python）。選單與數字送 datasource、sim … 到 s cl_ctl；啟動時由指揮填選單、顯示數值（r cl_ui_…）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      405,
      1560,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "本機控制",
      ",",
      "模擬資料"
     ],
     "patching_rect": [
      20,
      463,
      160,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1348,
      80,
      200,
      22
     ],
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "demo"
     ],
     "patching_rect": [
      200,
      463,
      220,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1348,
      108,
      260,
      22
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      440,
      463,
      50,
      22
     ],
     "minimum": 1,
     "maximum": 8,
     "presentation": 1,
     "presentation_rect": [
      1348,
      136,
      40,
      22
     ],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      560,
      463,
      50,
      22
     ],
     "minimum": 0,
     "maximum": 23,
     "presentation": 1,
     "presentation_rect": [
      1412,
      136,
      40,
      22
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      675,
      463,
      50,
      22
     ],
     "minimum": 0,
     "maximum": 59,
     "presentation": 1,
     "presentation_rect": [
      1476,
      136,
      40,
      22
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "×1",
      "真實速度",
      ",",
      "×10（1",
      "小時＝6",
      "分鐘）",
      ",",
      "×60（1",
      "小時＝1",
      "分鐘）",
      ",",
      "×360（1",
      "天＝4",
      "分鐘）",
      ",",
      "×2016（一週＝5",
      "分鐘）"
     ],
     "patching_rect": [
      790,
      463,
      210,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1348,
      164,
      260,
      22
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_datasource",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      435,
      121,
      22
     ],
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend datasource",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      491,
      121,
      22
     ],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      519,
      58,
      22
     ],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_simscenario",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      200,
      435,
      128,
      22
     ],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sim scenario",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      200,
      491,
      134,
      22
     ],
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      200,
      519,
      58,
      22
     ],
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_simday",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      440,
      435,
      96,
      22
     ],
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sim day",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      440,
      491,
      102,
      22
     ],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      440,
      519,
      58,
      22
     ],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_simhh",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560,
      435,
      90,
      22
     ],
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sim hh",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560,
      491,
      96,
      22
     ],
     "id": "obj-94"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      560,
      519,
      58,
      22
     ],
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_simmm",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      435,
      90,
      22
     ],
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sim mm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      491,
      96,
      22
     ],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      675,
      519,
      58,
      22
     ],
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_simspeed",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790,
      435,
      109,
      22
     ],
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sim speedmenu",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790,
      491,
      140,
      22
     ],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      790,
      519,
      58,
      22
     ],
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "播放",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1020,
      463,
      75,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1348,
      194,
      72,
      26
     ],
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "sim play",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      491,
      72,
      22
     ],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1020,
      519,
      58,
      22
     ],
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "暫停",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1105,
      463,
      75,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1426,
      194,
      72,
      26
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "sim pause",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1105,
      491,
      79,
      22
     ],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1105,
      519,
      58,
      22
     ],
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "回起點",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1190,
      463,
      75,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1504,
      194,
      84,
      26
     ],
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "sim rewind",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1190,
      491,
      86,
      22
     ],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1190,
      519,
      58,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cl_status.js",
     "jsarguments": [
      "資料來源",
      "播放",
      "播到",
      "下一個事件"
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "border": 0,
     "patching_rect": [
      1290,
      463,
      310,
      104
     ],
     "presentation": 1,
     "presentation_rect": [
      1280,
      228,
      540,
      104
     ],
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_simview",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1290,
      435,
      84,
      22
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "面板上的字（右上一區）→",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      575,
      162,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "資料來源",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      192,
      575,
      68,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      81,
      64,
      20
     ],
     "id": "obj-114"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "情境",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      270,
      575,
      43,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      109,
      64,
      20
     ],
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "起點：第",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      323,
      575,
      68,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      137,
      64,
      20
     ],
     "id": "obj-116"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "天",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      401,
      575,
      30,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1390,
      137,
      20,
      20
     ],
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "時",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      441,
      575,
      30,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1454,
      137,
      20,
      20
     ],
     "id": "obj-118"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "分",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      481,
      575,
      30,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1518,
      137,
      20,
      20
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "（第 1 天 10:00 是開缸那一刻）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      521,
      575,
      206,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1542,
      137,
      278,
      20
     ],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "播放速度",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      737,
      575,
      68,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      165,
      64,
      20
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "按「播放」會切到模擬資料",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      815,
      575,
      168,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1596,
      197,
      224,
      20
     ],
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 模擬資料：選一個時間點來聽（不必跑 Python）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      993,
      575,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      52,
      540,
      20
     ],
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "效果：回聲（ping-pong delay）、反向（reverse）、拉長並移動（time stretch）。每個數字送 fx <名稱> <值> 給指揮；啟動時由指揮把 FX 的值顯示在這裡（r cl_ui_fx_…）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      605,
      1300,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-124"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "④ 效果（平常不用動）：多常出現 0 到 1，越破碎越常出現\n音量＝效果聲相對原聲；改動是臨時的，重開回到預設",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1180,
      757,
      440,
      40
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      650,
      500,
      600,
      34
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      635,
      90,
      22
     ],
     "id": "obj-126"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      663,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      540,
      22,
      22
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "效果總開關",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      50,
      664,
      120,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      678,
      542,
      90,
      20
     ],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx on",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      691,
      90,
      22
     ],
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      719,
      58,
      22
     ],
     "id": "obj-130"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoProb",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      635,
      128,
      22
     ],
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      210,
      663,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "presentation": 1,
     "presentation_rect": [
      650,
      592,
      50,
      22
     ],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "多常出現",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      270,
      664,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      704,
      593,
      96,
      20
     ],
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoProb",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      691,
      128,
      22
     ],
     "id": "obj-134"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      210,
      719,
      58,
      22
     ],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoWet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      635,
      121,
      22
     ],
     "id": "obj-136"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      400,
      663,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.5,
     "presentation": 1,
     "presentation_rect": [
      650,
      616,
      50,
      22
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "音量",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      460,
      664,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      704,
      617,
      96,
      20
     ],
     "id": "obj-138"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoWet",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      691,
      121,
      22
     ],
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      400,
      719,
      58,
      22
     ],
     "id": "obj-140"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoCount",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      590,
      635,
      134,
      22
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      590,
      663,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 6.0,
     "presentation": 1,
     "presentation_rect": [
      650,
      640,
      50,
      22
     ],
     "id": "obj-142"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "重複幾次",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      650,
      664,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      704,
      641,
      96,
      20
     ],
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoCount",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      590,
      691,
      134,
      22
     ],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      590,
      719,
      58,
      22
     ],
     "id": "obj-145"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoTime",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780,
      635,
      128,
      22
     ],
     "id": "obj-146"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      780,
      663,
      56,
      22
     ],
     "minimum": 60.0,
     "maximum": 2000.0,
     "presentation": 1,
     "presentation_rect": [
      802,
      592,
      50,
      22
     ],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "間隔 ms",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      664,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      856,
      593,
      96,
      20
     ],
     "id": "obj-148"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoTime",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780,
      691,
      128,
      22
     ],
     "id": "obj-149"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      780,
      719,
      58,
      22
     ],
     "id": "obj-150"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoDecay",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      970,
      635,
      134,
      22
     ],
     "id": "obj-151"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      970,
      663,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 0.95,
     "presentation": 1,
     "presentation_rect": [
      802,
      616,
      50,
      22
     ],
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "每次變小（倍）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1030,
      664,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      856,
      617,
      96,
      20
     ],
     "id": "obj-153"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoDecay",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      970,
      691,
      134,
      22
     ],
     "id": "obj-154"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      970,
      719,
      58,
      22
     ],
     "id": "obj-155"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_echoRev",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      750,
      121,
      22
     ],
     "id": "obj-156"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      778,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "presentation": 1,
     "presentation_rect": [
      802,
      640,
      50,
      22
     ],
     "id": "obj-157"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "其中倒著播",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      856,
      641,
      96,
      20
     ],
     "id": "obj-158"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx echoRev",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      806,
      121,
      22
     ],
     "id": "obj-159"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      834,
      58,
      22
     ],
     "id": "obj-160"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_revProb",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      750,
      121,
      22
     ],
     "id": "obj-161"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      210,
      778,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "presentation": 1,
     "presentation_rect": [
      954,
      592,
      50,
      22
     ],
     "id": "obj-162"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "多常出現",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      270,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1008,
      593,
      96,
      20
     ],
     "id": "obj-163"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx revProb",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      806,
      121,
      22
     ],
     "id": "obj-164"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      210,
      834,
      58,
      22
     ],
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_revSend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      750,
      121,
      22
     ],
     "id": "obj-166"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      400,
      778,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 2.0,
     "presentation": 1,
     "presentation_rect": [
      954,
      616,
      50,
      22
     ],
     "id": "obj-167"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "殘響量（全部）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      460,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1008,
      617,
      96,
      20
     ],
     "id": "obj-168"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx revSend",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      806,
      121,
      22
     ],
     "id": "obj-169"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      400,
      834,
      58,
      22
     ],
     "id": "obj-170"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_stretchProb",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      590,
      750,
      147,
      22
     ],
     "id": "obj-171"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      590,
      778,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "presentation": 1,
     "presentation_rect": [
      1106,
      592,
      50,
      22
     ],
     "id": "obj-172"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "多常出現",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      650,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1160,
      593,
      96,
      20
     ],
     "id": "obj-173"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx stretchProb",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      590,
      806,
      147,
      22
     ],
     "id": "obj-174"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      590,
      834,
      58,
      22
     ],
     "id": "obj-175"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_stretchWet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780,
      750,
      140,
      22
     ],
     "id": "obj-176"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      780,
      778,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.5,
     "presentation": 1,
     "presentation_rect": [
      1106,
      616,
      50,
      22
     ],
     "id": "obj-177"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "音量",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1160,
      617,
      96,
      20
     ],
     "id": "obj-178"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx stretchWet",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780,
      806,
      140,
      22
     ],
     "id": "obj-179"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      780,
      834,
      58,
      22
     ],
     "id": "obj-180"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_fx_stretchX",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      970,
      750,
      128,
      22
     ],
     "id": "obj-181"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      970,
      778,
      56,
      22
     ],
     "minimum": 1.5,
     "maximum": 6.0,
     "presentation": 1,
     "presentation_rect": [
      1106,
      640,
      50,
      22
     ],
     "id": "obj-182"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "拉長幾倍",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1030,
      779,
      125,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1160,
      641,
      96,
      20
     ],
     "id": "obj-183"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fx stretchX",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      970,
      806,
      128,
      22
     ],
     "id": "obj-184"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      970,
      834,
      58,
      22
     ],
     "id": "obj-185"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽回聲",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1180,
      663,
      90,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      775,
      539,
      88,
      24
     ],
     "id": "obj-186"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "fxdemo echo",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1180,
      695,
      110,
      22
     ],
     "id": "obj-187"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1180,
      725,
      58,
      22
     ],
     "id": "obj-188"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽反向",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1330,
      663,
      90,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      870,
      539,
      88,
      24
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "fxdemo reverse",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1330,
      695,
      110,
      22
     ],
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1330,
      725,
      58,
      22
     ],
     "id": "obj-191"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽拉長",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1480,
      663,
      90,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      965,
      539,
      88,
      24
     ],
     "id": "obj-192"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "fxdemo stretch",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1480,
      695,
      110,
      22
     ],
     "id": "obj-193"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1480,
      725,
      58,
      22
     ],
     "id": "obj-194"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "三個時期（2026-11-17 概念影片的三段對比）：切到手動，破碎度 0.08、0.5、0.95；「聽資料」回到資料",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2270,
      304,
      640,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-195"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "接近預測",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2270,
      330,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      938,
      234,
      76,
      24
     ],
     "id": "obj-196"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "period 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2270,
      364,
      70,
      22
     ],
     "id": "obj-197"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2270,
      394,
      58,
      22
     ],
     "id": "obj-198"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "逐漸偏離",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2390,
      330,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1022,
      234,
      76,
      24
     ],
     "id": "obj-199"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "period 2",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2390,
      364,
      70,
      22
     ],
     "id": "obj-200"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2390,
      394,
      58,
      22
     ],
     "id": "obj-201"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "偏離很遠",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2510,
      330,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1106,
      234,
      76,
      24
     ],
     "id": "obj-202"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "period 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2510,
      364,
      70,
      22
     ],
     "id": "obj-203"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2510,
      394,
      58,
      22
     ],
     "id": "obj-204"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "聽資料",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2630,
      330,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1190,
      234,
      76,
      24
     ],
     "id": "obj-205"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "source 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2630,
      364,
      70,
      22
     ],
     "id": "obj-206"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2630,
      394,
      58,
      22
     ],
     "id": "obj-207"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "重組的話語（Dicy2 預先排序）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2270,
      84,
      220,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1635,
      462,
      220,
      20
     ],
     "fontface": 1,
     "id": "obj-208"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_amount",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2270,
      110,
      128,
      22
     ],
     "id": "obj-209"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2270,
      138,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 2.0,
     "mousefilter": 1,
     "presentation": 1,
     "presentation_rect": [
      1635,
      484,
      50,
      22
     ],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "多常出現（0 不播，1 預設）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2332,
      139,
      185,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1689,
      485,
      211,
      20
     ],
     "id": "obj-211"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy amount",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2270,
      166,
      128,
      22
     ],
     "id": "obj-212"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2270,
      194,
      58,
      22
     ],
     "id": "obj-213"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_fx",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3520,
      110,
      102,
      22
     ],
     "id": "obj-214"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      3520,
      138,
      56,
      22
     ],
     "minimum": 0.0,
     "maximum": 2.0,
     "mousefilter": 1,
     "presentation": 1,
     "presentation_rect": [
      1635,
      508,
      50,
      22
     ],
     "id": "obj-215"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "效果量（0 不加，1 預設，最多 2）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3582,
      139,
      240,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1689,
      509,
      211,
      20
     ],
     "id": "obj-216"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy fx",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3520,
      166,
      102,
      22
     ],
     "id": "obj-217"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3520,
      194,
      58,
      22
     ],
     "id": "obj-218"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_flow",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3830,
      110,
      115,
      22
     ],
     "id": "obj-219"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3830,
      138,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1635,
      532,
      22,
      22
     ],
     "id": "obj-220"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "連續",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3858,
      140,
      70,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1659,
      533,
      30,
      20
     ],
     "id": "obj-221"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy flow",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3830,
      166,
      115,
      22
     ],
     "id": "obj-222"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3830,
      194,
      58,
      22
     ],
     "id": "obj-223"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_stack",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2520,
      110,
      121,
      22
     ],
     "id": "obj-224"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2520,
      138,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1691,
      532,
      22,
      22
     ],
     "id": "obj-225"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "疊層",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2548,
      140,
      70,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1715,
      533,
      30,
      20
     ],
     "id": "obj-226"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy stack",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2520,
      166,
      121,
      22
     ],
     "id": "obj-227"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2520,
      194,
      58,
      22
     ],
     "id": "obj-228"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_clear",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2690,
      110,
      121,
      22
     ],
     "id": "obj-229"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2690,
      138,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1747,
      532,
      22,
      22
     ],
     "id": "obj-230"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "放清楚",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2718,
      140,
      70,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1771,
      533,
      44,
      20
     ],
     "id": "obj-231"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy clear",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2690,
      166,
      121,
      22
     ],
     "id": "obj-232"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2690,
      194,
      58,
      22
     ],
     "id": "obj-233"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ui_dicy_female",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      4000,
      110,
      128,
      22
     ],
     "id": "obj-234"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      4000,
      138,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1817,
      532,
      22,
      22
     ],
     "id": "obj-235"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "女聲優先",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      4028,
      140,
      70,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1841,
      533,
      58,
      20
     ],
     "id": "obj-236"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dicy female",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      4000,
      166,
      128,
      22
     ],
     "id": "obj-237"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4000,
      194,
      58,
      22
     ],
     "id": "obj-238"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽1",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2870,
      110,
      44,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1635,
      556,
      43,
      24
     ],
     "id": "obj-239"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "dicydemo 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2870,
      144,
      80,
      22
     ],
     "id": "obj-240"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2870,
      174,
      58,
      22
     ],
     "id": "obj-241"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽3",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2980,
      110,
      44,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1680,
      556,
      43,
      24
     ],
     "id": "obj-242"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "dicydemo 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2980,
      144,
      80,
      22
     ],
     "id": "obj-243"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2980,
      174,
      58,
      22
     ],
     "id": "obj-244"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "試聽5",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      3090,
      110,
      44,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1725,
      556,
      43,
      24
     ],
     "id": "obj-245"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "dicydemo 5",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3090,
      144,
      80,
      22
     ],
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_ctl",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3090,
      174,
      58,
      22
     ],
     "id": "obj-247"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "照現在的播法播一段",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2870,
      84,
      240,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1774,
      559,
      126,
      20
     ],
     "id": "obj-248"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cl_status.js",
     "jsarguments": [
      44,
      "重組"
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "border": 0,
     "patching_rect": [
      3220,
      140,
      265,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1635,
      582,
      265,
      22
     ],
     "id": "obj-249"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_dicyview",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3220,
      110,
      90,
      22
     ],
     "id": "obj-250"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cl_status.js",
     "jsarguments": [
      "最近 10 秒"
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "border": 0,
     "patching_rect": [
      1600,
      635,
      300,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      650,
      668,
      600,
      24
     ],
     "id": "obj-251"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_fxview",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1600,
      605,
      77,
      22
     ],
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "← 挑一句話試聽一次",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1180,
      635,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1062,
      542,
      188,
      20
     ],
     "id": "obj-253"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "回聲：句尾在其他喇叭重複",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1180,
      799,
      440,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      650,
      570,
      300,
      20
     ],
     "id": "obj-254"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "反向：整段倒著播",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1180,
      823,
      440,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      954,
      570,
      150,
      20
     ],
     "id": "obj-255"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "拉長：變慢、移到別顆",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1180,
      847,
      440,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1106,
      570,
      150,
      20
     ],
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "③ 規則（指揮）：所有規則、時間、選檔都在 cl_conductor.js。出口 1 → 質地聲部；出口 2 → 前景聲部；出口 3 → 拉長聲部；出口 4 → Dicy2 重組聲部；出口 5 → 畫面；出口 6 → 紀錄。\n基底、混音、錄音、主題選單、空間顯示由 js 直接送 cl_bed_…、cl_gate、cl_master、cl_volume、cl_record、cl_rec_…、cl_thememenu、cl_viz（不用接線）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      50,
      870,
      1400,
      40.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-257"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_ctl",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      920,
      60,
      22
     ],
     "id": "obj-258"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "v8 cl_conductor.js",
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      20,
      950,
      1000,
      22
     ],
     "id": "obj-259"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cl_status.js",
     "numinlets": 1,
     "numoutlets": 0,
     "border": 0,
     "patching_rect": [
      810.4,
      1030,
      560,
      104
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      100,
      600,
      104
     ],
     "id": "obj-260"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "spigot",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1368.0,
      995,
      60,
      22
     ],
     "id": "obj-263"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1416.0,
      965,
      24,
      24
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1090,
      426,
      24,
      24
     ],
     "id": "obj-264"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_printlog",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1416.0,
      935,
      90,
      22
     ],
     "id": "obj-265"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "print 主控",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1438.0,
      1025,
      80,
      22
     ],
     "id": "obj-266"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "紀錄印到 Max 視窗（平常關）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1458.0,
      967,
      200,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1118,
      428,
      150,
      20
     ],
     "id": "obj-267"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "事件紀錄可接 print 查看。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1700,
      935,
      300,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-268"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "← 狀態顯示（cl_status.js）：面板最上面那四行",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1385,
      1070,
      320,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-269"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "④ 聲源：每個聲音依指揮給的分層名稱送到該層匯流排（雙擊打開看裡面）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      640,
      1155,
      700,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-270"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "質地 64 聲部：話語片段、氣泡、身體聲｜前景 24 聲部：浮出的句子、事件、呼吸（不被氣泡擠掉）｜拉長 8 聲部：放慢但音高不變的那一份（cl_stretch）\n重組 16 聲部：Dicy2 重組（v1.8）｜回聲與反向用質地或前景聲部播（同一層）｜基底、殘響也是聲源｜空間顯示只看不出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1360,
      1185,
      900,
      40
     ],
     "fontsize": 12,
     "id": "obj-271"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "poly~ cl_voice 64 @steal 1",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1185,
      190,
      22
     ],
     "id": "obj-272"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "poly~ cl_voice 24 @steal 1",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      217.6,
      1185,
      190,
      22
     ],
     "id": "obj-273"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "poly~ cl_stretch 8 @steal 1",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      415.2,
      1185,
      190,
      22
     ],
     "id": "obj-274"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "poly~ cl_voice 16 @steal 1",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      612.8,
      1185,
      190,
      22
     ],
     "id": "obj-275"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 基底",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      820,
      1185,
      90,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       150,
       150,
       1080,
       1000
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "基底：四個長檔一直循環，每個檔一列。左欄：讀檔、音量；右邊：四個 groove~ 從不同位置開始（四顆喇叭內容不同）→ send~ L_beds_1–4。\n指揮直接送 cl_bed_<名稱>_load（讀檔）、cl_bed_<名稱>_play（四個起點 ms）、cl_bed_<名稱>_gain（音量 時間）。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1060,
          40.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "1. 水下基底",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          70,
          700,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_base_load",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          98,
          175,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend replace",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          128,
          110,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "buffer~ bed_base",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          158,
          150,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_base_gain",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          198,
          175,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          228,
          50,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ bedg_base",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          258,
          130,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_base_play",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          220,
          98,
          175,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "unpack 0. 0. 0. 0.",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          220,
          128,
          612,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          280,
          158,
          56,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_base 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          220,
          188,
          190,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_base",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          270,
          218,
          130,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          248,
          40,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          220,
          278,
          100,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          480,
          158,
          56,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_base 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          420,
          188,
          190,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_base",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          470,
          218,
          130,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          248,
          40,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          278,
          100,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          158,
          56,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_base 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          620,
          188,
          190,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_base",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          670,
          218,
          130,
          22
         ],
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          248,
          40,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          278,
          100,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          880,
          158,
          56,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_base 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          820,
          188,
          190,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_base",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          870,
          218,
          130,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          248,
          40,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          820,
          278,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "2. 發酵底聲",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          340,
          700,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_ferment_load",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          368,
          175,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend replace",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          398,
          110,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "buffer~ bed_ferment",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          428,
          150,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_ferment_gain",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          468,
          175,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          498,
          50,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ bedg_ferment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          528,
          130,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_ferment_play",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          220,
          368,
          175,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "unpack 0. 0. 0. 0.",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          220,
          398,
          612,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          280,
          428,
          56,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_ferment 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          220,
          458,
          191,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_ferment",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          270,
          488,
          140,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          518,
          40,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          220,
          548,
          100,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          480,
          428,
          56,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_ferment 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          420,
          458,
          191,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_ferment",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          470,
          488,
          140,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          518,
          40,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          548,
          100,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          428,
          56,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_ferment 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          620,
          458,
          191,
          22
         ],
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_ferment",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          670,
          488,
          140,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          518,
          40,
          22
         ],
         "id": "obj-53"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          548,
          100,
          22
         ],
         "id": "obj-54"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          880,
          428,
          56,
          22
         ],
         "id": "obj-55"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_ferment 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          820,
          458,
          191,
          22
         ],
         "id": "obj-56"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_ferment",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          870,
          488,
          140,
          22
         ],
         "id": "obj-57"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          518,
          40,
          22
         ],
         "id": "obj-58"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          820,
          548,
          100,
          22
         ],
         "id": "obj-59"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "3. 胎音，只留 500 Hz 以下",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          610,
          700,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-60"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_womb_load",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          638,
          175,
          22
         ],
         "id": "obj-61"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend replace",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          668,
          110,
          22
         ],
         "id": "obj-62"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "buffer~ bed_womb",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          698,
          150,
          22
         ],
         "id": "obj-63"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_womb_gain",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          738,
          175,
          22
         ],
         "id": "obj-64"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          768,
          50,
          22
         ],
         "id": "obj-65"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ bedg_womb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          798,
          130,
          22
         ],
         "id": "obj-66"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_womb_play",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          220,
          638,
          175,
          22
         ],
         "id": "obj-67"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "unpack 0. 0. 0. 0.",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          220,
          668,
          612,
          22
         ],
         "id": "obj-68"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          280,
          698,
          56,
          22
         ],
         "id": "obj-69"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_womb 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          220,
          728,
          190,
          22
         ],
         "id": "obj-70"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          758,
          90,
          22
         ],
         "id": "obj-71"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_womb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          270,
          788,
          130,
          22
         ],
         "id": "obj-72"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          818,
          40,
          22
         ],
         "id": "obj-73"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          220,
          848,
          100,
          22
         ],
         "id": "obj-74"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          480,
          698,
          56,
          22
         ],
         "id": "obj-75"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_womb 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          420,
          728,
          190,
          22
         ],
         "id": "obj-76"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          758,
          90,
          22
         ],
         "id": "obj-77"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_womb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          470,
          788,
          130,
          22
         ],
         "id": "obj-78"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          818,
          40,
          22
         ],
         "id": "obj-79"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          848,
          100,
          22
         ],
         "id": "obj-80"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          698,
          56,
          22
         ],
         "id": "obj-81"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_womb 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          620,
          728,
          190,
          22
         ],
         "id": "obj-82"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          758,
          90,
          22
         ],
         "id": "obj-83"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_womb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          670,
          788,
          130,
          22
         ],
         "id": "obj-84"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          818,
          40,
          22
         ],
         "id": "obj-85"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          848,
          100,
          22
         ],
         "id": "obj-86"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          880,
          698,
          56,
          22
         ],
         "id": "obj-87"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_womb 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          820,
          728,
          190,
          22
         ],
         "id": "obj-88"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          758,
          90,
          22
         ],
         "id": "obj-89"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_womb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          870,
          788,
          130,
          22
         ],
         "id": "obj-90"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          818,
          40,
          22
         ],
         "id": "obj-91"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          820,
          848,
          100,
          22
         ],
         "id": "obj-92"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "4. 呼吸磁帶（聲徜實驗的 Dicy2 Memory），只留 2500 Hz 以下",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          880,
          700,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-93"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_breath_load",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          908,
          175,
          22
         ],
         "id": "obj-94"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend replace",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          938,
          110,
          22
         ],
         "id": "obj-95"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "buffer~ bed_breath",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          968,
          150,
          22
         ],
         "id": "obj-96"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_breath_gain",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          1008,
          175,
          22
         ],
         "id": "obj-97"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          1038,
          50,
          22
         ],
         "id": "obj-98"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ bedg_breath",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          1068,
          130,
          22
         ],
         "id": "obj-99"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_bed_breath_play",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          220,
          908,
          175,
          22
         ],
         "id": "obj-100"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "unpack 0. 0. 0. 0.",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          220,
          938,
          612,
          22
         ],
         "id": "obj-101"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          280,
          968,
          56,
          22
         ],
         "id": "obj-102"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_breath 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          220,
          998,
          190,
          22
         ],
         "id": "obj-103"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 2500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          1028,
          96,
          22
         ],
         "id": "obj-104"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          270,
          1058,
          134,
          22
         ],
         "id": "obj-105"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          1088,
          40,
          22
         ],
         "id": "obj-106"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          220,
          1118,
          100,
          22
         ],
         "id": "obj-107"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          480,
          968,
          56,
          22
         ],
         "id": "obj-108"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_breath 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          420,
          998,
          190,
          22
         ],
         "id": "obj-109"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 2500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          1028,
          96,
          22
         ],
         "id": "obj-110"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          470,
          1058,
          134,
          22
         ],
         "id": "obj-111"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          1088,
          40,
          22
         ],
         "id": "obj-112"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          1118,
          100,
          22
         ],
         "id": "obj-113"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          968,
          56,
          22
         ],
         "id": "obj-114"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_breath 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          620,
          998,
          190,
          22
         ],
         "id": "obj-115"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 2500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          1028,
          96,
          22
         ],
         "id": "obj-116"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          670,
          1058,
          134,
          22
         ],
         "id": "obj-117"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          1088,
          40,
          22
         ],
         "id": "obj-118"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          1118,
          100,
          22
         ],
         "id": "obj-119"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sig~ 1.",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          880,
          968,
          56,
          22
         ],
         "id": "obj-120"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "groove~ bed_breath 1 @loop 1",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          820,
          998,
          190,
          22
         ],
         "id": "obj-121"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 2500 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          1028,
          96,
          22
         ],
         "id": "obj-122"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ bedg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          870,
          1058,
          134,
          22
         ],
         "id": "obj-123"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          820,
          1088,
          40,
          22
         ],
         "id": "obj-124"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_beds_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          820,
          1118,
          100,
          22
         ],
         "id": "obj-125"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_src_beds",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          880,
          70,
          121,
          22
         ],
         "id": "obj-126"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          880,
          100,
          77,
          22
         ],
         "id": "obj-127"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          1
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          2
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-24",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          3
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-32",
          0
         ],
         "destination": [
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-38",
          0
         ],
         "destination": [
          "obj-39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          1
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-47",
          0
         ],
         "destination": [
          "obj-48",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          2
         ],
         "destination": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-50",
          0
         ],
         "destination": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-51",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-53",
          0
         ],
         "destination": [
          "obj-54",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          3
         ],
         "destination": [
          "obj-56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-55",
          0
         ],
         "destination": [
          "obj-56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-56",
          0
         ],
         "destination": [
          "obj-58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-57",
          0
         ],
         "destination": [
          "obj-58",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-58",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          0
         ],
         "destination": [
          "obj-62",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-62",
          0
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-64",
          0
         ],
         "destination": [
          "obj-65",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          0
         ],
         "destination": [
          "obj-66",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-67",
          0
         ],
         "destination": [
          "obj-68",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          0
         ],
         "destination": [
          "obj-70",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-69",
          0
         ],
         "destination": [
          "obj-70",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-70",
          0
         ],
         "destination": [
          "obj-71",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-71",
          0
         ],
         "destination": [
          "obj-73",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-72",
          0
         ],
         "destination": [
          "obj-73",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-73",
          0
         ],
         "destination": [
          "obj-74",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          1
         ],
         "destination": [
          "obj-76",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-75",
          0
         ],
         "destination": [
          "obj-76",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-76",
          0
         ],
         "destination": [
          "obj-77",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-77",
          0
         ],
         "destination": [
          "obj-79",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-78",
          0
         ],
         "destination": [
          "obj-79",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-79",
          0
         ],
         "destination": [
          "obj-80",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          2
         ],
         "destination": [
          "obj-82",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-81",
          0
         ],
         "destination": [
          "obj-82",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-82",
          0
         ],
         "destination": [
          "obj-83",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-83",
          0
         ],
         "destination": [
          "obj-85",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-84",
          0
         ],
         "destination": [
          "obj-85",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-85",
          0
         ],
         "destination": [
          "obj-86",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          3
         ],
         "destination": [
          "obj-88",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-87",
          0
         ],
         "destination": [
          "obj-88",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-88",
          0
         ],
         "destination": [
          "obj-89",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-89",
          0
         ],
         "destination": [
          "obj-91",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-90",
          0
         ],
         "destination": [
          "obj-91",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-91",
          0
         ],
         "destination": [
          "obj-92",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-94",
          0
         ],
         "destination": [
          "obj-95",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-95",
          0
         ],
         "destination": [
          "obj-96",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-97",
          0
         ],
         "destination": [
          "obj-98",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-98",
          0
         ],
         "destination": [
          "obj-99",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-100",
          0
         ],
         "destination": [
          "obj-101",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-101",
          0
         ],
         "destination": [
          "obj-103",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-102",
          0
         ],
         "destination": [
          "obj-103",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-103",
          0
         ],
         "destination": [
          "obj-104",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-104",
          0
         ],
         "destination": [
          "obj-106",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-105",
          0
         ],
         "destination": [
          "obj-106",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-106",
          0
         ],
         "destination": [
          "obj-107",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-101",
          1
         ],
         "destination": [
          "obj-109",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-108",
          0
         ],
         "destination": [
          "obj-109",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-109",
          0
         ],
         "destination": [
          "obj-110",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-110",
          0
         ],
         "destination": [
          "obj-112",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-111",
          0
         ],
         "destination": [
          "obj-112",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-112",
          0
         ],
         "destination": [
          "obj-113",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-101",
          2
         ],
         "destination": [
          "obj-115",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-114",
          0
         ],
         "destination": [
          "obj-115",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-115",
          0
         ],
         "destination": [
          "obj-116",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-116",
          0
         ],
         "destination": [
          "obj-118",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-117",
          0
         ],
         "destination": [
          "obj-118",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-118",
          0
         ],
         "destination": [
          "obj-119",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-101",
          3
         ],
         "destination": [
          "obj-121",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-120",
          0
         ],
         "destination": [
          "obj-121",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-121",
          0
         ],
         "destination": [
          "obj-122",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-122",
          0
         ],
         "destination": [
          "obj-124",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-123",
          0
         ],
         "destination": [
          "obj-124",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-124",
          0
         ],
         "destination": [
          "obj-125",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-126",
          0
         ],
         "destination": [
          "obj-127",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-276"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 水下殘響",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      920,
      1185,
      110,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       200,
       200,
       880,
       520
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "水下殘響：各聲部依殘響量送進來（send~ clrev）→ 四個延遲（tapout~）各自低通 → send~ L_reverb_1–4（「水下殘響」通道條）。\n回授：四個延遲相加（右側）× 0.12 → 低通 → 回到開頭。回授調大殘響變長，超過 0.2 會失控。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          820,
          40.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ clrev",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          70,
          110,
          22
         ],
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0fbin",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          140,
          70,
          102,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "+~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          100,
          40,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "tapin~ 3000",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          130,
          90,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "tapout~ 53 89 131 197",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal"
         ],
         "patching_rect": [
          20,
          165,
          612,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 700 0.2",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          205,
          110,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.6",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          60,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_reverb_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          265,
          110,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0fb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          140,
          205,
          71,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 700 0.2",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          205,
          110,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.6",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          220,
          235,
          60,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_reverb_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          220,
          265,
          110,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0fb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          340,
          205,
          71,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 700 0.2",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          205,
          110,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.6",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          420,
          235,
          60,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_reverb_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          265,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0fb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          540,
          205,
          71,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 700 0.2",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          205,
          110,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.6",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          620,
          235,
          60,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ L_reverb_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          265,
          110,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0fb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          740,
          205,
          71,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "回授",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          790,
          70,
          60,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0fb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          70,
          100,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.12",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          100,
          70,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "lores~ 1200 0.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          680,
          130,
          110,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0fbin",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          680,
          160,
          90,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_src_reverb",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          320,
          134,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          350,
          77,
          22
         ],
         "id": "obj-29"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          1
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          2
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          2
         ],
         "destination": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          3
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-21",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          3
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-277"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 空間顯示",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1040,
      1185,
      110,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       140,
       120,
       760,
       600
      ],
      "openinpresentation": 1,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "空間顯示：從上方看四顆喇叭之間的聲音。畫面由 cl_spaceview.js 畫（顏色、大小在那支 js 最上面改）。\n左：指揮每播一個聲音就送 ev（r cl_viz）。右：四個聲道的音量（pre_1–4，面板音量之前）每 50 毫秒送一次 lev。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          720,
          40.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_viz",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          70,
          58,
          22
         ],
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "jsui",
         "filename": "cl_spaceview.js",
         "numinlets": 1,
         "numoutlets": 0,
         "border": 0,
         "patching_rect": [
          20,
          190,
          720,
          430
         ],
         "presentation": 1,
         "presentation_rect": [
          0,
          0,
          760,
          600
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          150,
          70,
          96,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          100,
          77,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend lev 1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          130,
          90,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_viz",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150,
          160,
          58,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          70,
          96,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          100,
          77,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend lev 2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          130,
          90,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_viz",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          300,
          160,
          58,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          450,
          70,
          96,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          450,
          100,
          77,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend lev 3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          450,
          130,
          90,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_viz",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          450,
          160,
          58,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          600,
          70,
          96,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          600,
          100,
          77,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend lev 4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          600,
          130,
          90,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_viz",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          600,
          160,
          58,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_space",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          760,
          70,
          102,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          760,
          100,
          77,
          22
         ],
         "id": "obj-21"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-21",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-278"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 感測",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1160,
      1185,
      90,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       1060,
       500,
       852,
       366
      ],
      "openinpresentation": 1,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "感測讀值：cl_sck.js 每 60 秒讀一次 Smart Citizen（v8 內建的 XMLHttpRequest，不靠 Python），cl_sensorview.js 畫成八格（內容照 2026-11-17 概念影片）。只顯示，不影響聲音。裝置編號、多久讀一次在 cl_sck.js 最上面。\n每一項另外送到 sck.temp、sck.hum、sck.pressure、sck.light、sck.noise、sck.tvoc、sck.eco2、sck.ph、sck.deviation（之後要接聲音，用 r 就收得到）。同一台 Max 不要同時開 Max_SmartCitizen 的 CultureLoop_SCK.maxpat：兩邊都會送 sck.*。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1100,
          76.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_sck",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          130,
          58,
          22
         ],
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "v8 cl_sck.js",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          190,
          460,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "jsui",
         "filename": "cl_sensorview.js",
         "numinlets": 1,
         "numoutlets": 0,
         "border": 0,
         "patching_rect": [
          20,
          250,
          420,
          170
         ],
         "presentation": 1,
         "presentation_rect": [
          0,
          0,
          850,
          330
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "textbutton",
         "text": "立刻讀一次",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          680,
          130,
          128,
          24
         ],
         "presentation": 1,
         "presentation_rect": [
          548,
          336,
          100,
          26
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "bang",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680,
          164,
          64,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_sck",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          680,
          198,
          58,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "textbutton",
         "text": "把這一筆設成基準",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          830,
          130,
          128,
          24
         ],
         "presentation": 1,
         "presentation_rect": [
          700,
          336,
          140,
          26
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "baseline",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          830,
          164,
          64,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_sck",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          830,
          198,
          58,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "只顯示，不影響聲音。重開程式後，基準改用重開後讀到的第一筆。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          440,
          520,
          22.0
         ],
         "fontsize": 12,
         "presentation": 1,
         "presentation_rect": [
          12,
          340,
          520,
          20
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_sense",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1000,
          130,
          102,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          1000,
          160,
          77,
          22
         ],
         "id": "obj-14"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-279"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⑤ 分層通道條（訊號 routing）：每一層一條，雙擊或按「開啟」打開；裡面有 FX 插槽、音量、靜音、分軌錄音",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1235,
      900,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-281"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "③ 分層混音（平常不用動）：可以單獨調某一層的音量，或把某一層關掉",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      940,
      1235,
      600,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      346,
      540,
      20
     ],
     "id": "obj-282"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "音量 dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      1265,
      80,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1465,
      368,
      60,
      20
     ],
     "id": "obj-283"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      1291,
      80,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1527,
      368,
      40,
      20
     ],
     "id": "obj-284"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      1317,
      80,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1575,
      368,
      40,
      20
     ],
     "id": "obj-285"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲：綠色打叉＝有聲音（開檔時全部打叉）\n按掉＝關掉這一層\n細節：打開這一層的通道條（FX 插槽）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      1343,
      280,
      60
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1635,
      392,
      265,
      60
     ],
     "id": "obj-286"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1800,
      1265,
      75,
      22
     ],
     "id": "obj-287"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_layers_on",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1800,
      1295,
      110,
      22
     ],
     "id": "obj-288"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_話語片段",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1265,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：話語片段（匯流排 L_speech_1 到 L_speech_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_speech。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixfg：前景，會讓其他層閃避）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_speech",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_speech",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_speech",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_speech_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_speech_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_speech_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_speech_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_話語片段",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：話語片段\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_speech",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              128,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_speech",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe speech",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_speech（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_speech",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          109,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-289"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "話語片段",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1353,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      391,
      180,
      20
     ],
     "id": "obj-290"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1295,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      390,
      56,
      22
     ],
     "id": "obj-291"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      1297,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-292"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      145,
      1295,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      390,
      50,
      22
     ],
     "id": "obj-293"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1265,
      110,
      22
     ],
     "id": "obj-294"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1295,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      390,
      22,
      22
     ],
     "id": "obj-295"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      311,
      1297,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-296"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_speech",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1325,
      115,
      22
     ],
     "id": "obj-297"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      145,
      1325,
      52,
      22
     ],
     "id": "obj-298"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_speech",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      145,
      1353,
      115,
      22
     ],
     "id": "obj-299"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1325,
      40,
      22
     ],
     "id": "obj-300"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_speech",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      285,
      1353,
      115,
      22
     ],
     "id": "obj-301"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_Dicy2 重組",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      410,
      1265,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：Dicy2 重組（匯流排 L_dicy_1 到 L_dicy_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_dicy。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_dicy",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_dicy",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate_dicy",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          100,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_dicy",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_dicy_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_dicy_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_dicy_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_dicy_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_Dicy2 重組",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：Dicy2 重組\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_dicy",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              115,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_dicy",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe dicy",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_dicy（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_dicy",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          96,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-302"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Dicy2 重組",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      410,
      1353,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      415,
      180,
      20
     ],
     "id": "obj-303"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      410,
      1295,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      414,
      56,
      22
     ],
     "id": "obj-304"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      470,
      1297,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-305"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      535,
      1295,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      414,
      50,
      22
     ],
     "id": "obj-306"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1265,
      110,
      22
     ],
     "id": "obj-307"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1295,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      414,
      22,
      22
     ],
     "id": "obj-308"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      701,
      1297,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-309"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_dicy",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      410,
      1325,
      115,
      22
     ],
     "id": "obj-310"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      535,
      1325,
      52,
      22
     ],
     "id": "obj-311"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_dicy",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      535,
      1353,
      115,
      22
     ],
     "id": "obj-312"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1325,
      40,
      22
     ],
     "id": "obj-313"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_dicy",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      675,
      1353,
      115,
      22
     ],
     "id": "obj-314"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_浮出的句子",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      800,
      1265,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：浮出的句子（匯流排 L_surface_1 到 L_surface_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_surface。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixfg：前景，會讓其他層閃避）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_surface",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_surface",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_surface",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_surface_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_surface_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_surface_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_surface_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_浮出的句子",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：浮出的句子\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_surface",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              134,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_surface",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixfg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe surface",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_surface（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_surface",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          115,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-315"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "浮出的句子",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      800,
      1353,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      439,
      180,
      20
     ],
     "id": "obj-316"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      800,
      1295,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      438,
      56,
      22
     ],
     "id": "obj-317"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      860,
      1297,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-318"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      925,
      1295,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      438,
      50,
      22
     ],
     "id": "obj-319"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1265,
      110,
      22
     ],
     "id": "obj-320"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1295,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      438,
      22,
      22
     ],
     "id": "obj-321"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1091,
      1297,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-322"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_surface",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      800,
      1325,
      115,
      22
     ],
     "id": "obj-323"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      925,
      1325,
      52,
      22
     ],
     "id": "obj-324"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_surface",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      925,
      1353,
      115,
      22
     ],
     "id": "obj-325"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1325,
      40,
      22
     ],
     "id": "obj-326"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_surface",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1065,
      1353,
      115,
      22
     ],
     "id": "obj-327"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_氣泡",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1190,
      1265,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：氣泡（匯流排 L_bubbles_1 到 L_bubbles_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_bubbles。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_bubbles",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_bubbles",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_bubbles",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_bubbles_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_bubbles_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_bubbles_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_bubbles_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_氣泡",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：氣泡\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。\n這一層預設經過磁帶機（內嵌的 gen~：晃動、飽和、高頻流失、斷續）。參數由指揮送 r cl_tape_bubbles（例如 amt 0.8）",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              58.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "gen~",
             "numinlets": 4,
             "numoutlets": 4,
             "outlettype": [
              "signal",
              "signal",
              "signal",
              "signal"
             ],
             "patching_rect": [
              30,
              160,
              612,
              22
             ],
             "patcher": {
              "fileversion": 1,
              "appversion": {
               "major": 9,
               "minor": 2,
               "revision": 1,
               "architecture": "x64",
               "modernui": 1
              },
              "classnamespace": "dsp.gen",
              "rect": [
               100,
               100,
               900,
               880
              ],
              "default_fontsize": 12.0,
              "gridsize": [
               15.0,
               15.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "in1",
                 "maxclass": "newobj",
                 "text": "in 1",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in2",
                 "maxclass": "newobj",
                 "text": "in 2",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  100,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in3",
                 "maxclass": "newobj",
                 "text": "in 3",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  180,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in4",
                 "maxclass": "newobj",
                 "text": "in 4",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  260,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "code",
                 "maxclass": "codebox",
                 "code": "// 磁帶機（v1.7）：給氣泡、身體聲、呼吸三層。音高慢慢晃（wow）、細抖（flutter）、隨機漂移，\n// 加上飽和、磁頭的高頻流失、隨機的音量凹陷（斑駁、像訊號斷斷續續）。\n// amt 0 = 幾乎不處理（只剩 6 ms 延遲）；drop 0 = 不斷續。\n// 12/9：斷續的音量凹陷原本 120 樣本（約 3 毫秒）就掉下去，聽起來像破音，改成 900 樣本（約 20 毫秒）。\nParam amt(1, min=0, max=2);\nParam drop(1, min=0, max=1);\nParam wow(1, min=0, max=3);\nParam flut(1, min=0, max=3);\nParam tone(3500, min=500, max=12000);\nDelay d1(4800);\nHistory h1(0);\nDelay d2(4800);\nHistory h2(0);\nDelay d3(4800);\nHistory h3(0);\nDelay d4(4800);\nHistory h4(0);\nlpc = 1 - exp(-6.2831853 * tone / samplerate);\nrs1 = slide(latch(noise(), delta(phasor(0.6 + 1*0.11)) < 0), 6000, 6000);\nrs2 = slide(latch(noise(), delta(phasor(0.6 + 2*0.11)) < 0), 6000, 6000);\nrs3 = slide(latch(noise(), delta(phasor(0.6 + 3*0.11)) < 0), 6000, 6000);\nrs4 = slide(latch(noise(), delta(phasor(0.6 + 4*0.11)) < 0), 6000, 6000);\n// 第 1 聲道\nd1.write(in1);\nt1 = 6 + amt * (wow * cycle(0.43 + 1*0.03) * 1.6 + flut * cycle(6.1 + 1*0.4) * 0.12 + rs1 * 1.2);\nx1 = d1.read(mstosamps(t1), interp=\"cubic\");\nx1 = tanh(x1 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh1 = mix(h1, x1, lpc);\ndn1 = latch(noise(), delta(phasor(1.7 + 1*0.37)) < 0);\nds1 = slide(dn1 > 0.35, 900, 2600);\nout1 = h1 * (1 - drop * 0.6 * ds1);\n// 第 2 聲道\nd2.write(in2);\nt2 = 6 + amt * (wow * cycle(0.43 + 2*0.03) * 1.6 + flut * cycle(6.1 + 2*0.4) * 0.12 + rs2 * 1.2);\nx2 = d2.read(mstosamps(t2), interp=\"cubic\");\nx2 = tanh(x2 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh2 = mix(h2, x2, lpc);\ndn2 = latch(noise(), delta(phasor(1.7 + 2*0.37)) < 0);\nds2 = slide(dn2 > 0.35, 900, 2600);\nout2 = h2 * (1 - drop * 0.6 * ds2);\n// 第 3 聲道\nd3.write(in3);\nt3 = 6 + amt * (wow * cycle(0.43 + 3*0.03) * 1.6 + flut * cycle(6.1 + 3*0.4) * 0.12 + rs3 * 1.2);\nx3 = d3.read(mstosamps(t3), interp=\"cubic\");\nx3 = tanh(x3 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh3 = mix(h3, x3, lpc);\ndn3 = latch(noise(), delta(phasor(1.7 + 3*0.37)) < 0);\nds3 = slide(dn3 > 0.35, 900, 2600);\nout3 = h3 * (1 - drop * 0.6 * ds3);\n// 第 4 聲道\nd4.write(in4);\nt4 = 6 + amt * (wow * cycle(0.43 + 4*0.03) * 1.6 + flut * cycle(6.1 + 4*0.4) * 0.12 + rs4 * 1.2);\nx4 = d4.read(mstosamps(t4), interp=\"cubic\");\nx4 = tanh(x4 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh4 = mix(h4, x4, lpc);\ndn4 = latch(noise(), delta(phasor(1.7 + 4*0.37)) < 0);\nds4 = slide(dn4 > 0.35, 900, 2600);\nout4 = h4 * (1 - drop * 0.6 * ds4);\n",
                 "fontface": 0,
                 "fontname": "<Monospaced>",
                 "fontsize": 12.0,
                 "numinlets": 4,
                 "numoutlets": 4,
                 "outlettype": [
                  "",
                  "",
                  "",
                  ""
                 ],
                 "patching_rect": [
                  20,
                  60,
                  720,
                  640
                 ]
                }
               },
               {
                "box": {
                 "id": "out1",
                 "maxclass": "newobj",
                 "text": "out 1",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out2",
                 "maxclass": "newobj",
                 "text": "out 2",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  100,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out3",
                 "maxclass": "newobj",
                 "text": "out 3",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  180,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out4",
                 "maxclass": "newobj",
                 "text": "out 4",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  260,
                  720,
                  45,
                  22
                 ]
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "in1",
                  0
                 ],
                 "destination": [
                  "code",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in2",
                  0
                 ],
                 "destination": [
                  "code",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in3",
                  0
                 ],
                 "destination": [
                  "code",
                  2
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in4",
                  0
                 ],
                 "destination": [
                  "code",
                  3
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  0
                 ],
                 "destination": [
                  "out1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  1
                 ],
                 "destination": [
                  "out2",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  2
                 ],
                 "destination": [
                  "out3",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  3
                 ],
                 "destination": [
                  "out4",
                  0
                 ]
                }
               }
              ]
             },
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_tape_bubbles",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              80,
              115,
              115,
              22
             ],
             "id": "obj-15"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_bubbles",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              134,
              22
             ],
             "id": "obj-16"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-17"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-15",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-14",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              1
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-14",
              2
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              2
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-14",
              3
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              3
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-16",
              0
             ],
             "destination": [
              "obj-17",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_bubbles",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe bubbles",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_bubbles（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_bubbles",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          115,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-328"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "氣泡",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1190,
      1353,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      463,
      180,
      20
     ],
     "id": "obj-329"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1190,
      1295,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      462,
      56,
      22
     ],
     "id": "obj-330"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1250,
      1297,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-331"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1315,
      1295,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      462,
      50,
      22
     ],
     "id": "obj-332"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1265,
      110,
      22
     ],
     "id": "obj-333"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1295,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      462,
      22,
      22
     ],
     "id": "obj-334"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1481,
      1297,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-335"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_bubbles",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1190,
      1325,
      115,
      22
     ],
     "id": "obj-336"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1315,
      1325,
      52,
      22
     ],
     "id": "obj-337"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_bubbles",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1315,
      1353,
      115,
      22
     ],
     "id": "obj-338"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1325,
      40,
      22
     ],
     "id": "obj-339"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_bubbles",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1455,
      1353,
      115,
      22
     ],
     "id": "obj-340"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_身體聲",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1385,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：身體聲（匯流排 L_body_1 到 L_body_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_body。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_body",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_body",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_body",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_body_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_body_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_body_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_body_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_身體聲",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：身體聲\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。\n這一層預設經過磁帶機（內嵌的 gen~：晃動、飽和、高頻流失、斷續）。參數由指揮送 r cl_tape_body（例如 amt 0.8）",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              58.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "gen~",
             "numinlets": 4,
             "numoutlets": 4,
             "outlettype": [
              "signal",
              "signal",
              "signal",
              "signal"
             ],
             "patching_rect": [
              30,
              160,
              612,
              22
             ],
             "patcher": {
              "fileversion": 1,
              "appversion": {
               "major": 9,
               "minor": 2,
               "revision": 1,
               "architecture": "x64",
               "modernui": 1
              },
              "classnamespace": "dsp.gen",
              "rect": [
               100,
               100,
               900,
               880
              ],
              "default_fontsize": 12.0,
              "gridsize": [
               15.0,
               15.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "in1",
                 "maxclass": "newobj",
                 "text": "in 1",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in2",
                 "maxclass": "newobj",
                 "text": "in 2",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  100,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in3",
                 "maxclass": "newobj",
                 "text": "in 3",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  180,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in4",
                 "maxclass": "newobj",
                 "text": "in 4",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  260,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "code",
                 "maxclass": "codebox",
                 "code": "// 磁帶機（v1.7）：給氣泡、身體聲、呼吸三層。音高慢慢晃（wow）、細抖（flutter）、隨機漂移，\n// 加上飽和、磁頭的高頻流失、隨機的音量凹陷（斑駁、像訊號斷斷續續）。\n// amt 0 = 幾乎不處理（只剩 6 ms 延遲）；drop 0 = 不斷續。\n// 12/9：斷續的音量凹陷原本 120 樣本（約 3 毫秒）就掉下去，聽起來像破音，改成 900 樣本（約 20 毫秒）。\nParam amt(1, min=0, max=2);\nParam drop(1, min=0, max=1);\nParam wow(1, min=0, max=3);\nParam flut(1, min=0, max=3);\nParam tone(3500, min=500, max=12000);\nDelay d1(4800);\nHistory h1(0);\nDelay d2(4800);\nHistory h2(0);\nDelay d3(4800);\nHistory h3(0);\nDelay d4(4800);\nHistory h4(0);\nlpc = 1 - exp(-6.2831853 * tone / samplerate);\nrs1 = slide(latch(noise(), delta(phasor(0.6 + 1*0.11)) < 0), 6000, 6000);\nrs2 = slide(latch(noise(), delta(phasor(0.6 + 2*0.11)) < 0), 6000, 6000);\nrs3 = slide(latch(noise(), delta(phasor(0.6 + 3*0.11)) < 0), 6000, 6000);\nrs4 = slide(latch(noise(), delta(phasor(0.6 + 4*0.11)) < 0), 6000, 6000);\n// 第 1 聲道\nd1.write(in1);\nt1 = 6 + amt * (wow * cycle(0.43 + 1*0.03) * 1.6 + flut * cycle(6.1 + 1*0.4) * 0.12 + rs1 * 1.2);\nx1 = d1.read(mstosamps(t1), interp=\"cubic\");\nx1 = tanh(x1 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh1 = mix(h1, x1, lpc);\ndn1 = latch(noise(), delta(phasor(1.7 + 1*0.37)) < 0);\nds1 = slide(dn1 > 0.35, 900, 2600);\nout1 = h1 * (1 - drop * 0.6 * ds1);\n// 第 2 聲道\nd2.write(in2);\nt2 = 6 + amt * (wow * cycle(0.43 + 2*0.03) * 1.6 + flut * cycle(6.1 + 2*0.4) * 0.12 + rs2 * 1.2);\nx2 = d2.read(mstosamps(t2), interp=\"cubic\");\nx2 = tanh(x2 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh2 = mix(h2, x2, lpc);\ndn2 = latch(noise(), delta(phasor(1.7 + 2*0.37)) < 0);\nds2 = slide(dn2 > 0.35, 900, 2600);\nout2 = h2 * (1 - drop * 0.6 * ds2);\n// 第 3 聲道\nd3.write(in3);\nt3 = 6 + amt * (wow * cycle(0.43 + 3*0.03) * 1.6 + flut * cycle(6.1 + 3*0.4) * 0.12 + rs3 * 1.2);\nx3 = d3.read(mstosamps(t3), interp=\"cubic\");\nx3 = tanh(x3 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh3 = mix(h3, x3, lpc);\ndn3 = latch(noise(), delta(phasor(1.7 + 3*0.37)) < 0);\nds3 = slide(dn3 > 0.35, 900, 2600);\nout3 = h3 * (1 - drop * 0.6 * ds3);\n// 第 4 聲道\nd4.write(in4);\nt4 = 6 + amt * (wow * cycle(0.43 + 4*0.03) * 1.6 + flut * cycle(6.1 + 4*0.4) * 0.12 + rs4 * 1.2);\nx4 = d4.read(mstosamps(t4), interp=\"cubic\");\nx4 = tanh(x4 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh4 = mix(h4, x4, lpc);\ndn4 = latch(noise(), delta(phasor(1.7 + 4*0.37)) < 0);\nds4 = slide(dn4 > 0.35, 900, 2600);\nout4 = h4 * (1 - drop * 0.6 * ds4);\n",
                 "fontface": 0,
                 "fontname": "<Monospaced>",
                 "fontsize": 12.0,
                 "numinlets": 4,
                 "numoutlets": 4,
                 "outlettype": [
                  "",
                  "",
                  "",
                  ""
                 ],
                 "patching_rect": [
                  20,
                  60,
                  720,
                  640
                 ]
                }
               },
               {
                "box": {
                 "id": "out1",
                 "maxclass": "newobj",
                 "text": "out 1",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out2",
                 "maxclass": "newobj",
                 "text": "out 2",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  100,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out3",
                 "maxclass": "newobj",
                 "text": "out 3",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  180,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out4",
                 "maxclass": "newobj",
                 "text": "out 4",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  260,
                  720,
                  45,
                  22
                 ]
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "in1",
                  0
                 ],
                 "destination": [
                  "code",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in2",
                  0
                 ],
                 "destination": [
                  "code",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in3",
                  0
                 ],
                 "destination": [
                  "code",
                  2
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in4",
                  0
                 ],
                 "destination": [
                  "code",
                  3
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  0
                 ],
                 "destination": [
                  "out1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  1
                 ],
                 "destination": [
                  "out2",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  2
                 ],
                 "destination": [
                  "out3",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  3
                 ],
                 "destination": [
                  "out4",
                  0
                 ]
                }
               }
              ]
             },
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_tape_body",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              80,
              115,
              110,
              22
             ],
             "id": "obj-15"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_body",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              115,
              22
             ],
             "id": "obj-16"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-17"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-15",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-14",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              1
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-14",
              2
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              2
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-14",
              3
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              3
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-16",
              0
             ],
             "destination": [
              "obj-17",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_body",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe body",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_body（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_body",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          96,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-341"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "身體聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1473,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      487,
      180,
      20
     ],
     "id": "obj-342"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1415,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      486,
      56,
      22
     ],
     "id": "obj-343"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      1417,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-344"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      145,
      1415,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      486,
      50,
      22
     ],
     "id": "obj-345"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1385,
      110,
      22
     ],
     "id": "obj-346"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1415,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      486,
      22,
      22
     ],
     "id": "obj-347"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      311,
      1417,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-348"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_body",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1445,
      115,
      22
     ],
     "id": "obj-349"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      145,
      1445,
      52,
      22
     ],
     "id": "obj-350"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_body",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      145,
      1473,
      115,
      22
     ],
     "id": "obj-351"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1445,
      40,
      22
     ],
     "id": "obj-352"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_body",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      285,
      1473,
      115,
      22
     ],
     "id": "obj-353"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_呼吸",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      410,
      1385,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：呼吸（匯流排 L_breath_1 到 L_breath_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_breath。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_breath",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_breath",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_breath",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_breath_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_breath_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_breath_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_breath_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_呼吸",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：呼吸\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。\n這一層預設經過磁帶機（內嵌的 gen~：晃動、飽和、高頻流失、斷續）。參數由指揮送 r cl_tape_breath（例如 amt 0.8）",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              58.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "gen~",
             "numinlets": 4,
             "numoutlets": 4,
             "outlettype": [
              "signal",
              "signal",
              "signal",
              "signal"
             ],
             "patching_rect": [
              30,
              160,
              612,
              22
             ],
             "patcher": {
              "fileversion": 1,
              "appversion": {
               "major": 9,
               "minor": 2,
               "revision": 1,
               "architecture": "x64",
               "modernui": 1
              },
              "classnamespace": "dsp.gen",
              "rect": [
               100,
               100,
               900,
               880
              ],
              "default_fontsize": 12.0,
              "gridsize": [
               15.0,
               15.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "in1",
                 "maxclass": "newobj",
                 "text": "in 1",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in2",
                 "maxclass": "newobj",
                 "text": "in 2",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  100,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in3",
                 "maxclass": "newobj",
                 "text": "in 3",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  180,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "in4",
                 "maxclass": "newobj",
                 "text": "in 4",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  260,
                  20,
                  40,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "code",
                 "maxclass": "codebox",
                 "code": "// 磁帶機（v1.7）：給氣泡、身體聲、呼吸三層。音高慢慢晃（wow）、細抖（flutter）、隨機漂移，\n// 加上飽和、磁頭的高頻流失、隨機的音量凹陷（斑駁、像訊號斷斷續續）。\n// amt 0 = 幾乎不處理（只剩 6 ms 延遲）；drop 0 = 不斷續。\n// 12/9：斷續的音量凹陷原本 120 樣本（約 3 毫秒）就掉下去，聽起來像破音，改成 900 樣本（約 20 毫秒）。\nParam amt(1, min=0, max=2);\nParam drop(1, min=0, max=1);\nParam wow(1, min=0, max=3);\nParam flut(1, min=0, max=3);\nParam tone(3500, min=500, max=12000);\nDelay d1(4800);\nHistory h1(0);\nDelay d2(4800);\nHistory h2(0);\nDelay d3(4800);\nHistory h3(0);\nDelay d4(4800);\nHistory h4(0);\nlpc = 1 - exp(-6.2831853 * tone / samplerate);\nrs1 = slide(latch(noise(), delta(phasor(0.6 + 1*0.11)) < 0), 6000, 6000);\nrs2 = slide(latch(noise(), delta(phasor(0.6 + 2*0.11)) < 0), 6000, 6000);\nrs3 = slide(latch(noise(), delta(phasor(0.6 + 3*0.11)) < 0), 6000, 6000);\nrs4 = slide(latch(noise(), delta(phasor(0.6 + 4*0.11)) < 0), 6000, 6000);\n// 第 1 聲道\nd1.write(in1);\nt1 = 6 + amt * (wow * cycle(0.43 + 1*0.03) * 1.6 + flut * cycle(6.1 + 1*0.4) * 0.12 + rs1 * 1.2);\nx1 = d1.read(mstosamps(t1), interp=\"cubic\");\nx1 = tanh(x1 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh1 = mix(h1, x1, lpc);\ndn1 = latch(noise(), delta(phasor(1.7 + 1*0.37)) < 0);\nds1 = slide(dn1 > 0.35, 900, 2600);\nout1 = h1 * (1 - drop * 0.6 * ds1);\n// 第 2 聲道\nd2.write(in2);\nt2 = 6 + amt * (wow * cycle(0.43 + 2*0.03) * 1.6 + flut * cycle(6.1 + 2*0.4) * 0.12 + rs2 * 1.2);\nx2 = d2.read(mstosamps(t2), interp=\"cubic\");\nx2 = tanh(x2 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh2 = mix(h2, x2, lpc);\ndn2 = latch(noise(), delta(phasor(1.7 + 2*0.37)) < 0);\nds2 = slide(dn2 > 0.35, 900, 2600);\nout2 = h2 * (1 - drop * 0.6 * ds2);\n// 第 3 聲道\nd3.write(in3);\nt3 = 6 + amt * (wow * cycle(0.43 + 3*0.03) * 1.6 + flut * cycle(6.1 + 3*0.4) * 0.12 + rs3 * 1.2);\nx3 = d3.read(mstosamps(t3), interp=\"cubic\");\nx3 = tanh(x3 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh3 = mix(h3, x3, lpc);\ndn3 = latch(noise(), delta(phasor(1.7 + 3*0.37)) < 0);\nds3 = slide(dn3 > 0.35, 900, 2600);\nout3 = h3 * (1 - drop * 0.6 * ds3);\n// 第 4 聲道\nd4.write(in4);\nt4 = 6 + amt * (wow * cycle(0.43 + 4*0.03) * 1.6 + flut * cycle(6.1 + 4*0.4) * 0.12 + rs4 * 1.2);\nx4 = d4.read(mstosamps(t4), interp=\"cubic\");\nx4 = tanh(x4 * (1 + 1.5 * amt)) / (1 + 1.5 * amt);\nh4 = mix(h4, x4, lpc);\ndn4 = latch(noise(), delta(phasor(1.7 + 4*0.37)) < 0);\nds4 = slide(dn4 > 0.35, 900, 2600);\nout4 = h4 * (1 - drop * 0.6 * ds4);\n",
                 "fontface": 0,
                 "fontname": "<Monospaced>",
                 "fontsize": 12.0,
                 "numinlets": 4,
                 "numoutlets": 4,
                 "outlettype": [
                  "",
                  "",
                  "",
                  ""
                 ],
                 "patching_rect": [
                  20,
                  60,
                  720,
                  640
                 ]
                }
               },
               {
                "box": {
                 "id": "out1",
                 "maxclass": "newobj",
                 "text": "out 1",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out2",
                 "maxclass": "newobj",
                 "text": "out 2",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  100,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out3",
                 "maxclass": "newobj",
                 "text": "out 3",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  180,
                  720,
                  45,
                  22
                 ]
                }
               },
               {
                "box": {
                 "id": "out4",
                 "maxclass": "newobj",
                 "text": "out 4",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  260,
                  720,
                  45,
                  22
                 ]
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "in1",
                  0
                 ],
                 "destination": [
                  "code",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in2",
                  0
                 ],
                 "destination": [
                  "code",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in3",
                  0
                 ],
                 "destination": [
                  "code",
                  2
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "in4",
                  0
                 ],
                 "destination": [
                  "code",
                  3
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  0
                 ],
                 "destination": [
                  "out1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  1
                 ],
                 "destination": [
                  "out2",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  2
                 ],
                 "destination": [
                  "out3",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "code",
                  3
                 ],
                 "destination": [
                  "out4",
                  0
                 ]
                }
               }
              ]
             },
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_tape_breath",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              80,
              115,
              110,
              22
             ],
             "id": "obj-15"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_breath",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              128,
              22
             ],
             "id": "obj-16"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-17"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-15",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-14",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              1
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-14",
              2
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              2
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-14",
              3
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              3
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-16",
              0
             ],
             "destination": [
              "obj-17",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_breath",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe breath",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_breath（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_breath",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          109,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-354"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "呼吸",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      410,
      1473,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      511,
      180,
      20
     ],
     "id": "obj-355"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      410,
      1415,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      510,
      56,
      22
     ],
     "id": "obj-356"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      470,
      1417,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-357"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      535,
      1415,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      510,
      50,
      22
     ],
     "id": "obj-358"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1385,
      110,
      22
     ],
     "id": "obj-359"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1415,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      510,
      22,
      22
     ],
     "id": "obj-360"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      701,
      1417,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-361"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_breath",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      410,
      1445,
      115,
      22
     ],
     "id": "obj-362"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      535,
      1445,
      52,
      22
     ],
     "id": "obj-363"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_breath",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      535,
      1473,
      115,
      22
     ],
     "id": "obj-364"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      1445,
      40,
      22
     ],
     "id": "obj-365"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_breath",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      675,
      1473,
      115,
      22
     ],
     "id": "obj-366"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_事件（鐘、回來的那一句）",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      800,
      1385,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：事件（鐘、回來的那一句）（匯流排 L_events_1 到 L_events_4）\n左欄算這一層的總增益：音量（面板）× 靜音（不受「回來」影響），送 send~ tg_events。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_events",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_events",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_events",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          275,
          110,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_events_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_events_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_events_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_events_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_事件（鐘、回來的那一句）",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：事件（鐘、回來的那一句）\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_events",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              128,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_events",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe events",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_events（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_events",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          109,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-49"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-19",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-19",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-24",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          1
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-30",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-32",
          0
         ],
         "destination": [
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-22",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          2
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
          0
         ],
         "destination": [
          "obj-36",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-38",
          0
         ],
         "destination": [
          "obj-39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-22",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          3
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-42",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-44",
          0
         ],
         "destination": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-22",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-367"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "事件（鐘、回來的那一句）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      800,
      1473,
      110,
      40.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      535,
      180,
      20
     ],
     "id": "obj-368"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      800,
      1415,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      534,
      56,
      22
     ],
     "id": "obj-369"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      860,
      1417,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-370"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      925,
      1415,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      534,
      50,
      22
     ],
     "id": "obj-371"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1385,
      110,
      22
     ],
     "id": "obj-372"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1415,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      534,
      22,
      22
     ],
     "id": "obj-373"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1091,
      1417,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-374"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_events",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      800,
      1445,
      115,
      22
     ],
     "id": "obj-375"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      925,
      1445,
      52,
      22
     ],
     "id": "obj-376"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_events",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      925,
      1473,
      115,
      22
     ],
     "id": "obj-377"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065,
      1445,
      40,
      22
     ],
     "id": "obj-378"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_events",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1065,
      1473,
      115,
      22
     ],
     "id": "obj-379"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_基底",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1190,
      1385,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：基底（匯流排 L_beds_1 到 L_beds_4）\n左欄算這一層的總增益：音量（面板）× 靜音（不受「回來」影響），送 send~ tg_beds。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_beds",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_beds",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_beds",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          275,
          110,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_beds_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_beds_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_beds_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_beds_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_基底",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：基底\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_beds",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              115,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_beds",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe beds",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_beds（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_beds",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          96,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-49"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-19",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-19",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-24",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          1
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-30",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-32",
          0
         ],
         "destination": [
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-22",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          2
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
          0
         ],
         "destination": [
          "obj-36",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-38",
          0
         ],
         "destination": [
          "obj-39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-22",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          3
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-42",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-44",
          0
         ],
         "destination": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-22",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-380"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "基底",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1190,
      1473,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      559,
      180,
      20
     ],
     "id": "obj-381"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1190,
      1415,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      558,
      56,
      22
     ],
     "id": "obj-382"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1250,
      1417,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-383"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1315,
      1415,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      558,
      50,
      22
     ],
     "id": "obj-384"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1385,
      110,
      22
     ],
     "id": "obj-385"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1415,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      558,
      22,
      22
     ],
     "id": "obj-386"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1481,
      1417,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-387"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_beds",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1190,
      1445,
      115,
      22
     ],
     "id": "obj-388"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1315,
      1445,
      52,
      22
     ],
     "id": "obj-389"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_beds",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1315,
      1473,
      115,
      22
     ],
     "id": "obj-390"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1455,
      1445,
      40,
      22
     ],
     "id": "obj-391"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_beds",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1455,
      1473,
      115,
      22
     ],
     "id": "obj-392"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 層_水下殘響",
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1505,
      190,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       1200,
       680
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "通道條：水下殘響（匯流排 L_reverb_1 到 L_reverb_4）\n左欄算這一層的總增益：音量（面板）× 靜音 ×「回來」的收音，送 send~ tg_reverb。\n右邊四欄是四個聲道：收進來 → FX 插槽 → 乘總增益 → 送到總輸出（mixbg：前景出聲時會被壓低一點）、探針、分軌錄音。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1120,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總增益",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_lvl_reverb",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          105,
          125,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          135,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          165,
          50,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          195,
          60,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_mute_reverb",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          105,
          125,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          135,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 30",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          165,
          50,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          195,
          60,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "音量 × 靜音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          235,
          80,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_gate",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150,
          235,
          70,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          150,
          265,
          60,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          300,
          40,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "× 回來的收音",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70,
          300,
          90,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ tg_reverb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          340,
          110,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四個聲道",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          80,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_reverb_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          105,
          150,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_reverb_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          105,
          150,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_reverb_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          105,
          150,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ L_reverb_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          105,
          150,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_水下殘響",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          145,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：水下殘響\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_reverb",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              128,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX 插槽：雙擊打開掛效果",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          145,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_rec_reverb",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180,
          530,
          110,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          300,
          560,
          612,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          180,
          130,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          210,
          40,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          245,
          90,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          290,
          100,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          320,
          140,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          350,
          60,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          180,
          130,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          210,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          245,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          290,
          100,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          320,
          140,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          350,
          60,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          180,
          130,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          210,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          245,
          90,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          290,
          100,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          320,
          140,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          350,
          60,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ tg_reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          180,
          130,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          210,
          40,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          245,
          90,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          290,
          100,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend probe reverb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          320,
          140,
          22
         ],
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          350,
          60,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "分軌錄音：指揮送 cl_rec_reverb（open 檔名、1 開始、0 停）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          595,
          500,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_reverb",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          560,
          109,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          590,
          77,
          22
         ],
         "id": "obj-53"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-42",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-26",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-49",
          0
         ],
         "destination": [
          "obj-50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-26",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-393"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "水下殘響",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1593,
      110,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      583,
      180,
      20
     ],
     "id": "obj-394"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1535,
      56,
      22
     ],
     "minimum": -70.0,
     "maximum": 12.0,
     "presentation": 1,
     "presentation_rect": [
      1465,
      582,
      56,
      22
     ],
     "id": "obj-395"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      1537,
      30,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-396"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "細節",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      145,
      1535,
      50,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1570,
      582,
      50,
      22
     ],
     "id": "obj-397"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_layers_on",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1505,
      110,
      22
     ],
     "id": "obj-398"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1535,
      22,
      22
     ],
     "checkedcolor": [
      0.35,
      0.85,
      0.45,
      1.0
     ],
     "uncheckedcolor": [
      0.25,
      0.25,
      0.25,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1535,
      582,
      22,
      22
     ],
     "id": "obj-399"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "出聲",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      311,
      1537,
      40,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-400"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lvl_reverb",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1565,
      115,
      22
     ],
     "id": "obj-401"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      145,
      1565,
      52,
      22
     ],
     "id": "obj-402"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_reverb",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      145,
      1593,
      115,
      22
     ],
     "id": "obj-403"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      285,
      1565,
      40,
      22
     ],
     "id": "obj-404"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_mute_reverb",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      285,
      1593,
      115,
      22
     ],
     "id": "obj-405"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⑥ 總輸出：FX_總輸出 插槽、總音量、限幅、錄音、面板音量 → dac~",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1635,
      600,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-406"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 總輸出",
     "numinlets": 0,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      20,
      1665,
      132,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       1900,
       900
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "總輸出：其他層（receive~ mixbg_1–4）與前景（receive~ mixfg_1–4：話語片段、浮出的句子）→ sidechain 閃避（gen~ cl_duck：前景出聲時其他層壓低一點）→ FX_總輸出 插槽 → 總音量\n→ 壓縮與 look-ahead 限幅（gen~ cl_dyn）→ 最後的安全限幅 → send~ pre_1–4（錄音、音量表、空間顯示）→ 面板音量（面板）→ 四個出口接 dac~。\n閃避、壓縮、限幅的數值在 cl_conductor.js 的 DYN（指揮啟動時送過來：r cl_duck_set、r cl_dyn_set）。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          1500,
          58.0
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "總音量與面板音量",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          90,
          160,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_master",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          115,
          80,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          145,
          50,
          22
         ],
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0mg",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          175,
          80,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_volume",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          225,
          80,
          22
         ],
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dbtoa",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          255,
          50,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          285,
          50,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          20,
          315,
          60,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0vg",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          345,
          80,
          22
         ],
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "gen~ cl_duck",
         "numinlets": 8,
         "numoutlets": 5,
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal",
          "signal"
         ],
         "patching_rect": [
          300,
          150,
          1092,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixbg_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300.0,
          115,
          118,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixfg_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          917.1428571428571,
          115,
          118,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixbg_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          454.2857142857143,
          115,
          118,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixfg_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1071.4285714285716,
          115,
          118,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixbg_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          608.5714285714286,
          115,
          118,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixfg_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1225.7142857142858,
          115,
          118,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixbg_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          762.8571428571429,
          115,
          118,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ mixfg_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1380.0,
          115,
          118,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "其他層（會被壓低）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          92,
          300,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "前景：浮出的句子、事件（偵測用，也照常出聲）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          917.1428571428571,
          92,
          400,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_duck_set",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          170,
          115,
          100,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "p FX_總輸出",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          300,
          200,
          612,
          22
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 1,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           300,
           300,
           880,
           340
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontname": "Arial",
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "maxclass": "comment",
             "text": "FX：總輸出（閃避之後，壓縮與限幅之前）\n在這裡掛效果。把某個聲道 inlet 到 outlet 的線拆開，中間接效果器；四個聲道各一條。不掛就直通。",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20,
              10,
              820,
              40.0
             ],
             "fontsize": 12,
             "id": "obj-1"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              30,
              70,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-2"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              30,
              220,
              30,
              30
             ],
             "comment": "第 1 聲道",
             "id": "obj-3"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 1 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              70,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-4"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              230,
              70,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-5"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              230,
              220,
              30,
              30
             ],
             "comment": "第 2 聲道",
             "id": "obj-6"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 2 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              270,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-7"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              430,
              70,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-8"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              430,
              220,
              30,
              30
             ],
             "comment": "第 3 聲道",
             "id": "obj-9"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 3 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              470,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-10"
            }
           },
           {
            "box": {
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              630,
              70,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-11"
            }
           },
           {
            "box": {
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              630,
              220,
              30,
              30
             ],
             "comment": "第 4 聲道",
             "id": "obj-12"
            }
           },
           {
            "box": {
             "maxclass": "comment",
             "text": "第 4 聲道",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              670,
              75,
              80,
              22.0
             ],
             "fontsize": 12,
             "id": "obj-13"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "r cl_open_fx_master",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              640,
              250,
              128,
              22
             ],
             "id": "obj-14"
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "thispatcher",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              640,
              280,
              77,
              22
             ],
             "id": "obj-15"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "obj-2",
              0
             ],
             "destination": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-5",
              0
             ],
             "destination": [
              "obj-6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-8",
              0
             ],
             "destination": [
              "obj-9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-11",
              0
             ],
             "destination": [
              "obj-12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "obj-14",
              0
             ],
             "destination": [
              "obj-15",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← FX_總輸出 插槽",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          922,
          200,
          160,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "gen~ cl_dyn",
         "numinlets": 4,
         "numoutlets": 6,
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal",
          "signal",
          "signal"
         ],
         "patching_rect": [
          300,
          310,
          612,
          22
         ],
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_dyn_set",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          170,
          280,
          100,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "← 壓縮與 look-ahead 限幅（四個聲道同一個增益）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          972,
          290,
          320,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0mg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          235,
          100,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          265,
          40,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.99 0.99",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          360,
          110,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ pre_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          420,
          390,
          77,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          420,
          100,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend peak 1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          350,
          445,
          100,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          350,
          470,
          60,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0vg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          350,
          505,
          100,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          535,
          40,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -1. 1.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          300,
          565,
          90,
          22
         ],
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300,
          600,
          30,
          30
         ],
         "comment": "第 1 聲道",
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0mg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          235,
          100,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          265,
          40,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.99 0.99",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          360,
          110,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ pre_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          620,
          390,
          77,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          420,
          100,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend peak 2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550,
          445,
          100,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550,
          470,
          60,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0vg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          550,
          505,
          100,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          535,
          40,
          22
         ],
         "id": "obj-47"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -1. 1.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          500,
          565,
          90,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          500,
          600,
          30,
          30
         ],
         "comment": "第 2 聲道",
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0mg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          235,
          100,
          22
         ],
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          265,
          40,
          22
         ],
         "id": "obj-51"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.99 0.99",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          360,
          110,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ pre_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          820,
          390,
          77,
          22
         ],
         "id": "obj-53"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          420,
          100,
          22
         ],
         "id": "obj-54"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend peak 3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          750,
          445,
          100,
          22
         ],
         "id": "obj-55"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          750,
          470,
          60,
          22
         ],
         "id": "obj-56"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0vg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          750,
          505,
          100,
          22
         ],
         "id": "obj-57"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          535,
          40,
          22
         ],
         "id": "obj-58"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -1. 1.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700,
          565,
          90,
          22
         ],
         "id": "obj-59"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          700,
          600,
          30,
          30
         ],
         "comment": "第 3 聲道",
         "id": "obj-60"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0mg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          235,
          100,
          22
         ],
         "id": "obj-61"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          265,
          40,
          22
         ],
         "id": "obj-62"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.99 0.99",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          360,
          110,
          22
         ],
         "id": "obj-63"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ pre_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1020,
          390,
          77,
          22
         ],
         "id": "obj-64"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "peakamp~ 1000",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          420,
          100,
          22
         ],
         "id": "obj-65"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend peak 4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          950,
          445,
          100,
          22
         ],
         "id": "obj-66"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          950,
          470,
          60,
          22
         ],
         "id": "obj-67"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0vg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          950,
          505,
          100,
          22
         ],
         "id": "obj-68"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          535,
          40,
          22
         ],
         "id": "obj-69"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -1. 1.",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          900,
          565,
          90,
          22
         ],
         "id": "obj-70"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          900,
          600,
          30,
          30
         ],
         "comment": "第 4 聲道",
         "id": "obj-71"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "現在壓了多少（每秒取最大值，送給指揮記錄）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1550,
          92,
          300,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-72"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "snapshot~ 200",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1550,
          180,
          100,
          22
         ],
         "id": "obj-73"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          1550,
          210,
          70,
          22
         ],
         "id": "obj-74"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend dynmeter duck",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1640,
          210,
          140,
          22
         ],
         "id": "obj-75"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "閃避的增益（1＝沒壓）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1660,
          182,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-76"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0grduck",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1550,
          150,
          115,
          22
         ],
         "id": "obj-77"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1640,
          240,
          60,
          22
         ],
         "id": "obj-78"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "snapshot~ 200",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1550,
          310,
          100,
          22
         ],
         "id": "obj-79"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          1550,
          340,
          70,
          22
         ],
         "id": "obj-80"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend dynmeter comp",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1640,
          340,
          140,
          22
         ],
         "id": "obj-81"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "壓縮 dB",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1660,
          312,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-82"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0grcomp",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1550,
          280,
          115,
          22
         ],
         "id": "obj-83"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1640,
          370,
          60,
          22
         ],
         "id": "obj-84"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "snapshot~ 200",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1550,
          440,
          100,
          22
         ],
         "id": "obj-85"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          1550,
          470,
          70,
          22
         ],
         "id": "obj-86"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend dynmeter lim",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1640,
          470,
          134,
          22
         ],
         "id": "obj-87"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "限幅 dB",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1660,
          442,
          200,
          22.0
         ],
         "fontsize": 12,
         "id": "obj-88"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0grlim",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1550,
          410,
          110,
          22
         ],
         "id": "obj-89"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "s cl_ctl",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1640,
          500,
          60,
          22
         ],
         "id": "obj-90"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0grduck",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1380.0,
          180,
          110,
          22
         ],
         "id": "obj-91"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0grcomp",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1030,
          336,
          110,
          22
         ],
         "id": "obj-92"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0grlim",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1160,
          336,
          100,
          22
         ],
         "id": "obj-93"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "錄音（限幅之後、面板音量之前）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1550,
          560,
          260,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-94"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_record",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1550,
          585,
          80,
          22
         ],
         "id": "obj-95"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "sfrecord~ 4",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1550,
          680,
          312,
          22
         ],
         "id": "obj-96"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1590,
          630,
          96,
          22
         ],
         "id": "obj-97"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1690,
          630,
          96,
          22
         ],
         "id": "obj-98"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1790,
          630,
          96,
          22
         ],
         "id": "obj-99"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ pre_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1890,
          630,
          96,
          22
         ],
         "id": "obj-100"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "pre_1–4：壓縮與限幅之後、面板音量之前的四個聲道，錄音、音量表與「空間顯示」都用它",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1550,
          710,
          420,
          40.0
         ],
         "fontsize": 12,
         "id": "obj-101"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_open_master",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          420,
          109,
          22
         ],
         "id": "obj-102"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20,
          450,
          77,
          22
         ],
         "id": "obj-103"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-11",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-11",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-11",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-11",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-11",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-11",
          7
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          1
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          2
         ],
         "destination": [
          "obj-23",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          3
         ],
         "destination": [
          "obj-23",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-32",
          0
         ],
         "destination": [
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
          0
         ],
         "destination": [
          "obj-36",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          1
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-25",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          1
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-44",
          0
         ],
         "destination": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-46",
          0
         ],
         "destination": [
          "obj-47",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-47",
          0
         ],
         "destination": [
          "obj-48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          0
         ],
         "destination": [
          "obj-49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          2
         ],
         "destination": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-50",
          0
         ],
         "destination": [
          "obj-51",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-51",
          0
         ],
         "destination": [
          "obj-25",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          2
         ],
         "destination": [
          "obj-52",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-53",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-54",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-54",
          0
         ],
         "destination": [
          "obj-55",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-55",
          0
         ],
         "destination": [
          "obj-56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-52",
          0
         ],
         "destination": [
          "obj-58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-57",
          0
         ],
         "destination": [
          "obj-58",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-58",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-59",
          0
         ],
         "destination": [
          "obj-60",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          3
         ],
         "destination": [
          "obj-62",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          0
         ],
         "destination": [
          "obj-62",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-62",
          0
         ],
         "destination": [
          "obj-25",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          3
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          0
         ],
         "destination": [
          "obj-64",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          0
         ],
         "destination": [
          "obj-65",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          0
         ],
         "destination": [
          "obj-66",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-66",
          0
         ],
         "destination": [
          "obj-67",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          0
         ],
         "destination": [
          "obj-69",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          0
         ],
         "destination": [
          "obj-69",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-69",
          0
         ],
         "destination": [
          "obj-70",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-70",
          0
         ],
         "destination": [
          "obj-71",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-77",
          0
         ],
         "destination": [
          "obj-73",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-73",
          0
         ],
         "destination": [
          "obj-74",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-73",
          0
         ],
         "destination": [
          "obj-75",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-75",
          0
         ],
         "destination": [
          "obj-78",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-83",
          0
         ],
         "destination": [
          "obj-79",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-79",
          0
         ],
         "destination": [
          "obj-80",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-79",
          0
         ],
         "destination": [
          "obj-81",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-81",
          0
         ],
         "destination": [
          "obj-84",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-89",
          0
         ],
         "destination": [
          "obj-85",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-85",
          0
         ],
         "destination": [
          "obj-86",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-85",
          0
         ],
         "destination": [
          "obj-87",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-87",
          0
         ],
         "destination": [
          "obj-90",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          4
         ],
         "destination": [
          "obj-91",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          4
         ],
         "destination": [
          "obj-92",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          5
         ],
         "destination": [
          "obj-93",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-95",
          0
         ],
         "destination": [
          "obj-96",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-97",
          0
         ],
         "destination": [
          "obj-96",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-98",
          0
         ],
         "destination": [
          "obj-96",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-99",
          0
         ],
         "destination": [
          "obj-96",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-100",
          0
         ],
         "destination": [
          "obj-96",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-102",
          0
         ],
         "destination": [
          "obj-103",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-407"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p 監聽",
     "numinlets": 4,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1715,
      132,
      22
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 2,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       260,
       260,
       920,
       620
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontname": "Arial",
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "text": "監聽：總輸出四聲道 → 上：四聲道直出 dac~ 1–4（展場，預設）；下：spat5.virtualspeakers~ 轉成 binaural → dac~ 1 2（耳機測試）。\n右：選單（主畫面的 s cl_monsel）→ 兩組增益，切換時 50 毫秒交叉淡化。錄音、音量表、空間顯示都在這之前，不受影響。",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          10,
          860,
          40
         ],
         "fontsize": 12,
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          60,
          30,
          30
         ],
         "comment": "總輸出 1",
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0m_1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          100,
          90,
          22
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          165,
          60,
          30,
          30
         ],
         "comment": "總輸出 2",
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0m_2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          165,
          100,
          90,
          22
         ],
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          310,
          60,
          30,
          30
         ],
         "comment": "總輸出 3",
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0m_3",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          310,
          100,
          90,
          22
         ],
         "id": "obj-7"
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          455,
          60,
          30,
          30
         ],
         "comment": "總輸出 4",
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0m_4",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          455,
          100,
          90,
          22
         ],
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "四聲道（展場喇叭）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          150,
          200,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dac~ 1 2 3 4",
         "numinlets": 4,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          275,
          450,
          22
         ],
         "id": "obj-11"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          175,
          96,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0ga",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          70,
          205,
          90,
          22
         ],
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          235,
          40,
          22
         ],
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          165,
          175,
          96,
          22
         ],
         "id": "obj-15"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0ga",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          215,
          205,
          90,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          165,
          235,
          40,
          22
         ],
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          310,
          175,
          96,
          22
         ],
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0ga",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          360,
          205,
          90,
          22
         ],
         "id": "obj-19"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          310,
          235,
          40,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          455,
          175,
          96,
          22
         ],
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0ga",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          505,
          205,
          90,
          22
         ],
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          455,
          235,
          40,
          22
         ],
         "id": "obj-23"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "loadbang",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          330,
          60,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "耳機 binaural（電腦測試）",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          100,
          330,
          220,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "/speakers/aed -45 0 1 45 0 1 135 0 1 -135 0 1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          355,
          330,
          22
         ],
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "spat5.virtualspeakers~ @speakers 4",
         "numinlets": 4,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20,
          415,
          450,
          22
         ],
         "id": "obj-27"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          50,
          385,
          96,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          165,
          385,
          96,
          22
         ],
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          310,
          385,
          96,
          22
         ],
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0m_4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          455,
          385,
          96,
          22
         ],
         "id": "obj-31"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "dac~ 1 2",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20,
          515,
          240,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0gb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          70,
          450,
          90,
          22
         ],
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          480,
          40,
          22
         ],
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "receive~ #0gb",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          288,
          450,
          90,
          22
         ],
         "id": "obj-35"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          238,
          480,
          40,
          22
         ],
         "id": "obj-36"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "切換",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          640,
          150,
          100,
          22.0
         ],
         "fontsize": 12,
         "fontface": 1,
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cl_monsel",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          640,
          175,
          80,
          22
         ],
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 0",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          640,
          205,
          40,
          22
         ],
         "id": "obj-39"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          640,
          235,
          45,
          22
         ],
         "id": "obj-40"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~ 1.",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          640,
          265,
          58,
          22
         ],
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0ga",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          640,
          295,
          80,
          22
         ],
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "== 1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          760,
          205,
          40,
          22
         ],
         "id": "obj-43"
        }
       },
       {
        "box": {
         "maxclass": "message",
         "text": "$1 50",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          760,
          235,
          45,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "line~",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          760,
          265,
          55,
          22
         ],
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "send~ #0gb",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          760,
          295,
          80,
          22
         ],
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "選單 0（四聲道）→ ga 為 1\n選單 1（binaural）→ gb 為 1",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          640,
          330,
          220,
          40
         ],
         "fontsize": 12,
         "id": "obj-47"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-17",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-20",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-11",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-11",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-27",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-27",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-27",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          1
         ],
         "destination": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
          0
         ],
         "destination": [
          "obj-36",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-36",
          0
         ],
         "destination": [
          "obj-32",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-38",
          0
         ],
         "destination": [
          "obj-39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-39",
          0
         ],
         "destination": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-41",
          0
         ],
         "destination": [
          "obj-42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-38",
          0
         ],
         "destination": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-43",
          0
         ],
         "destination": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-44",
          0
         ],
         "destination": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-45",
          0
         ],
         "destination": [
          "obj-46",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-408"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_monitor",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1765,
      90,
      22
     ],
     "id": "obj-409"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "四聲道（展場喇叭）",
      ",",
      "耳機",
      "binaural（電腦測試）"
     ],
     "patching_rect": [
      20,
      1795,
      170,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      350,
      556,
      260,
      22
     ],
     "id": "obj-410"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "監聽：用耳機測試請選 binaural\n（開檔時一定是四聲道）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1855,
      170,
      58.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      350,
      582,
      260,
      40
     ],
     "id": "obj-411"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_monsel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      1825,
      90,
      22
     ],
     "id": "obj-412"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      1765,
      60,
      22
     ],
     "id": "obj-413"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210,
      1795,
      40,
      22
     ],
     "id": "obj-414"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_monitor",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      210,
      1825,
      90,
      22
     ],
     "id": "obj-415"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive~ pre_1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      200,
      1665,
      96,
      22
     ],
     "id": "obj-416"
    }
   },
   {
    "box": {
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      200,
      1695,
      16,
      70
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      556,
      18,
      70
     ],
     "id": "obj-417"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive~ pre_2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      300,
      1665,
      96,
      22
     ],
     "id": "obj-418"
    }
   },
   {
    "box": {
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      300,
      1695,
      16,
      70
     ],
     "presentation": 1,
     "presentation_rect": [
      34,
      556,
      18,
      70
     ],
     "id": "obj-419"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive~ pre_3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      400,
      1665,
      96,
      22
     ],
     "id": "obj-420"
    }
   },
   {
    "box": {
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      1695,
      16,
      70
     ],
     "presentation": 1,
     "presentation_rect": [
      58,
      556,
      18,
      70
     ],
     "id": "obj-421"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive~ pre_4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      500,
      1665,
      96,
      22
     ],
     "id": "obj-422"
    }
   },
   {
    "box": {
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500,
      1695,
      16,
      70
     ],
     "presentation": 1,
     "presentation_rect": [
      82,
      556,
      18,
      70
     ],
     "id": "obj-423"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "輸出音量（面板音量之前）\n1 前左「家」 2 前右 3 後右 4 後左",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      610,
      1695,
      240,
      40
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      108,
      556,
      236,
      40
     ],
     "id": "obj-424"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⑤ 輸出與監聽",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      610,
      1745,
      240,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1280,
      610,
      540,
      20
     ],
     "id": "obj-425"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⑦ 視窗：打開子視窗、切換畫面（面板上的按鈕）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      880,
      1635,
      500,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-426"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "空間顯示",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      880,
      1665,
      120,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      228,
      635,
      96,
      26
     ],
     "id": "obj-427"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      880,
      1699,
      52,
      22
     ],
     "id": "obj-428"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_space",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      880,
      1729,
      102,
      22
     ],
     "id": "obj-429"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "總輸出與 FX",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1030,
      1665,
      120,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      770,
      466,
      122,
      26
     ],
     "id": "obj-430"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1030,
      1699,
      52,
      22
     ],
     "id": "obj-431"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_master",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1030,
      1729,
      109,
      22
     ],
     "id": "obj-432"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "感測讀值",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1180,
      1665,
      120,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      126,
      635,
      96,
      26
     ],
     "id": "obj-433"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t front",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1180,
      1699,
      52,
      22
     ],
     "id": "obj-434"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_open_sense",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1180,
      1729,
      102,
      22
     ],
     "id": "obj-435"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "編輯畫面",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1330,
      1665,
      120,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      1008,
      466,
      92,
      26
     ],
     "id": "obj-441"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "presentation 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1330,
      1699,
      114,
      22
     ],
     "id": "obj-442"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_patcher",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1330,
      1729,
      84,
      22
     ],
     "id": "obj-443"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_patcher",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1490,
      1665,
      84,
      22
     ],
     "id": "obj-444"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1490,
      1699,
      77,
      22
     ],
     "id": "obj-445"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⌘⌥E 切回操作面板",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1490,
      1729,
      200,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1108,
      470,
      140,
      20
     ],
     "id": "obj-446"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "操作面板的簡單畫面與進階（v1.16）：開檔只看左邊 620 寬；「進階 ▸」把視窗拉寬，看到原本全部的控制（往右移了 630）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1973.0,
      900,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-467"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cl_dataview.js",
     "numinlets": 1,
     "numoutlets": 0,
     "border": 0,
     "patching_rect": [
      20,
      2003.0,
      600,
      334
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      212,
      600,
      334
     ],
     "id": "obj-468"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "← 資料圖（cl_dataview.js）：實測 pH、預期範圍、差距、破碎度與走勢，讀 紀錄/即時資料.json（即時橋每分鐘寫）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      640,
      2003.0,
      600,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-469"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "進階 ▸",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      640,
      2043.0,
      86,
      26
     ],
     "presentation": 1,
     "presentation_rect": [
      430,
      8,
      86,
      26
     ],
     "id": "obj-470"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "◂ 收起",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1000,
      2043.0,
      86,
      26
     ],
     "presentation": 1,
     "presentation_rect": [
      522,
      8,
      88,
      26
     ],
     "id": "obj-471"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 10 40 1920 764, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      640,
      2083.0,
      330,
      22
     ],
     "id": "obj-472"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 40 40 660 712, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1000,
      2083.0,
      330,
      22
     ],
     "id": "obj-473"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      640,
      2123.0,
      77,
      22
     ],
     "id": "obj-474"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1000,
      2123.0,
      77,
      22
     ],
     "id": "obj-475"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_view",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      2043.0,
      80,
      22
     ],
     "id": "obj-476"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route advanced simple",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      1400,
      2073.0,
      160,
      22
     ],
     "id": "obj-477"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_view_adv",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1400,
      2103.0,
      100,
      22
     ],
     "id": "obj-478"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_view_simple",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1520,
      2103.0,
      110,
      22
     ],
     "id": "obj-479"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 10 40 1920 764, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      2173.0,
      330,
      22
     ],
     "id": "obj-480"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_view_adv",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      2143.0,
      100,
      22
     ],
     "id": "obj-481"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 40 40 660 712, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      2273.0,
      330,
      22
     ],
     "id": "obj-482"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_view_simple",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      2243.0,
      110,
      22
     ],
     "id": "obj-483"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1400,
      2203.0,
      77,
      22
     ],
     "id": "obj-484"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1400,
      2303.0,
      77,
      22
     ],
     "id": "obj-485"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-89",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-100",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-107",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-129",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-129",
      0
     ],
     "destination": [
      "obj-130",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-132",
      0
     ],
     "destination": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-135",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
      0
     ],
     "destination": [
      "obj-139",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      0
     ],
     "destination": [
      "obj-140",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-142",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-145",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      0
     ],
     "destination": [
      "obj-147",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-147",
      0
     ],
     "destination": [
      "obj-149",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-154",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      0
     ],
     "destination": [
      "obj-155",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      0
     ],
     "destination": [
      "obj-157",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-159",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-159",
      0
     ],
     "destination": [
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-162",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-164",
      0
     ],
     "destination": [
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-169",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      0
     ],
     "destination": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-174",
      0
     ],
     "destination": [
      "obj-175",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-176",
      0
     ],
     "destination": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      0
     ],
     "destination": [
      "obj-179",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-179",
      0
     ],
     "destination": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-181",
      0
     ],
     "destination": [
      "obj-182",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-182",
      0
     ],
     "destination": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-184",
      0
     ],
     "destination": [
      "obj-185",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-186",
      0
     ],
     "destination": [
      "obj-187",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      0
     ],
     "destination": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-189",
      0
     ],
     "destination": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-190",
      0
     ],
     "destination": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-193",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-193",
      0
     ],
     "destination": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      0
     ],
     "destination": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-197",
      0
     ],
     "destination": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-199",
      0
     ],
     "destination": [
      "obj-200",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-200",
      0
     ],
     "destination": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-202",
      0
     ],
     "destination": [
      "obj-203",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-203",
      0
     ],
     "destination": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-205",
      0
     ],
     "destination": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-206",
      0
     ],
     "destination": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-209",
      0
     ],
     "destination": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-210",
      0
     ],
     "destination": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-212",
      0
     ],
     "destination": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-214",
      0
     ],
     "destination": [
      "obj-215",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-215",
      0
     ],
     "destination": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-217",
      0
     ],
     "destination": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-219",
      0
     ],
     "destination": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-220",
      0
     ],
     "destination": [
      "obj-222",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-222",
      0
     ],
     "destination": [
      "obj-223",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-224",
      0
     ],
     "destination": [
      "obj-225",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      0
     ],
     "destination": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-227",
      0
     ],
     "destination": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-229",
      0
     ],
     "destination": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-230",
      0
     ],
     "destination": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-232",
      0
     ],
     "destination": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-234",
      0
     ],
     "destination": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-235",
      0
     ],
     "destination": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-237",
      0
     ],
     "destination": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-239",
      0
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-240",
      0
     ],
     "destination": [
      "obj-241",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-242",
      0
     ],
     "destination": [
      "obj-243",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-243",
      0
     ],
     "destination": [
      "obj-244",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-245",
      0
     ],
     "destination": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      0
     ],
     "destination": [
      "obj-247",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-250",
      0
     ],
     "destination": [
      "obj-249",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-252",
      0
     ],
     "destination": [
      "obj-251",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-258",
      0
     ],
     "destination": [
      "obj-259",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      4
     ],
     "destination": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-265",
      0
     ],
     "destination": [
      "obj-264",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      5
     ],
     "destination": [
      "obj-263",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-264",
      0
     ],
     "destination": [
      "obj-263",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-263",
      0
     ],
     "destination": [
      "obj-266",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      0
     ],
     "destination": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      1
     ],
     "destination": [
      "obj-273",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      2
     ],
     "destination": [
      "obj-274",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      3
     ],
     "destination": [
      "obj-275",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-287",
      0
     ],
     "destination": [
      "obj-288",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-294",
      0
     ],
     "destination": [
      "obj-295",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-291",
      0
     ],
     "destination": [
      "obj-297",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-293",
      0
     ],
     "destination": [
      "obj-298",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-298",
      0
     ],
     "destination": [
      "obj-299",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-295",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-300",
      0
     ],
     "destination": [
      "obj-301",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-307",
      0
     ],
     "destination": [
      "obj-308",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-304",
      0
     ],
     "destination": [
      "obj-310",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-306",
      0
     ],
     "destination": [
      "obj-311",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-311",
      0
     ],
     "destination": [
      "obj-312",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-308",
      0
     ],
     "destination": [
      "obj-313",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-313",
      0
     ],
     "destination": [
      "obj-314",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-320",
      0
     ],
     "destination": [
      "obj-321",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-317",
      0
     ],
     "destination": [
      "obj-323",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-319",
      0
     ],
     "destination": [
      "obj-324",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-324",
      0
     ],
     "destination": [
      "obj-325",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-321",
      0
     ],
     "destination": [
      "obj-326",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-326",
      0
     ],
     "destination": [
      "obj-327",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-333",
      0
     ],
     "destination": [
      "obj-334",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-330",
      0
     ],
     "destination": [
      "obj-336",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-332",
      0
     ],
     "destination": [
      "obj-337",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-337",
      0
     ],
     "destination": [
      "obj-338",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-334",
      0
     ],
     "destination": [
      "obj-339",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-339",
      0
     ],
     "destination": [
      "obj-340",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-346",
      0
     ],
     "destination": [
      "obj-347",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-343",
      0
     ],
     "destination": [
      "obj-349",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-345",
      0
     ],
     "destination": [
      "obj-350",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-350",
      0
     ],
     "destination": [
      "obj-351",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-347",
      0
     ],
     "destination": [
      "obj-352",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-352",
      0
     ],
     "destination": [
      "obj-353",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-359",
      0
     ],
     "destination": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-356",
      0
     ],
     "destination": [
      "obj-362",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-358",
      0
     ],
     "destination": [
      "obj-363",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-363",
      0
     ],
     "destination": [
      "obj-364",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-360",
      0
     ],
     "destination": [
      "obj-365",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-365",
      0
     ],
     "destination": [
      "obj-366",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-372",
      0
     ],
     "destination": [
      "obj-373",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-369",
      0
     ],
     "destination": [
      "obj-375",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-371",
      0
     ],
     "destination": [
      "obj-376",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-376",
      0
     ],
     "destination": [
      "obj-377",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-373",
      0
     ],
     "destination": [
      "obj-378",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-378",
      0
     ],
     "destination": [
      "obj-379",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-385",
      0
     ],
     "destination": [
      "obj-386",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-382",
      0
     ],
     "destination": [
      "obj-388",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-384",
      0
     ],
     "destination": [
      "obj-389",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-389",
      0
     ],
     "destination": [
      "obj-390",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-386",
      0
     ],
     "destination": [
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-391",
      0
     ],
     "destination": [
      "obj-392",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-398",
      0
     ],
     "destination": [
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-395",
      0
     ],
     "destination": [
      "obj-401",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-397",
      0
     ],
     "destination": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-402",
      0
     ],
     "destination": [
      "obj-403",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-399",
      0
     ],
     "destination": [
      "obj-404",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-404",
      0
     ],
     "destination": [
      "obj-405",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      0
     ],
     "destination": [
      "obj-408",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      1
     ],
     "destination": [
      "obj-408",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      2
     ],
     "destination": [
      "obj-408",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      3
     ],
     "destination": [
      "obj-408",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-409",
      0
     ],
     "destination": [
      "obj-410",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-410",
      0
     ],
     "destination": [
      "obj-412",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-413",
      0
     ],
     "destination": [
      "obj-414",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-414",
      0
     ],
     "destination": [
      "obj-415",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-416",
      0
     ],
     "destination": [
      "obj-417",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-418",
      0
     ],
     "destination": [
      "obj-419",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-420",
      0
     ],
     "destination": [
      "obj-421",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      0
     ],
     "destination": [
      "obj-423",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-427",
      0
     ],
     "destination": [
      "obj-428",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-428",
      0
     ],
     "destination": [
      "obj-429",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-431",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-431",
      0
     ],
     "destination": [
      "obj-432",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-433",
      0
     ],
     "destination": [
      "obj-434",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-434",
      0
     ],
     "destination": [
      "obj-435",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-441",
      0
     ],
     "destination": [
      "obj-442",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-442",
      0
     ],
     "destination": [
      "obj-443",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-444",
      0
     ],
     "destination": [
      "obj-445",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-470",
      0
     ],
     "destination": [
      "obj-472",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-471",
      0
     ],
     "destination": [
      "obj-473",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-472",
      0
     ],
     "destination": [
      "obj-474",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-473",
      0
     ],
     "destination": [
      "obj-475",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-476",
      0
     ],
     "destination": [
      "obj-477",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-477",
      0
     ],
     "destination": [
      "obj-478",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-477",
      1
     ],
     "destination": [
      "obj-479",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-481",
      0
     ],
     "destination": [
      "obj-480",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-483",
      0
     ],
     "destination": [
      "obj-482",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-480",
      0
     ],
     "destination": [
      "obj-484",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-482",
      0
     ],
     "destination": [
      "obj-485",
      0
     ]
    }
   }
  ]
 }
}
