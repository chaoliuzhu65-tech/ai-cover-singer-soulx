#!/bin/bash
#================================================================
# AI Cover Singer - 翻唱歌曲脚本
# 使用方法：bash cover_song.sh --voice-ref voice.wav --song-ref song.mp3 --output out.mp3
#================================================================

set -e

# 默认参数
VOICE_REF=""
SONG_REF=""
OUTPUT="output_cover.mp3"
PITCH_SHIFT=0

# 解析参数
while [[ $# -gt 0 ]]; do
    case $1 in
        --voice-ref)
            VOICE_REF="$2"
            shift 2
            ;;
        --song-ref)
            SONG_REF="$2"
            shift 2
            ;;
        --output)
            OUTPUT="$2"
            shift 2
            ;;
        --pitch)
            PITCH_SHIFT="$2"
            shift 2
            ;;
        *)
            echo "未知参数: $1"
            exit 1
            ;;
    esac
done

# 检查必要参数
if [ -z "$VOICE_REF" ] || [ -z "$SONG_REF" ]; then
    echo "用法: bash cover_song.sh --voice-ref <声音样本> --song-ref <歌曲> [--output <输出>] [--pitch <音高>]"
    exit 1
fi

# 检查文件存在
if [ ! -f "$VOICE_REF" ]; then
    echo "错误: 声音样本文件不存在: $VOICE_REF"
    exit 1
fi

if [ ! -f "$SONG_REF" ]; then
    echo "错误: 歌曲文件不存在: $SONG_REF"
    exit 1
fi

echo "🎵 AI Cover Singer - 翻唱生成"
echo "==========================="
echo "声音样本: $VOICE_REF"
echo "歌曲文件: $SONG_REF"
echo "输出文件: $OUTPUT"
echo "音高调整: $PITCH_SHIFT 半音"
echo ""

# 激活conda环境
eval "$(conda shell.bash hook)"
conda activate ai-cover

# 执行翻唱
echo "🔥 开始生成翻唱..."
python -c "
import sys
sys.path.insert(0, 'src')
from cover_gen import CoverGenerator

gen = CoverGenerator()
result = gen.cover_only_vocal(
    voice_ref='$VOICE_REF',
    song='$SONG_REF',
    output='$OUTPUT',
    pitch_shift=$PITCH_SHIFT
)
print(f'✅ 翻唱完成！文件: {result}')
"

echo ""
echo "==========================="
echo "🎉 翻唱生成完成！"
echo "输出文件: $OUTPUT"
