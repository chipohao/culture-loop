# Culture Loop · Sound and Jetson

**Lythologies · Gwangju Media Art Platform, South Korea · 2026**

[Restaging guide · 重展與保存](docs/restaging.md) · [Max sound manual](sound/README.md) · [Jetson camera manual](jetson/README.md) · [Lift control](https://github.com/chipohao/culture-loop-lift-control) · [MIT license](LICENSE)

<p>
  <img src="docs/images/gallery.webp" width="62.4%" alt="Suspended translucent sculpture and pool of light in the dark gallery">
  <img src="docs/images/display.webp" width="26.4%" alt="A close view of the vessel and the data display below it">
</p>

In *Culture Loop*, recorded voices break into overlapping fragments and move among four speakers. A camera watches the vessel. As the image changes, an NVIDIA Jetson sends motion readings to Max, where they vary the frequency of bubble sounds. A separate control sets how finely the voices break apart.

《培養迴路》將語音切成長短不一的片段，在四支喇叭之間移動。Jetson 小型電腦分析攝影機畫面，把相鄰影格的變化量傳給 Max，調整氣泡聲出現的頻率。語音的破碎程度可另外調整。

## Try the software

1. [Download the source](https://github.com/chipohao/culture-loop/archive/refs/heads/main.zip) and extract the whole folder. With Python 3, run `python3 sound/demo.py` from the project root. It makes eight quiet test sounds and a control curve locally.
2. Open [CultureLoop_主控.maxpat](sound/CultureLoop_主控.maxpat) in Max 9. Start with monitor levels low. Follow the [sound manual](sound/README.md) to try the fragmentation slider.
3. To add motion, follow the [Jetson manual](jetson/README.md). It includes an offline video example that also runs on a laptop. The camera sends OSC messages to UDP port 9134.
4. For the moving sculpture, see the separate [lift controller and offline simulator](https://github.com/chipohao/culture-loop-lift-control). The public sound patch runs independently and does not move a motor.

解壓縮後，在專案根目錄執行 `python3 sound/demo.py`。以 Max 9 開啟聲音主控，先調低監聽音量，再試著推動破碎度推桿。攝影機分析可使用自己的影片測試。吊件模擬器另附於控制程式庫，公開版聲音主控不會驅動實體吊件。

## Source map

| Component | Start here | What to look for |
| --- | --- | --- |
| Sound scheduling | [cl_conductor.js](sound/cl_conductor.js) | Fragment duration, voice overlap, spatial movement and camera input |
| Signal processing | [Voice](sound/cl_voice.maxpat) · [Stretch](sound/cl_stretch.maxpat) · [Ducking](sound/cl_duck.gendsp) | Playback, time stretching and foreground level control |
| Camera | [Observation](jetson/cultureloop_camera.py) · [OSC](jetson/osc_output.py) | Region statistics, frame differences and the message format |
| Local audio on Jetson | [Preview renderer](jetson/render_liquid_preview.py) · [Synthesis](jetson/liquid_noise_dsp.py) | An offline noise texture without a sound card |

## Credits and license

*Culture Loop* (2026) by Lythologies — Rae Hsu 徐叡平 and Po-Hao Chi 紀柏豪. [Artwork and exhibition](https://sonicsensorylab.art/works/culture-loop/) · [中文作品介紹](https://sonicsensorylab.art/zh/works/culture-loop/)

The [MIT license](LICENSE) covers the original software and documentation in this repository. Exhibition photographs remain with their rights holders. Original voice recordings, exhibition audio, model weights and venue settings are omitted. Max, Spat5 and other third-party software retain their own licenses.

本庫自製程式與文件採 MIT 授權。展場照片的權利由原權利人保留。原始人聲、展場音檔、模型權重與現場設定未隨程式發布。第三方軟體依各自授權使用。
