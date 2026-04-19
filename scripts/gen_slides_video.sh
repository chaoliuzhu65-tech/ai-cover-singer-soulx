#!/bin/bash
#==============================================================================
# 国风幻灯片视频生成脚本 v1.0
# AI Cover Singer v2.0 套件
# 
# 功能：AI生成主题图 + FFmpeg拼接 + 字幕烧入 = 幻灯片视频
# 用法：bash gen_slides_video.sh <音频文件> <图片列表> <字幕文件> <输出文件>
#
# 示例：
#   bash gen_slides_video.sh song.mp3 "pic1.jpg pic2.jpg pic3.jpg" lyric.srt output.mp4
#   bash gen_slides_video.sh song.mp3 "/tmp/slides/slide{1,2,3,4}.jpg" /tmp/lyric.srt /tmp/output.mp4
#
#==============================================================================

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
echo_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
echo_error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# 检查依赖
check_deps() {
    command -v ffmpeg >/dev/null 2>&1 || echo_error "ffmpeg 未安装，请先安装: brew install ffmpeg (Mac) 或 apt install ffmpeg (Linux)"
}

# 显示帮助
show_help() {
    cat << EOF
用法: $(basename "$0") <音频文件> <图片列表> <字幕文件> <输出文件> [每张图片时长秒数]

参数:
    音频文件       MP3或音频文件路径
    图片列表       空格分隔的图片路径，建议4-5张，支持 brace expansion
    字幕文件       SRT格式字幕文件路径
    输出文件       输出MP4视频路径
    每张图片时长   每张图片展示秒数（默认20秒）

示例:
    # 基础用法
    $(basename "$0") song.mp3 "a.jpg b.jpg c.jpg d.jpg" lyric.srt output.mp4

    # 自定义每张图时长
    $(basename "$0") song.mp3 "a.jpg b.jpg c.jpg d.jpg" lyric.srt output.mp4 25

    # 使用 brace expansion
    $(basename "$0") song.mp3 "/tmp/slides/slide{1,2,3,4,5}.jpg" /tmp/lyric.srt output.mp4

    # 批量生成（先决条件：已有音频和主题图）
    for i in /tmp/slides/theme_{a,b,c,d,e}.jpg; do imgs="$imgs $i"; done
    $(basename "$0") /tmp/song.mp3 "$imgs" /tmp/lyric.srt /tmp/output.mp4

环境变量:
    VIDEO_WIDTH    视频宽度（默认1280）
    VIDEO_HEIGHT   视频高度（默认720）
    VIDEO_FPS      帧率（默认25）
    CRF_VALUE      视频质量，0-51越低越好（默认23）

EOF
}

# 解析参数
if [ $# -lt 4 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    show_help
    exit 0
fi

AUDIO_FILE="$1"
shift
IMAGES_STRING="$1"
shift
SRT_FILE="$1"
shift
OUTPUT_FILE="$1"
shift
DURATION_PER_IMAGE="${1:-20}"  # 默认每张图20秒

# 检查文件是否存在
[ -f "$AUDIO_FILE" ] || echo_error "音频文件不存在: $AUDIO_FILE"
[ -f "$SRT_FILE" ] || echo_error "字幕文件不存在: $SRT_FILE"

# 视频参数
VIDEO_WIDTH="${VIDEO_WIDTH:-1280}"
VIDEO_HEIGHT="${VIDEO_HEIGHT:-720}"
VIDEO_FPS="${VIDEO_FPS:-25}"
CRF_VALUE="${CRF_VALUE:-23}"

echo_info "音频文件: $AUDIO_FILE"
echo_info "字幕文件: $SRT_FILE"
echo_info "输出文件: $OUTPUT_FILE"
echo_info "每张图时长: ${DURATION_PER_IMAGE}秒"

# 解析图片列表
read -ra IMAGES <<< "$IMAGES_STRING"
NUM_IMAGES=${#IMAGES[@]}
echo_info "检测到 $NUM_IMAGES 张图片"

for img in "${IMAGES[@]}"; do
    [ -f "$img" ] || echo_error "图片不存在: $img"
done

# 计算总时长
# 检查音频时长
AUDIO_DURATION=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$AUDIO_FILE" 2>/dev/null || echo "0")
AUDIO_DURATION=${AUDIO_DURATION%.*}  # 去掉小数
echo_info "音频时长: ${AUDIO_DURATION}秒"

TOTAL_IMAGE_TIME=$((NUM_IMAGES * DURATION_PER_IMAGE))
echo_info "图片总时长: ${TOTAL_IMAGE_TIME}秒"

# 计算每张图实际应该停留的时间（根据音频调整）
if [ "$AUDIO_DURATION" -gt 0 ]; then
    ADJUSTED_DURATION=$((AUDIO_DURATION / NUM_IMAGES))
    if [ "$ADJUSTED_DURATION" -lt 5 ]; then
        ADJUSTED_DURATION=5  # 最少5秒
    fi
    DURATION_PER_IMAGE=$ADJUSTED_DURATION
    echo_warn "根据音频时长调整每张图: ${DURATION_PER_IMAGE}秒"
fi

# 生成 FFmpeg 命令
# 构建输入参数
INPUT_ARGS=""
FILTER_COMPLEX=""
CONCAT_PARTS=""

for i in "${!IMAGES[@]}"; do
    INPUT_ARGS="$INPUT_ARGS -loop 1 -t $DURATION_PER_IMAGE -i '${IMAGES[$i]}'"
    # 缩放并添加fps
    FILTER_COMPLEX="${FILTER_COMPLEX}[$i:v]scale=${VIDEO_WIDTH}:${VIDEO_HEIGHT}:force_original_aspect_ratio=increase,crop=${VIDEO_WIDTH}:${VIDEO_HEIGHT},setsar=1,fps=${VIDEO_FPS}[img$i];"
    CONCAT_PARTS="${CONCAT_PARTS}[img$i]"
done

# 移除最后的分号
FILTER_COMPLEX="${FILTER_COMPLEX%;}"
CONCAT_PARTS="${CONCAT_PARTS%]}"

# 添加字幕
FILTER_COMPLEX="${FILTER_COMPLEX}${CONCAT_PARTS}concat=n=${NUM_IMAGES}:v=1:a=0[vid];[vid]subtitles='$SRT_FILE':force_style='FontSize=24,PrimaryColour=\&H00FFFF\&,Bold=1,Alignment=2,MarginV=50'[out]"

echo_info "正在生成视频..."
echo_debug "FFmpeg命令: ffmpeg -y $INPUT_ARGS -i '$AUDIO_FILE' -filter_complex \"$FILTER_COMPLEX\" ..."

# 执行 FFmpeg
eval ffmpeg -y \
    $INPUT_ARGS \
    -i '$AUDIO_FILE' \
    -filter_complex "$FILTER_COMPLEX" \
    -map "[out]" -map $((NUM_IMAGES + 1)):a \
    -c:v libx264 -preset fast -crf $CRF_VALUE \
    -c:a copy \
    '$OUTPUT_FILE'

if [ -f "$OUTPUT_FILE" ]; then
    SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)
    echo_info "✅ 视频生成完成！"
    echo_info "文件: $OUTPUT_FILE"
    echo_info "大小: $SIZE"
    echo_info "时长: ${AUDIO_DURATION}秒"
else
    echo_error "视频生成失败！"
fi
