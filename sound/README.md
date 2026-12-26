# Sound manual · Max 主控

[Project overview](../README.md) / [Camera input](../jetson/README.md)

## First playback

Use Cycling ’74 Max 9 with Gen, Python 3.9 or newer, and an audio interface. Keep the patch, its JavaScript files and Gen patches together. Close other editions of Culture Loop in this Max session because they share named buses.

1. From this directory, run `python3 demo.py` once. The script writes eight deterministic, seven-second mono noise files at 48 kHz, a material list and a simulated control curve. It refuses to replace an existing bank.
2. Lower your monitor volume. Open [CultureLoop_主控.maxpat](CultureLoop_主控.maxpat). The patch loads the material list from its own directory. Check the Max console if no material appears.
3. For four speakers, map outputs 1–4 in Audio Status. For headphone monitoring, install the separate IRCAM Spat5 package for `spat5.virtualspeakers~`, then select the headphone mode on outputs 1–2. Enable DSP with the speaker button. The initial master level is −24 dB.
4. Check the manual control (手動) and move the fragmentation slider (破碎度) from 0 toward 1. Listen for shorter, overlapping grains. The demo uses filtered noise in place of each voice, so you can hear the envelopes and spatial routing.
5. For a repeatable sweep, turn manual mode off, choose 模擬資料, select demo, set playback speed to ×60 and press 播放. The test curve rises from 0 to 1 and returns in about a minute. It contains no sensor observations.

在本目錄執行 `python3 demo.py`，用 Max 9 開啟主控。先調低監聽音量，設定四聲道輸出，再開啟 DSP。耳機模式另需 Spat5。勾選手動，將破碎度由 0 推到 1，聆聽片段長度和重疊的變化。取消手動，改用模擬資料，以 60 倍速播放 demo，可在約一分鐘內聽完整段測試。

## Inputs and material

- [cl_conductor.js](cl_conductor.js) schedules voice fragments and texture events. Its camera input accepts one JSON string at `/cultureloop/jetson/sample` on UDP 9134. Use a trusted network. The patch ignores old sequence numbers within a session and gradually reduces the camera contribution after a five-second gap.
- The camera motion value increases the bubble event rate. A valid relative attenuation value lowers the filter cutoff. Manual fragmentation remains independent of the camera. Optional display panels that rely on gallery logs stay blank without those local files.
- The Smart Citizen display is off by default. To enable polling for your own device, put a positive integer in the `device` field of a local `感測設定.json` file in this directory. Keep local settings out of version control.
- To try your own audio, start with a copy of the generated bank. In `cl_material.json`, match the relative file path, duration in seconds (`dur`), gain and onset times in seconds to your licensed clips. Preserve theme codes and unique IDs. Restart the patch to reload the list.
- [cl_voice.maxpat](cl_voice.maxpat) and [cl_stretch.maxpat](cl_stretch.maxpat) handle playback. The Gen patches provide [tape drift](cl_tapedrift.gendsp), [ducking](cl_duck.gendsp) and [output dynamics](cl_dyn.gendsp).

相機資料影響氣泡聲與濾波。手動推桿可獨立改變語音破碎度。預設關閉 Smart Citizen 連線。要替換測試素材，請使用有權使用的音檔，在清單更新相對路徑、秒數、增益及起音點，重開主控後生效。

## Check the scheduler without Max

After generating the demo, run `node test_conductor.js` with Node.js 18 or newer. It runs the real scheduler with a simulated clock, Max messaging stubs and local files. It checks manual control, camera input, the ramp and playback events. Listening tests still require Max and audio hardware.
