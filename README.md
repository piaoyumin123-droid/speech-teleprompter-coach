# Speech Teleprompter Coach · 韩语发表实时语音跟随提词器与 5 维打分教练

> **English**: A zero-backend, single-HTML-file real-time speech teleprompter and delivery coach using the browser's Web Speech API (`ko-KR`) and Web Audio API for live progress tracking and 5-dimension scoring.  
> **中文**：零后端单文件实时语音跟随提词器与演讲教练，基于浏览器原生 Web Speech API（`ko-KR`）与 Web Audio API 实现滑动窗口模糊匹配跟读与 5 维量化打分。

---

## ✨ Features / 核心功能

- **Live Voice Tracking / 实时语音跟随**: Uses `ko-KR` continuous speech recognition + sliding-window fuzzy matching to lock onto your current sentence and auto-scroll smoothly. / 实时语音识别与滑动窗口模糊匹配，自动锁定当前句并平滑滚动。
- **Silence & Volume Monitoring / 停顿与音量监测**: Measures RMS audio levels and detects long pauses (>2.5s) via Web Audio API. / 实时监测音量电平并标记超过 2.5 秒的卡壳停顿。
- **5-Dimension Scoring Report / 5 维量化复盘**: Scores content accuracy, fluency, speaking pace, volume stability, and duration on a 100-point scale. / 输出内容准确度、流利度、语速、音量与时长 5 维 100 分制报告。

## 🚀 Quick Start / 快速启动

Open `index.html` directly in Chrome (or run `./start.command` on macOS) and grant microphone permission.  
在 Chrome 中直接打开 `index.html`（或在 macOS 双击 `start.command`）并授权麦克风即可开始练习。
