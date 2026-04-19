# AI翻唱歌手技能 v2.0 (ai-cover-singer-soulx)

> **版本：2.0 | 更新日期：2026-04-19**
> 新增：国风幻灯片视频制作流程、AI原创歌曲生成、多端输出模式

> 让AI用任意歌手的声音唱任意歌曲｜一键安装｜支持全平台｜MIT协议

---

## 核心能力（v2.0全面升级）

| 能力 | 说明 | 适用场景 |
|------|------|----------|
| 🎙️ **声音克隆** | 3-5秒样本 → 克隆任意音色 | 翻唱/原创 |
| 🎵 **AI翻唱** | 保留原唱旋律，换人声音色 | 翻唱热歌 |
| 🎼 **原创歌曲生成** | MiniMax Music Generate + 原创歌词 | 企业主题曲/品牌歌曲 |
| 🎬 **幻灯片视频** | AI生成主题图 + FFmpeg字幕视频 | 活动视频/朋友圈分享 |
| 📝 **LRC歌词** | 带时间戳歌词文件 | 网易云/QQ音乐歌词同步 |

**端到端打通：需求 → 写词 → 编曲 → AI演唱 → 国风视频 → 发到飞书**

---

## 技术方案对比

| 方案 | 工具 | 特点 | 推荐度 |
|------|------|------|--------|
| **歌声克隆（翻唱）** | SoulX-Singer | 80%人耳分不清，效果最佳 | ⭐⭐⭐⭐⭐ |
| **原创歌曲生成** | MiniMax Music 2.6 Generate | 无需声音样本，歌词驱动 | ⭐⭐⭐⭐⭐ |
| **云端翻唱API** | Replicate/fal.ai | API调用，无需安装 | ⭐⭐⭐ |
| **备选翻唱** | RVC (Retrieval-Based Voice Conversion) | 开源免费，需GPU | ⭐⭐⭐⭐ |

---

## 输出模式（v2.0新增）

### 模式A：纯音频MP3（最快）
```
需求确认 → 原创歌词 → mmx music generate → 存档 → 发飞书
```
**适用**：快速DEMO、背景音乐

### 模式B：MP3 + LRC歌词（推荐）
```
需求确认 → 原创歌词 → 生成MP3 → 创建LRC时间戳歌词 → 发飞书
```
**适用**：网易云音乐/QQ音乐歌词同步显示

### 模式C：MP3 + 国风幻灯片视频（最全 ✨v2.0）
```
需求确认 → 原创歌词 → 生成MP3 → AI生成主题图(4-5张) → FFmpeg拼接幻灯片+字幕 → 发飞书
```
**适用**：回家日/团建/重要活动视频背景/朋友圈传播

---

## 版权合规策略

| 方式 | 风险 | 说明 |
|------|------|------|
| 直接翻唱原词 | ❌ 高 | 侵犯词曲版权 |
| AI变声+原词 | ⚠️ 中 | 仍可能侵权 |
| **Generate+原创歌词** | ✅ 低 | 词曲均原创 |
| **Cover+新歌词+新编曲** | ✅ 低 | 原创作品 |
| **纯原创歌词+新编曲** | ✅ 极低 | 完全原创 |

---

## 快速开始

### 前置要求
- Python 3.10+ / Git / CUDA 11.8+（GPU用户）
- ffmpeg（视频处理用）
- MiniMax API（原创歌曲生成）

### 一键安装（翻唱引擎）

```bash
git clone https://github.com/chaoliuzhu65-tech/ai-cover-singer-soulx.git
cd ai-cover-singer-soulx
bash scripts/install.sh
```

### 原创歌曲 + 国风视频（MiniMax方案）

