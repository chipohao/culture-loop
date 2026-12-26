# Jetson manual · Camera and audio

[Project overview](../README.md) / [Max sound manual](../sound/README.md)

## Analyse a video on a laptop

Use Python 3.11 for the desktop example. Start in this directory and substitute the path of a video you can use. A camera, GPU and model are optional.

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python cultureloop_camera.py --video input.avi --headless --output runs
```

Open the newest `runs/<timestamp>/observations.csv`. Each row contains brightness, colour, contrast and motion for the selected region. Motion is the mean absolute difference between consecutive grayscale frames divided by 255. The first frame has no prior observation. Offline playback reads as fast as the computer permits, so a short clip may yield just one OSC packet.

可先以筆電和自己的影片測試。開啟最新一筆 observations.csv，即可查看亮度、色彩、對比與相鄰影格的變化量。第一格沒有可比較的前一格。程式會以電腦能處理的速度讀完影片。

## Connect to Max

On Jetson Linux, use a Python environment with NumPy, SciPy and the OpenCV build supplied with JetPack when available. Check imports before installing another OpenCV build. Set the camera path to match your own V4L2 device.

```sh
python3 -c 'import cv2, numpy, scipy'
python3 cultureloop_camera.py --device /dev/video0 --headless --duration 10 --output runs
```

Open the Max patch first. Add `--osc-to 127.0.0.1:9134` to either command for a receiver on the same machine. For a separate computer on a trusted network, replace the loopback address with its address. The camera sends a JSON string via Open Sound Control (OSC) over UDP at `/cultureloop/jetson/sample`. A minimal example is shown below.

```json
{"v":1,"session":"demo","seq":2,"source":"video","vision":{"motion":0.035,"brightness":117},"attenuation":null}
```

The default region covers the central 60% of each dimension. Use `--roi` with normalized x, y, width and height separated by commas. Relative attenuation is a visual comparison that depends on the lighting, the reference area and a baseline. It cannot establish a chemical concentration. The [sender](osc_output.py) and [Max receiver helper](max/jetson_receiver.js) document the packet format. The sound patch reads the same packet directly.

Jetson 可透過 OSC 將影像特徵送到 Max 的 UDP 9134 埠。若兩者分屬不同電腦，請將範例中的本機位址換成接收端位址。相對衰減值受光線、參照區和基準畫面影響，不能直接換算為化學濃度。

## Audio and tests

```sh
python render_liquid_preview.py --seconds 3 --output preview.wav
python -m unittest discover -s tests
for test in tests/*.js; do node "$test" || exit 1; done
```

The preview renders noise to a local WAV without playing it. The JavaScript tests require Node.js. [Pink](pink_noise_dsp.py), [liquid](liquid_noise_dsp.py) and [undercurrent](undercurrent_dsp.py) DSP modules are independent of the camera command. The Linux ALSA utilities target a specific USB adapter. The live runner changes mixer volume and unmutes that device. Review its configuration before using it. Optional TensorRT code needs your own compatible runtime and engine.

離線預覽只寫入 WAV。實機音訊程式會調整 USB 音效卡音量並解除靜音，執行前請先確認硬體與設定。一般影像分析不需要模型。
