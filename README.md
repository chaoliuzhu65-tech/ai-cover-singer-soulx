# 🎤 AI Cover Singer - 智能翻唱工具

> 让AI用任意歌手的声音唱任意歌曲｜一键安装｜支持全平台

[English](README_en.md) | 中文

## ✨ 功能特点

- 🎙️ **声音克隆**：3-5秒声音样本 → 克隆任意音色
- 🎵 **AI翻唱**：保留原唱旋律骨架，只替换人声音色  
- 🖥️ **多端支持**：NVIDIA GPU / Mac M系列 / CPU
- 📦 **一键安装**：Bash脚本全自动配置
- 🔄 **双引擎**：SoulX-Singer（主引擎）+ RVC（备选）

## 🚀 快速开始

### 一键安装

```bash
git clone https://github.com/YOUR_USERNAME/ai-cover-singer-soulx.git
cd ai-cover-singer-soulx
bash scripts/install.sh
```

### 30秒上手

```bash
# 激活环境
conda activate ai-cover

# 生成翻唱（3个参数搞定）
bash scripts/cover_song.sh \
  --voice-ref "你的声音样本.wav" \
  --song-ref "目标歌曲.mp3" \
  --output "我的翻唱版.mp3"
```

## 📋 准备素材

### 声音样本要求
- ⏱️ 时长：3-30秒（越长效果越精准）
- 🎧 音质：清晰无混响，人声突出
- 📻 内容：说话/唱歌均可（唱歌效果更好）

### 歌曲文件要求
- 🎵 格式：MP3 / WAV / OGG
- 🎤 内容：包含人声的歌曲（纯音乐效果差）
- ⏱️ 时长：任意（建议3-5分钟）

## 🎯 使用场景

| 场景 | 示例 |
|------|------|
| 娱乐翻唱 | 用自己声音唱偶像的歌 |
| 创意混搭 | "这首歌原来是这样唱的" |
| 原创演绎 | 写歌后用AI歌手演绎demo |
| 内容创作 | 短视频/播客配乐 |

## ⚙️ 系统要求

| 配置 | 最低 | 推荐 |
|------|------|------|
| GPU | GTX 1060 4GB | RTX 3060 8GB+ |
| 内存 | 8GB | 16GB+ |
| 存储 | 10GB | 20GB+ |
| 系统 | Ubuntu 18.04+ / MacOS 12+ / Windows 10+ |  |

## 📖 详细文档

完整文档：[SKILL.md](SKILL.md)

包含：
- 完整安装指南
- Python API 使用
- Web UI 使用
- 版权合规说明
- 常见问题

## ⚠️ 版权声明

本工具仅供技术研究和创意娱乐使用。使用请遵守：

1. 🔒 仅克隆您有权使用的声音
2. 📝 翻唱作品请使用原创歌词
3. 💰 不建议用于商业牟利
4. ✅ 推荐：保留旋律 + 原创歌词 = 全新作品

## 🐛 常见问题

**Q: 显存不足？**
```bash
export CUDA_VISIBLE_DEVICES=0  # 指定单卡
```

**Q: 音频有杂音？**
```bash
# 音频预处理
ffmpeg -i input.mp3 -ar 44100 -ac 2 output.wav
```

**Q: 音高不对？**
```bash
# 音高调整（-5到+5半音）
bash scripts/cover_song.sh --pitch +2 ...
```

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可

MIT License

## 🦞 背景

本项目由**德胧AI龙虾军团**开发维护。
隶属于德胧集团 AI Native 战略，用AI技术赋能体验消费领域创新。

---

**如果这个项目对您有帮助，请给我们一个 ⭐！**
