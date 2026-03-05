#!/bin/bash

################################################################################
# Geneformer 自动化安装脚本
#
# 用法: bash install_geneformer.sh [环境路径]
# 示例: bash install_geneformer.sh /home/xilab/software/miniconda-envs/mouse-geneformer-2
#
# 说明: 本脚本会自动安装Geneformer及其所有依赖
#       针对旧版本GCC (4.8.5) 和 GLIBC (2.17) 优化
################################################################################

set -e  # 遇到错误立即退出

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 日志函数
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检查参数
if [ $# -eq 0 ]; then
    CONDA_ENV_PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2"
    log_warn "未指定环境路径，使用默认路径: $CONDA_ENV_PATH"
else
    CONDA_ENV_PATH="$1"
fi

GENEFORMER_REPO_PATH="/home/xilab/software/Geneformer"

log_info "=========================================="
log_info "Geneformer 安装脚本"
log_info "=========================================="
log_info "Conda环境路径: $CONDA_ENV_PATH"
log_info "Geneformer仓库路径: $GENEFORMER_REPO_PATH"
log_info "=========================================="

# 检查conda是否可用
if ! command -v conda &> /dev/null; then
    log_error "conda 未找到，请先安装 Miniconda 或 Anaconda"
    exit 1
fi

# 步骤1: 安装基础包
log_info "步骤 1/8: 安装Python、pip、git、git-lfs..."
conda install -y -p "$CONDA_ENV_PATH" \
    python=3.10 \
    pip \
    git \
    git-lfs || {
    log_error "安装基础包失败"
    exit 1
}
log_info "✓ 基础包安装完成"

# 步骤2: 安装数据科学基础包
log_info "步骤 2/8: 安装数据科学基础包 (pandas, numpy, 等)..."
conda install -y -p "$CONDA_ENV_PATH" \
    pandas \
    "numpy>=1.17,<2.0" \
    matplotlib \
    scikit-learn \
    scipy \
    tqdm || {
    log_error "安装数据科学包失败"
    exit 1
}
log_info "✓ 数据科学包安装完成"

# 步骤3: 安装PyTorch
log_info "步骤 3/8: 安装PyTorch (CUDA版本)..."
# 首先尝试安装CUDA版本
if conda install -y -p "$CONDA_ENV_PATH" pytorch torchvision torchaudio -c pytorch 2>/dev/null; then
    log_info "✓ PyTorch CUDA版本安装完成"
else
    log_warn "CUDA版本安装失败，尝试安装CPU-only版本..."
    conda install -y -p "$CONDA_ENV_PATH" pytorch torchvision torchaudio cpuonly -c pytorch || {
        log_error "PyTorch安装失败"
        exit 1
    }
    log_info "✓ PyTorch CPU-only版本安装完成"
fi

# 步骤4: 安装编译依赖的包
log_info "步骤 4/8: 安装编译依赖包 (使用Conda预编译版本)..."
conda install -y -p "$CONDA_ENV_PATH" \
    pyarrow \
    h5py \
    greenlet \
    llvmlite \
    numba \
    scanpy \
    seaborn \
    statsmodels \
    tensorboard \
    peft || {
    log_error "安装编译依赖包失败"
    exit 1
}
log_info "✓ 编译依赖包安装完成"

# 步骤5: 克隆Geneformer仓库
log_info "步骤 5/8: 克隆Geneformer仓库 (约3.32GB)..."
if [ -d "$GENEFORMER_REPO_PATH" ]; then
    log_warn "Geneformer仓库已存在，跳过克隆"
else
    # 设置PATH
    export PATH="$CONDA_ENV_PATH/bin:$PATH"

    git clone https://huggingface.co/ctheodoris/Geneformer "$GENEFORMER_REPO_PATH" || {
        log_error "克隆Geneformer仓库失败"
        exit 1
    }
    log_info "✓ Geneformer仓库克隆完成"
fi

# 步骤6: 安装Geneformer
log_info "步骤 6/8: 安装Geneformer..."
cd "$GENEFORMER_REPO_PATH" || {
    log_error "无法进入Geneformer目录"
    exit 1
}

"$CONDA_ENV_PATH/bin/pip install" . || {
    log_error "Geneformer安装失败"
    exit 1
}
log_info "✓ Geneformer安装完成"

# 步骤7: 安装特定版本的Python依赖
log_info "步骤 7/8: 安装特定版本的依赖包..."
"$CONDA_ENV_PATH/bin/pip install" \
    transformers==4.44.0 \
    accelerate==1.12.0 \
    datasets==4.6.1 \
    "setuptools==69.5.1" \
    "tdigest==0.4.1.0" || {
    log_error "安装依赖包失败"
    exit 1
}
log_info "✓ 依赖包安装完成"

# 步骤8: 验证安装
log_info "步骤 8/8: 验证安装..."
"$CONDA_ENV_PATH/bin/python" -c "
import geneformer
import torch
import transformers
import peft
import accelerate

print('')
print('==========================================')
print('安装验证成功！')
print('==========================================')
print('Geneformer: imported successfully')
print('PyTorch version:', torch.__version__)
print('CUDA available:', torch.cuda.is_available())
print('Transformers version:', transformers.__version__)
print('PEFT version:', peft.__version__)
print('Accelerate version:', accelerate.__version__)
print('==========================================')
" || {
    log_error "安装验证失败"
    exit 1
}

log_info "=========================================="
log_info "Geneformer 安装完成！"
log_info "=========================================="
log_info ""
log_info "使用方法:"
log_info "  激活环境: conda activate $CONDA_ENV_PATH"
log_info "  或设置PATH: export PATH=\"$CONDA_ENV_PATH/bin:\$PATH\""
log_info "  运行Python: $CONDA_ENV_PATH/bin/python"
log_info ""
log_info "Geneformer代码路径: $GENEFORMER_REPO_PATH"
log_info ""
