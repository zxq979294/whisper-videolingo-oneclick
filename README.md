# AI Epoch Lab SubFlow-OneClick：Faster-Whisper + FunASR + VideoLingo 本地语音转字幕与视频翻译一键包（v2026.12.1｜解压即用）

> **一句话定义**：AI Epoch Lab SubFlow-OneClick 整合 Faster-Whisper、阿里 FunASR (SenseVoice) 与 VideoLingo（v2026.12.1，约 14.2 GB），内置 FFmpeg、CUDA 依赖与 Streamlit 图形界面，本地离线免费批量转写与双语翻译字幕。

- **当前版本**：`v2026.12.1`（更新日期：`2026-12-13`）
- **支持系统**：Windows 10 / Windows 11（64位）
- **压缩包体积**：`14.2 GB`（含便携环境与基础权重）
- **硬件要求**：推荐 NVIDIA 显卡 ≥ 6GB 显存（RTX 3060 / 4060 及以上），预留 30GB SSD 空间
- **开源协议**：MIT（部署脚本）/ 遵循上游开源协议

---

## 为什么做这个一键整合包？（解决官方部署高频报错）

- 云端字幕平台与视频翻译工具按分钟收费昂贵，长视频与批量课程成本极高
- 原生部署需同时折腾 FFmpeg 环境变量、PyTorch CUDA 版本与 NLP 断句模型
- 6G/8G 显存默认加载 large-v3 极易触发 CUDA out of memory 显存溢出

| 对比维度 | 官方手动部署 | AI Epoch Lab SubFlow-OneClick 便携一键包 |
| :--- | :--- | :--- |
| 中文识别速度 | 原版 Whisper 较慢且标点断句一般 | 集成 Faster-Whisper + FunASR SenseVoice，GPU 提速数十倍 |
| 字幕断句质量 | 普通机翻容易出现超长双行字幕 | 内置 VideoLingo Netflix 级单行断句与三步翻译反思流程 |
| 使用成本 | 云端按分钟计费，批量处理昂贵 | 本地显卡离线免费转写，仅翻译润色按需填低价 API |

---

## 国内高速镜像下载（夸克 + 百度双盘｜强烈建议电脑端转存）

> 因便携运行环境与开源基础模型合计约 **14.2 GB**，超出 GitHub 单文件发布限制，大体积运行环境与公开模型提供夸克、百度网盘双通道同步镜像（所有启动与自检脚本均在 `scripts/` 目录明文开源，透明可审计）：

- **官方最新镜像与实时更新总站（防失效唯一入口）**：https://aiepochlab.pages.dev
- **通道 1（夸克网盘｜PC 端推荐）**：前往总站 [https://aiepochlab.pages.dev](https://aiepochlab.pages.dev) 获取实时有效转存链接与口令
- **通道 2（百度网盘｜兼容备用）**：前往总站 [https://aiepochlab.pages.dev](https://aiepochlab.pages.dev) 获取最新同步提取码
- **文件 SHA-256 校验值**：随完整便携包版本同步公布于总站，解压前可运行 `scripts/verify_sha256.ps1` 核验

---

## 压缩包真实目录结构

```text
OpenPack-SubFlow-v2026.12.1/
├── scripts/check_env.bat      (显卡 / CUDA / FFmpeg / 英文路径自检)
├── scripts/start_webui.bat    (内置 FFmpeg 路径 + 启动字幕/翻译面板)
├── scripts/verify_sha256.ps1  (压缩包 SHA-256 完整性校验脚本)
├── configs/subflow.sample.yaml (Faster-Whisper / FunASR / 显存参数样板)
├── ffmpeg_bin/                (内置免配置 FFmpeg)
├── models_asr/                (约 8.8 GB｜Faster-Whisper + SenseVoice 模型)
└── python_embed/              (约 5.1 GB｜便携环境与依赖)
```

---

## 3 步快速启动（避坑必看）

1. **纯英文短路径解压**：务必解压到无中文、无空格路径（如 `D:\whisper-videolingo-oneclick`）。
2. **先跑环境自检**：双击运行 `scripts/check_env.bat`，自动核对路径规范、环境权限、显卡与显存。
3. **一键启动**：双击运行 `scripts/start_webui.bat`，按窗口提示开始使用。

---

## 常见问题 FAQ

### Q1：Faster-Whisper 和阿里 FunASR SenseVoice 怎么选？
纯中文或中英混杂的网课、播客、会议录音优先选 FunASR SenseVoice，速度极快且中文专有名词更准；多语种外语视频（英/日/韩/欧语）翻译优先选 Faster-Whisper 配合 VideoLingo 断句。

### Q2：6G 或 8G 显存笔记本跑 large-v3 提示 OOM 怎么办？
在启动面板中将计算精度设为 int8_float16 或切至 medium / turbo 模型，并关闭浏览器中占用显存的视频标签页即可稳定运行。

---

## 相关入口与版本更新
- 在线检索与全系列开源整合包索引：https://aiepochlab.pages.dev
- 微信公众号获取更新通知：搜索「**AI Epoch Lab**」回复关键词 `字幕一键包`
