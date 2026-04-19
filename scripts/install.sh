#!/bin/bash
#================================================================
# AI Cover Singer 一键安装脚本
# 适用系统：Ubuntu 20.04+ / Debian / MacOS (M系列)
# 作者：德胧AI龙虾军团 🦞
# 版本：v1.0.0
#================================================================

set -e  # 遇错即停

echo "🎵 AI Cover Singer 安装脚本"
echo "========================"

# 检测操作系统
OS="$(uname -s)"
echo "检测到系统：$OS"

# 检测GPU
GPU_OK=false
if command -v nvidia-smi &> /dev/null; then
    echo "✅ 检测到 NVIDIA GPU"
    GPU_OK=true
    nvidia-smi --query-gpu=name,memory.total --format=csv
else
    echo "⚠️ 未检测到 NVIDIA GPU，将安装 CPU 版本"
fi

# 创建conda环境
echo ""
echo "📦 创建Python 3.10环境..."
if ! command -v conda &> /dev/null; then
    echo "安装 Miniconda..."
    curl -fsSL https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -o /tmp/miniconda.sh
    bash /tmp/miniconda.sh -b -p "$HOME/miniconda3"
    export PATH="$HOME/miniconda3/bin:$PATH"
fi

eval "$(~/miniconda3/bin/conda shell.bash hook 2>/dev/null)" || eval "$(conda shell.bash hook)"

if conda env list | grep -q "^ai-cover "; then
    echo "✅ 环境 ai-cover 已存在，跳过创建"
else
    conda create -n ai-cover python=3.10 -y
fi

conda activate ai-cover
echo "✅ Python环境激活：$(python --version)"

# 安装PyTorch
echo ""
echo "🔥 安装PyTorch..."
if [ "$GPU_OK" = true ]; then
    pip install torch torchaudio --index-url https://download.pytorch.org/whl/cu118
else
    pip install torch torchaudio
fi

# 安装核心依赖
echo ""
echo "📚 安装核心依赖..."
pip install \
    soundfile \
    librosa \
    gradio \
    tqdm \
    numpy \
    scipy \
    pydub \
    httpx \
    requests

# 安装音频处理工具
echo ""
echo "🎛️ 安装音频处理工具..."
if command -v apt-get &> /dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y -qq ffmpeg sox
elif command -v brew &> /dev/null; then
    brew install ffmpeg sox
fi

# 克隆SoulX-Singer仓库
echo ""
echo "🚀 克隆SoulX-Singer..."
if [ -d "SoulX-Singer" ]; then
    echo "仓库已存在，更新中..."
    cd SoulX-Singer && git pull
    cd ..
else
    git clone https://github.com/Soul-AILab/SoulX-Singer.git
fi

cd SoulX-Singer
pip install -e .
echo "✅ SoulX-Singer 安装完成"

# 下载预训练模型
echo ""
echo "📥 下载预训练模型（约3GB）..."
python -c "
from soulx_singer import download_pretrained
download_pretrained()
"

# 克隆RVC仓库（备选）
echo ""
echo "🔄 安装RVC（备选方案）..."
if [ -d "../RVC" ]; then
    echo "RVC仓库已存在"
else
    git clone https://github.com/RVC-Project/Retrieval-Based-Voice-Conversion.git ../RVC
fi

cd ../RVC
pip install -r requirements.txt
echo "✅ RVC 安装完成"

# 创建输出目录
echo ""
echo "📁 创建输出目录..."
mkdir -p output examples models

echo ""
echo "========================"
echo "🎉 安装完成！"
echo ""
echo "下一步："
echo "1. 激活环境：conda activate ai-cover"
echo "2. 启动Web界面：bash scripts/webui.sh"
echo "3. 或使用命令行：bash scripts/cover_song.sh --help"
echo ""
echo "详细文档请查看：SKILL.md"