```bash
# Step 1: 创作歌词
cat > /tmp/lyrics.txt << 'EOF'
[Intro]
（古琴轻抚，如流水潺潺）

[Verse 1]
灯火照归途，龙虾舞德胧相逢
笑语如故百达屋前，会员心间住

[Chorus]
我们踏浪而行，AI为舟
德胧之心，为你守候
回家日里，共举杯酒
龙智未来，与你同舟
EOF

# Step 2: 生成原创歌曲
mmx music generate \
  --lyrics-file /tmp/lyrics.txt \
  --vocals "磁性男声，古风气质，温暖有力" \
  --genre "古风流行，融合现代元素" \
  --mood "温暖、激昂、归属感" \
  --instruments "古琴，古筝，笛子，弦乐，钢琴" \
  --use-case "企业主题曲" \
  --aigc-watermark \
  --out /tmp/song.mp3

# Step 3: 生成主题图（4-5张）
mmx image generate \
  --prompt "古风宫殿夜景，红灯笼，中国龙图腾，4K" \
  --aspect-ratio "16:9" \
  --out-dir /tmp/slides \
  --out-prefix slide1

# Step 4: FFmpeg生成字幕视频
# 见下方"国风幻灯片视频制作"章节

# Step 5: 发送飞书
cp output_video.mp4 /home/gem/workspace/agent/media/
```

---

## 已验证案例（v2.0）

### ✅ 案例1：《龙智能》- 德胧回家日主题曲

- **生成时间**：2026-04-19
- **文件**：`/home/gem/workspace/agent/media/delonix_ai_song.mp3`（1.6MB）
- **歌词文档**：`https://www.feishu.cn/docx/KCx3dvcVFomVcPxKDSacScYMnsc`
- **风格**：古风流行（古琴/古筝/笛子/弦乐/钢琴）
- **融合元素**：德胧AI愿景、百达屋会员、冲劲AI 1.0、宾客呼唤神灯、回家日、中央音乐学院
- **国风视频**：`/home/gem/workspace/agent/media/longzhineng_guofeng_v2_s5.mp4`（4.5MB，4图轮播+字幕）
- **状态**：✅ 已发送晁总私聊

**《龙智能》歌词精选**：
```
主歌：灯火照归途，龙虾舞 / 德胧相逢，笑语如故 / 百达屋前，会员心间住
副歌：我们踏浪而行，AI为舟 / 德胧之心，为你守候 / 回家日里，共举杯酒 / 龙智未来，与你同舟
```

### ✅ 案例2：《德胧小龙虾周报》- 东北喊麦版

- **生成时间**：2026-04-19
- **文件**：`/home/gem/workspace/agent/media/delonix_hansong.mp3`（1.6MB）
- **国风视频**：`/home/gem/workspace/agent/media/delonix_hansong_v2_s5.mp4`（4.1MB）
- **歌词**：5个实证项目、8个AI伙伴、3个德胧专属Skill、商旅规划v3.0、竞品价格v4.2、采购比价v9.0
- **LRC歌词**：`/home/gem/workspace/agent/media/delonix_hansong_v2.lrc`
- **状态**：✅ 已发送晁总私聊

### ✅ 案例3：《奔腾》翻唱版

- **生成时间**：2026-04-19 16:29
- **文件**：`/home/gem/workspace/agent/media/cover_benteng.mp3`
- **时长**：30秒
- **方法**：MiniMax Cover + voice_ref + 新歌词

---

## 国风幻灯片视频制作流程（v2.0核心新增）

### 步骤1：生成AI主题图（4-5张）

```bash
# MiniMax图片生成，支持免费Token Plan
mmx image generate \
  --prompt "古风主题描述，中式元素，digital art, 4K" \
  --aspect-ratio "16:9" \
  --out-dir /tmp/slides \
  --out-prefix slide1
```

**主题图提示词参考**：

| 用途 | 提示词示例 |
|------|-----------|
| 开场/封面 | 龙虾×中国龙，大红色节庆背景，4K，高细节 |
| 企业元素 | AI智能酒店大堂，未来科技感，温暖灯光 |
| 人物主题 | 穿西装的龙虾CEO，写实风格，商务场景 |
| 团队协作 | 龙虾军团协作，8只龙虾包围德胧logo |
| 品牌联名 | 龙虾×飞书，蓝色背景，现代科技感 |

**主题图数量**：通常4-5张，每张停留20秒左右

### 步骤2：创建SRT字幕文件

```srt
1
00:00:00,000 --> 00:00:05,000
（古琴轻抚，如流水潺潺）

2
00:00:08,000 --> 00:00:12,000
灯火照归途，龙虾舞

3
00:00:12,000 --> 00:00:16,000
德胧相逢，笑语如故
```

