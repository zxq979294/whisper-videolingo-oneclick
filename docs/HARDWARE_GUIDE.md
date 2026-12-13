# 硬件配置与显存适配对照表（HARDWARE GUIDE）

> 适用项目：`OpenPack-CN SubFlow-OneClick`（Windows 10/11 64 位）

| 电脑配置档位 | 推荐引擎与模型 | 推荐精度 | 典型体验与建议 |
| :--- | :--- | :---: | :--- |
| **纯 CPU（16GB 内存）** | FunASR SenseVoice / Whisper `small` | `int8` | 可离线转文字，速度约 0.5–2x 实时；建议处理 30 分钟以内音频 |
| **入门独显（NVIDIA 6GB 显存）** | FunASR / Faster-Whisper `medium` 或 `large-v3-turbo` | `int8_float16` | 开启 `vad_filter=true`，关闭其他占显存程序，稳定不 OOM |
| **主流独显（NVIDIA 8GB–12GB，RTX 3060/4060）** | Faster-Whisper `large-v3-turbo` + VideoLingo 全流程 | `int8_float16` / `float16` | 最具性价比档位，1 小时视频通常数分钟内完成转写与字幕切分 |
| **高配独显（NVIDIA 16GB–24GB / 50 系）** | Faster-Whisper `large-v3` + AI 配音全套 | `float16` | 可开启全套双语翻译 + 本地克隆配音压制；RTX 50 系请升级最新驱动 |

## 磁盘与路径要求
- 压缩包体积约 **14.2 GB**，连同解压、缓存与导出视频，建议预留 **≥ 30–50 GB** 固态硬盘（SSD）空间。
- 必须解压到纯英文无空格目录（如 `D:\subflow-pack`）。
