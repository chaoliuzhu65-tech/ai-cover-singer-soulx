# 🎤 AI Cover Singer v2.0 - 智能翻唱与原创歌曲生成工具

> **版本：2.0 | 更新：2026-04-19**
> 让AI用任意歌手的声音唱任意歌曲 ｜ 一键安装 ｜ 支持全平台 ｜ MIT协议

[English](README_en.md) | 中文

## ✨ 功能特点（v2.0全面升级）

| 功能 | 说明 | 新增 |
|------|------|------|
| 🎙️ **声音克隆** | 3-5秒声音样本 → 克隆任意音色 |  |
| 🎵 **AI翻唱** | 保留原唱旋律骨架，只替换人声音色 |  |
| 🎼 **原创歌曲生成** | MiniMax Music Generate + 原创歌词 | 🆕 |
| 🎬 **幻灯片视频** | AI生成主题图 + FFmpeg字幕视频 | 🆕 |
| 📝 **LRC歌词** | 带时间戳歌词文件 | 🆕 |

**端到端打通：需求 → 写词 → 编曲 → AI演唱 → 国风视频 → 发到飞书**

---

## 🚀 快速开始

### 方案A：原创歌曲 + 国风视频（推荐，无需GPU）

```bash
# 1. 创作歌词
cat > /tmp/lyrics.txt << 'EOF'
[Verse 1]
你的歌词内容...
[Chorus]
副歌高潮！
EOF

# 2. 生成原创歌曲（MiniMax API）
mmx music generate --lyrics-file /tmp/lyrics.txt \
  --vocals "磁性男声，古风气质" \
  --genre "古风流行" \
  --mood "温暖、激昂" \
  --instruments "古琴，古筝，笛子" \
  --out /tmp/song.mp3

# 3. 生成主题图
mmx image generate \
  --prompt "古风主题，4K" \
  --aspect-ratio "16:9" \
  --out-dir /tmp/slides

# 4. FFmpeg生成字幕视频（见SKILL.md）
```

### 方案B：声音克隆翻唱（需要GPU）

```bash
# 一键安装
git clone https://github.com/chaoliuzhu65-tech/ai-cover-singer-soulx.git
cd ai-cover-singer-soulx
bash scripts/install.sh

# 激活环境
conda activate soulx-singer

# 生成翻唱
bash scripts/cover_song.sh \
  --voice-ref "你的声音样本.wav" \
  --song-ref "目标歌曲.mp3" \
  --output "我的翻唱版.mp3"
```

---

## 🎯 使用场景

| 场景 | 推荐方案 | 输出 |
|------|----------|------|
| 企业主题曲/品牌歌曲 | 原创 + 国风视频 | MP3 + 幻灯片视频 |
| 回家日/团建视频 | 原创 + 国风视频 | MP3 + 字幕视频 |
| 翻唱热歌 | 声音克隆翻唱 | MP3 |
| 周报/汇报创意 | 喊麦/说唱 | MP3 + 视频 |
| 朋友圈/短视频 | 原创 + 国风视频 | 幻灯片视频 |

---

## 📦 输出模式

| 模式 | 说明 | 适用 |
|------|------|------|
| **模式A** | 纯音频MP3 | 快速DEMO |
| **模式B** | MP3 + LRC歌词 | 网易云/QQ音乐 |
| **模式C** | MP3 + 国风幻灯片视频 | 活动视频/朋友圈 ✨ |

---

## 📋 已验证案例

### ✅ 《龙智能》- 德胧回家日主题曲
- **风格**：古风流行（古琴/古筝/笛子/弦乐/钢琴）
- **文件**：1.6MB MP3 + 4.5MB 国风视频
- **视频**：4图轮播 + 字幕（https://www.feishu.cn/docx/KCx3dvcVFomVcPxKDSacScYMnsc）
- **状态**：✅ 已发送至晁总私聊

### ✅ 《德胧小龙虾周报》- 东北喊麦版
- **文件**：1.6MB MP3 + 4.1MB 字幕视频
- **内容**：5个实证项目、8个AI伙伴、商旅规划v3.0、竞品价格v4.2、采购比价v9.0
- **状态**：✅ 已发送至晁总私聊

---

## ⚙️ 系统要求

### 方案A（原创歌曲）：无GPU要求
| 配置 | 要求 |
|------|------|
| GPU | ❌ 不需要 |
| ffmpeg | ✅ 需要（视频制作） |
| MiniMax API | ✅ 需要 |

### 方案B（声音克隆）：GPU要求
| 配置 | 最低 | 推荐 |
|------|------|------|
| GPU | GTX 1060 4GB | RTX 3060 8GB+ |
| 内存 | 8GB | 16GB+ |
| 存储 | 10GB | 20GB+ |

---

## 📖 详细文档

完整文档：[SKILL.md](SKILL.md)

包含：
- 完整安装指南
- Python API 使用
- 国风幻灯片视频制作流程（v2.0核心）
- MiniMax Music Generate 参数手册
- FFmpeg字幕烧入完整命令
- 版权合规说明
- 常见问题

---

## ⚠️ 版权声明

本工具仅供技术研究和创意娱乐使用。使用请遵守：

1. 🔒 仅克隆您有权使用的声音
2. 📝 翻唱作品请使用原创歌词或已获授权歌词
3. ✅ **推荐**：原创歌词 + MiniMax Generate = 完全原创作品

---

## 🦞 德胧AI龙虾军团

本项目由**德胧AI龙虾军团**开发维护。

隶属于德胧集团 AI Native 战略，用AI技术赋能体验消费领域创新。

**核心成果（2026-04-19）**：
- ✅ 《龙智能》原创主题曲生成
- ✅ 东北喊麦版周报生成
- ✅ 国风幻灯片视频自动化
- ✅ 声音克隆翻唱（SoulX-Singer）

---

**如果这个项目对您有帮助，请给我们一个 ⭐！**