**SRT格式要点**：
- 时间格式：`HH:MM:SS,mmm --> HH:MM:SS,mmm`（逗号不是句号）
- 序号从1开始
- 中文歌词逐句对应时间轴

### 步骤3：FFmpeg拼接幻灯片视频（带字幕）

```bash
# 参数说明：
# T0-T4：每张图片展示时长（秒）
# 总时长 = sum(T0..T4)，应等于或略大于音频时长

T0=20; T1=20; T2=20; T3=20; T4=21  # 示例：101秒总长

ffmpeg -y \
  -loop 1 -t $T0 -i pic1.jpg \
  -loop 1 -t $T1 -i pic2.jpg \
  -loop 1 -t $T2 -i pic3.jpg \
  -loop 1 -t $T3 -i pic4.jpg \
  -loop 1 -t $T4 -i pic5.jpg \
  -i song.mp3 \
  -filter_complex "
    [0:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,setsar=1,fps=25[img0];
    [1:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,setsar=1,fps=25[img1];
    [2:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,setsar=1,fps=25[img2];
    [3:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,setsar=1,fps=25[img3];
    [4:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,setsar=1,fps=25[img4];
    [img0][img1][img2][img3][img4]concat=n=5:v=1:a=0[vid];
    [vid]subtitles='lyric.srt':force_style='FontSize=24,PrimaryColour=&H00FFFF&,Bold=1,Alignment=2,MarginV=50'[out]
  " \
  -map "[out]" -map 5:a \
  -c:v libx264 -preset fast -crf 23 \
  -c:a copy \
  output_video.mp4
```

**关键参数解释**：
| 参数 | 说明 |
|------|------|
| `scale=1280:720` | 统一分辨率16:9 |
| `fps=25` | 每张图25帧，画面稳定 |
| `crf=23` | 画质与体积平衡 |
| `-c:a copy` | 音频直接复制，不重编码 |
| `PrimaryColour=&H00FFFF&` | 字幕青色（十六进制） |

### 步骤4：发送飞书

```bash
cp output_video.mp4 /home/gem/workspace/agent/media/
# 使用 message 工具发送到飞书
```

---

## LRC歌词文件制作

```bash
cat > /tmp/song.lrc << 'LRC'
[ti:歌曲名]
[ar:歌手]
[al:专辑]
[by:制作者]

[00:00.00]第一句歌词
[00:15.00]第二句歌词
[00:30.00]副歌高潮！
LRC
```

**格式说明**：
- `ti` = title（标题）
- `ar` = artist（艺术家）
- `al` = album（专辑）
- `by` = 制作者
- 时间戳 `[MM:SS.xx]` 对应每句开始时间

---

## MiniMax Music 2.6 Generate 参数手册

```bash
mmx music generate \
  --lyrics-file /tmp/lyrics.txt \
  --vocals "磁性男声，古风气质，温暖有力" \
  --genre "古风流行，融合现代元素" \
  --mood "温暖、激昂、归属感" \
  --instruments "古琴，古筝，笛子，弦乐，钢琴" \
  --tempo "moderate" \
  --structure "intro-verse-chorus-verse-chorus-bridge-chorus-outro" \
  --use-case "企业主题曲" \
  --aigc-watermark \
  --out /tmp/song.mp3
```

| 参数 | 说明 | 示例 |
|------|------|------|
| `--lyrics-file` | 歌词文件路径 | /tmp/lyrics.txt |
| `--vocals` | 人声音色描述 | 磁性男声，古风气质 |
| `--genre` | 音乐风格 | 古风流行/流行/民谣/摇滚 |
| `--mood` | 情绪 | 温暖、激昂、欢快、深情 |
| `--instruments` | 乐器配置 | 古琴，古筝，笛子，弦乐 |
| `--tempo` | 节奏描述 | moderate，节奏感强 |
| `--structure` | 歌曲结构 | intro-verse-chorus-bridge-chorus-outro |
| `--use-case` | 使用场景 | 企业主题曲/品牌歌曲 |
| `--aigc-watermark` | 添加AI水印 | 必加 |
| `--out` | 输出路径 | /tmp/song.mp3 |

---

## 端到端标准流程（v2.0收藏版）

