# AI翻唱歌手技能 (ai-cover-singer-soulx)

> 让AI用任意歌手的声音唱任意歌曲｜一键安装｜支持全平台｜MIT协议

## 核心能力

- **歌声克隆**：3-5秒声音样本 → 克隆任意音色
- **AI翻唱**：保留原唱旋律骨架，只替换人声音色
- **支持格式**：MP3/WAV/OGG → 输出MP3
- **适用场景**：翻唱热歌、创作原创歌曲、打造AI歌手分身

## 技术方案

| 方案 | 工具 | 特点 | 推荐度 |
|------|------|------|--------|
| **推荐主方案** | SoulX-Singer | 80%人耳分不清，效果最佳 | ⭐⭐⭐⭐⭐ |
| 备选方案 | RVC (Retrieval-Based Voice Conversion) | 开源免费，需GPU | ⭐⭐⭐⭐ |
| 云端备选 | Replicate/ fal.ai | API调用，无需安装 | ⭐⭐⭐ |

## 前置要求

### 硬件要求
- **SoulX-Singer**：NVIDIA GPU（显存≥4GB）/ 或 Mac（M系列芯片）
- **RVC**：NVIDIA GPU（显存≥4GB）

### 软件要求
- Python 3.10+
- Git
- CUDA 11.8+（GPU用户）

## 一键安装（Linux/Ubuntu）

```bash
# 克隆本仓库
git clone https://github.com/YOUR_USERNAME/ai-cover-singer-soulx.git
cd ai-cover-singer-soulx

# 运行一键安装脚本
bash scripts/install.sh
```

安装脚本会自动：
1. 创建 Python 3.10 conda 环境
2. 安装 PyTorch + CUDA
3. 下载 SoulX-Singer 模型
4. 下载 RVC pretrained models
5. 安装音频处理工具（ffmpeg, soundfile）

## 快速开始

### 方式1：命令行使用

```bash
# 激活环境
conda activate soulx-singer

# 克隆歌手声音 + 翻唱歌曲
bash scripts/cover_song.sh \
  --voice-ref "path/to/voice_sample.wav" \
  --song-ref "path/to/song.mp3" \
  --output "output_cover.mp3"
```

### 方式2：Python API使用

```python
from soulx_singer import VoiceCloner, CoverGenerator

# 克隆声音
cloner = VoiceCloner()
voice_model = cloner.clone("path/to/voice_sample.wav", voice_id="my_singer")

# 生成翻唱
generator = CoverGenerator(voice_model)
audio = generator.cover(
    song_audio="path/to/song.mp3",
    output="my_cover.mp3"
)

print(f"翻唱完成！文件：{audio}")
```

### 方式3：Web UI（Gradio）

```bash
conda activate soulx-singer
python webui.py
# 访问 http://localhost:7860
```

## 目录结构

```
ai-cover-singer-soulx/
├── SKILL.md              # 本文件
├── README.md             # GitHub说明
├── scripts/
│   ├── install.sh       # 一键安装脚本
│   ├── clone_voice.sh   # 声音克隆脚本
│   ├── cover_song.sh    # 翻唱歌曲脚本
│   └── webui.sh         # 启动Web界面
├── src/
│   ├── __init__.py
│   ├── voice_cloner.py  # 声音克隆核心
│   ├── cover_gen.py     # 翻唱生成核心
│   └── utils.py         # 音频处理工具
├── models/              # 模型文件（安装后下载）
└── examples/           # 示例音频
```

## 使用示例

### 示例1：克隆明星声音唱周杰伦

```bash
# 1. 准备素材
#    - voice_sample.wav：明星3-5秒清晰人声
#    - song.mp3：周杰伦歌曲

# 2. 执行翻唱
bash scripts/cover_song.sh \
  --voice-ref "./examples/jay_chou_sample.wav" \
  --song-ref "./examples/horse_marble.mp3" \
  --output "./output/jay_sings_horse_marble.mp3"
```

### 示例2：用Python定制

```python
from soulx_singer import CoverGenerator

gen = CoverGenerator()

# 保留伴奏，只换人声
result = gen.cover_only_vocal(
    voice_ref="my_singer.wav",
    song="target_song.mp3",
    output="ai_singer_version.mp3",
    pitch_shift=0,  # 音高调整（半音）
    clarity=0.8     # 人声清晰度
)
```

## 版权合规

⚠️ **重要声明**

本工具仅供技术研究和创意娱乐使用。使用时请遵守：

1. **仅克隆您有权使用的声音**（自己的声音、已授权的声音）
2. **翻唱作品请使用原创歌词或已获授权歌词**
3. **不建议用于商业牟利**，除非您拥有完整的词曲版权
4. **推荐做法**：保留旋律骨架 + 创作原创歌词 = 全新作品

```python
# 合规示例：原创歌词 + 保留旋律
lyrics = """
《AI新声》
这声音穿越时空
唱出我的梦
科技与音乐交融
创造新的可能
"""
```

## 常见问题

### Q: 显存不足怎么办？
```bash
# 降低批量大小
export BATCH_SIZE=1
```

### Q: 生成的音频有杂音？
```bash
# 使用降噪处理
python -m src.utils denoise input.wav output.wav
```

### Q: 音高不对怎么办？
```bash
# 使用pitch调整（-5到+5半音）
bash scripts/cover_song.sh --pitch +2 ...
```

### Q: 没有GPU怎么办？
使用云端API（RVC-web、Replicate）

## 模型下载

安装脚本会自动下载所需模型。如需手动下载：

| 模型 | 大小 | 用途 |
|------|------|------|
| SoulX-Singer-v1.0 | ~2GB | 主模型 |
| RVC-pretrained | ~400MB | 预训练模型 |
| Hubert-2 | ~1GB | 声音特征提取 |

## 性能参考

| 硬件 | 生成速度 | 音质 |
|------|----------|------|
| RTX 4090 | ~10秒/分钟 | ⭐⭐⭐⭐⭐ |
| RTX 3060 | ~30秒/分钟 | ⭐⭐⭐⭐ |
| Mac M1 Pro | ~1分钟/分钟 | ⭐⭐⭐⭐ |
| CPU (i9) | ~5分钟/分钟 | ⭐⭐⭐ |

## 更新日志

### v1.0.0 (2026-04-19)
- 初始版本
- 支持 SoulX-Singer
- 支持 RVC
- 提供命令行/Web UI 两种方式

---

**贡献者**：德胧AI龙虾军团 🦞
**许可**：MIT License
**版本**：v1.0.0
