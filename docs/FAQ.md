# 常见问题与 Windows 报错排查手册（FAQ）

> 适用项目：`OpenPack-CN SubFlow-OneClick`（Faster-Whisper + FunASR SenseVoice + VideoLingo）

### Q1：Faster-Whisper 和阿里 FunASR (SenseVoice) 中文识别怎么选？
- **纯中文 / 中英混杂网课、会议、播客**：优先选 **FunASR SenseVoice**，GPU 下可达数十倍实时速度，中文专有名词与标点自然度极佳。
- **英/日/韩/多语种外语视频 + 双语字幕翻译**：优先选 **Faster-Whisper（`large-v3-turbo` 或 `large-v3`）+ VideoLingo**，配合三步翻译与单行智能断句效果最稳。

### Q2：6G 或 8G 显存笔记本跑 `large-v3` 提示 `CUDA out of memory`（OOM）怎么办？
1. 在 `configs/subflow.sample.yaml` 或 WebUI 中把精度从 `float16` 改为 **`int8_float16`**（显存占用几乎减半，精度损失极小）；
2. 将模型切为 **`large-v3-turbo`** 或 **`medium`**；
3. 开启 `vad_filter: true` 跳过静音段，并关闭浏览器中占用显存的视频标签页。

### Q3：启动时提示 `FileNotFoundError: ffmpeg` 或合并字幕失败？
说明系统环境变量缺少 FFmpeg。不要直接双击内部子脚本，统一通过 `scripts/start_webui.bat` 启动——它会自动把内置 `ffmpeg_bin\` 注入当前进程 `PATH`。

### Q4：为什么提示路径错误或中文文件名压制字幕乱码？
Windows 下 FFmpeg 字幕滤镜与 Python 路径对中文及空格极敏感。整合包务必解压到类似 `D:\subflow-pack` 的纯英文短路径，待处理视频也建议用英文或数字命名（如 `video_01.mp4`）。

### Q5：本地离线转写还要花钱买 API 吗？
**纯语音转字幕（导出 SRT）完全离线免费**，零 API 消耗；只有开启 VideoLingo 的“大模型三步意译 + 术语统一”时，才需按需在本地界面填入低价大模型 API Key（几块钱即可翻译几十小时视频）。

### Q6：如何验证 14.2 GB 整合包没有分卷损坏或被篡改？
下载完成后右键使用 PowerShell 运行 `scripts/verify_sha256.ps1`，比对输出值与 `README.md` 公布的 `SHA-256` 一致即可。