```
第一步：确认需求
  → 风格（古风/流行/民谣/摇滚/喊麦）
  → 情绪（激昂/温暖/欢快/深情）
  → 用途（回家日/团建/宣传）
  → 输出模式（MP3 / MP3+LRC / MP3+视频）

第二步：创作歌词
  → /tmp/lyrics_xxx.txt
  → [Intro]/[Verse]/[Chorus]/[Bridge]/[Outro] 结构
  → 融合德胧/品牌元素

第三步：生成MP3
  → mmx music generate --lyrics-file /tmp/lyrics.txt [参数] --out /tmp/song.mp3
  → 等待 "saved" 确认（30-60秒）
  → cp 到媒体白名单目录

第四步（如需视频）：
  → mmx image generate 生成4-5张主题图
  → 创建 SRT 字幕文件
  → FFmpeg 拼接幻灯片视频
  → cp 到媒体白名单目录

第五步：发送飞书
  → message 工具，路径在白名单内
```

---

## 目录结构（v2.0）

```
ai-cover-singer-soulx/
├── SKILL.md              # 本文件（v2.0）
├── README.md             # GitHub说明
├── scripts/
│   ├── install.sh       # 一键安装脚本
│   ├── clone_voice.sh   # 声音克隆脚本
│   ├── cover_song.sh    # 翻唱歌曲脚本
│   ├── webui.sh         # 启动Web界面
│   └── gen_slides_video.sh  # 🆕 幻灯片视频生成脚本
├── src/
│   ├── __init__.py
│   ├── voice_cloner.py  # 声音克隆核心
│   ├── cover_gen.py     # 翻唱生成核心
│   └── utils.py         # 音频处理工具
├── models/              # 模型文件（安装后下载）
└── examples/           # 示例音频
```

---

## 发布平台建议

| 平台 | 特点 | 上传方式 |
|------|------|----------|
| 网易云音乐 | 原创氛围浓，支持歌词显示 | 创作者中心上传 |
| QQ音乐 | 受众广，电台推荐 | 开放平台上传 |
| 抖音 | 短视频+音乐同步，传播快 | 抖音音乐人上传 |

---

## 存档目录（德胧内部）

| 类型 | 路径 |
|------|------|
| 声音样本 | `/home/gem/workspace/agent/media/voice_ref_cho.mp3` |
| 翻唱作品 | `/home/gem/workspace/agent/media/cover_*.mp3` |
| 原创作品 | `/home/gem/workspace/agent/media/delonix_*.mp3` |
| 视频 | `/home/gem/workspace/agent/media/*_v2_s5.mp4` |
| LRC | `/home/gem/workspace/agent/media/*.lrc` |
| 歌词文档 | 飞书文档（链接记录在案例区） |

---

## 常见问题

### Q: 没有GPU，还能生成歌曲吗？
**可以！** 使用 MiniMax Music Generate 方案，无需GPU，纯API调用，生成原创歌曲。

### Q: 生成的视频有字幕但没声音？
检查 `-map "[out]" -map 5:a` 的序号是否对应正确的音频流，通常是 `5:a`（第6个输入文件的音频）。

### Q: 字幕乱码怎么办？
SRT文件保存为UTF-8编码，FFmpeg命令加上字幕编码参数：
```
-i current_audio.mp3 \
-vf "subtitles=lyric.srt:charenc=utf-8"
```

### Q: 图片比例不对怎么办？
使用 `scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720` 强制裁剪为16:9。

### Q: 显存不足（翻唱引擎）？
```bash
# 降低批量大小
export BATCH_SIZE=1
```

---

## 更新日志

### v2.0.0 (2026-04-19)
- 新增：MiniMax Music 2.6 Generate 原创歌曲生成
- 新增：国风幻灯片视频制作流程（AI主题图 + FFmpeg字幕）
- 新增：LRC歌词文件制作
- 新增：3种输出模式（MP3 / MP3+LRC / MP3+视频）
- 新增：《龙智能》《德胧小龙虾周报》完整案例
- 更新：版权合规策略、端到端流程

### v1.0.0 (2026-04-19)
- 初始版本
- 支持 SoulX-Singer 翻唱
- 支持 RVC
- 提供命令行/Web UI 两种方式

---

**贡献者**：德胧AI龙虾军团 🦞
**许可**：MIT License
**版本**：v2.0.0
