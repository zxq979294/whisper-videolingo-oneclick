# 更新日志（CHANGELOG）

## [v2026.12.1] - 2026-12-13
### 新增
- 初始化 `OpenPack-CN SubFlow-OneClick`（Faster-Whisper + FunASR + VideoLingo）Windows 便携部署脚本与文档骨架。
- 新增 `scripts/check_env.bat`：自动校验纯英文路径、NVIDIA 显存、FFmpeg 存在性、Python 3.10–3.12 与 ≥30GB 磁盘空间。
- 新增 `scripts/start_webui.bat`：自动注入内置 `ffmpeg_bin` 路径并配置国内镜像源，支持 VideoLingo WebUI 与 Faster-Whisper 极速离线出 SRT 双模式。
- 新增 `scripts/verify_sha256.ps1`、`configs/subflow.sample.yaml`、`docs/FAQ.md` 与 `docs/HARDWARE_GUIDE.md`。
