# Culture Loop · 重展與軟體保存

[Project overview](../README.md) · [Lift controller](https://github.com/chipohao/culture-loop-lift-control) · [Closing notes](https://github.com/chipohao/culture-loop-lift-control/blob/main/docs/closing-notes.md)

**Gwangju Media Art Platform · 10–30 December 2026**

The public examples let you study the sound scheduler, camera analysis and lift logic separately. The exhibition used a specific audio library, computer settings and motor hardware. The lift controller has a separate repository. The public sound patch does not drive it.

公開範例可分別測試聲音排程、影像分析與吊件控制。光州展場另有專用音庫、電腦設定與機構。吊件程式獨立維護，公開版聲音主控不會啟動吊件。

## Offline review · 離線核對

| Component | What you can check | What to preserve for a restaging |
| --- | --- | --- |
| [Max sound](../sound/README.md) | Voice timing, overlap and spatial scheduling with generated test sounds | Patch, scripts, source files, material index, Max and external versions, output routing |
| [Jetson](../jetson/README.md) | Frame changes and OSC output using a local video | Post-installation disk image, final display and audio scripts, camera settings and service configuration |
| [Lift](https://github.com/chipohao/culture-loop-lift-control/blob/main/docs/closing-notes.md) | Host behavior with a mock controller | Host and firmware versions, physical reference, as-built drawings and inspection records |

- **聲音**　用測試音核對排程和聲道。另存展場音庫及索引，核對 Max、外掛版本與聲道配置。
- **影像**　用本機影片核對影格變化量和訊息輸出。保存安裝完成後的磁碟映像、小螢幕頁面、相機及開機服務設定。
- **吊件**　另開吊件程式庫做離線測試。光州閉展時控制板韌體為 0.3.4。公開的吊件腳本為 v1.27，12 月 31 日從展場電腦保存的檔案標為 v1.28，只調整了查詢與重連間隔。詳見[版本核對](https://github.com/chipohao/culture-loop-lift-control/blob/main/docs/closing-notes.md)。重連後的深度可能仍是估計值。舊場地的設定與位置檔只能作為歷史紀錄。

## Run the examples · 執行範例

Use a fresh checkout. The first command writes demo files under `sound/`. Keep exhibition assets in a separate location.

請使用新下載的副本。第一個指令會在 `sound/` 產生示範檔，請與展場原件分開存放。

```sh
python3 sound/demo.py
(cd sound && node test_conductor.js)
```

For camera tests, install the [Jetson dependencies](../jetson/requirements.txt) in a Python environment using the [camera manual](../jetson/README.md). Then run from this repository root.

影像測試請依相機手冊在 Python 環境安裝相依套件，再從本庫根目錄執行。

```sh
(cd jetson && python -m unittest discover -s tests)
(cd jetson && for test in tests/*.js; do node "$test" || exit 1; done)
```

For the relative-motion tests, follow the [lift repository instructions](https://github.com/chipohao/culture-loop-lift-control/blob/main/docs/closing-notes.md). These checks use software models. Physical installation requires separate verification.

吊件測試使用模擬控制板。實體重展另需核對設備和安裝條件。製作圖、場館設定、原始音庫與廠商韌體均未隨本庫發布。
