> 经过一天多手动安装Geneformer失败后，使用claude code帮我在``/home/xilab/software/miniconda-envs/mouse-geneformer-2``这个环境中安装Geneformer 软件，经过将近5h终于安装成功，大家如果遇到类似问题，可以参考本文。本文是由claude code整理出来的Geneformer安装教程，可能需要根据自己的计算机环境酌情使用。
>
> 2026.03.05

# Geneformer 安装文档

## 目录
- [系统要求](#系统要求)
- [安装说明](#安装说明)
- [安装步骤](#安装步骤)
- [环境配置](#环境配置)
- [验证安装](#验证安装)
- [常见问题](#常见问题)

## 系统要求

### 硬件要求
- **磁盘空间**: 至少 10GB 可用空间（Geneformer模型约3.32GB）
- **内存**: 建议 8GB 以上
- **GPU**: 可选，支持CUDA 12.4的NVIDIA GPU

### 软件环境
- **操作系统**: Linux (CentOS 7+ / Ubuntu 18.04+)
- **Conda**: Miniconda 或 Anaconda
- **Git**: 支持 git-lfs
- **Python**: 3.10

### 已测试的系统环境
```
OS: Linux 3.10.0-1160.105.1.el7.x86_64 (CentOS 7)
GCC: 4.8.5
GLIBC: 2.17
```

## 安装说明

本安装过程针对旧版本编译器（GCC 4.8.5）和旧版本GLIBC（2.17）的系统进行了优化，主要策略：
1. 使用Conda安装预编译包，避免编译失败
2. 使用特定版本的软件包组合，确保兼容性
3. 降级部分软件包以避免依赖冲突

## 安装步骤

### 方法一：使用自动化安装脚本（推荐）

```bash
# 1. 进入安装文档目录
cd /home/xilab/software/Geneformer_install_docs

# 2. 运行安装脚本
bash install_geneformer.sh /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 3. 激活环境
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 4. 验证安装
python -c "import geneformer; print('Geneformer installed successfully!')"
```

### 方法二：手动安装

#### 步骤1: 创建Conda环境并安装基础包
```bash
# 创建环境目录（如果不存在）
mkdir -p /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 安装Python、pip、git和git-lfs
conda install -y -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 \
    python=3.10 \
    pip \
    git \
    git-lfs
```

#### 步骤2: 安装数据科学基础包（使用Conda预编译版本）
```bash
conda install -y -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 \
    pandas \
    numpy=1.26.4 \
    matplotlib \
    scikit-learn \
    scipy \
    tqdm
```

#### 步骤3: 安装PyTorch（CUDA版本）
```bash
# 注意：如果系统不支持CUDA，使用以下命令安装CPU版本：
# conda install -y -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 \
#     pytorch torchvision torchaudio cpuonly -c pytorch

# CUDA版本安装
conda install -y -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 \
    pytorch torchvision torchaudio -c pytorch
```

#### 步骤4: 安装编译依赖的包（使用Conda避免编译失败）
```bash
conda install -y -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 \
    pyarrow \
    h5py \
    greenlet \
    llvmlite \
    numba \
    scanpy \
    seaborn \
    statsmodels \
    tensorboard \
    peft
```

#### 步骤5: 克隆Geneformer仓库
```bash
# 设置PATH以包含环境的bin目录
export PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin:$PATH"

# 克隆Geneformer（包含模型文件，约3.32GB）
git clone https://huggingface.co/ctheodoris/Geneformer /home/xilab/software/Geneformer
```

#### 步骤6: 安装Geneformer及Python依赖
```bash
# 进入Geneformer目录
cd /home/xilab/software/Geneformer

# 安装Geneformer
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/pip install .

# 安装特定版本的依赖包
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/pip install \
    transformers==4.44.0 \
    accelerate==1.12.0 \
    datasets==4.6.1 \
    "setuptools==69.5.1" \
    "tdigest==0.4.1.0"
```

## 环境配置

### 已安装的软件包版本

| 软件包 | 版本 | 说明 |
|--------|------|------|
| geneformer | 0.1.0 | Geneformer主程序 |
| torch | 2.6.0+cu124 | PyTorch with CUDA 12.4 |
| transformers | 4.44.0 | HuggingFace Transformers |
| accelerate | 1.12.0 | 训练加速库 |
| datasets | 4.6.1 | HuggingFace Datasets |
| peft | 0.18.1 | 参数高效微调库 |
| pandas | - | 数据处理 |
| numpy | 1.26.4 | 数值计算 |
| tokenizers | 0.19.1 | 分词器 |
| huggingface-hub | 0.36.2 | HuggingFace Hub |
| setuptools | 69.5.1 | 包管理（降级以兼容pkg_resources） |
| tdigest | 0.4.1.0 | t-digest算法（旧版本避免编译） |

### 环境变量
```bash
# 激活环境
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 或直接设置PATH
export PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin:$PATH"
```

## 验证安装

### 基本验证
```bash
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/python -c "
import geneformer
import torch
import transformers
import peft

print('Installation Summary:')
print('===================')
print('Geneformer: imported successfully')
print('PyTorch version:', torch.__version__)
print('CUDA available:', torch.cuda.is_available())
print('Transformers version:', transformers.__version__)
print('PEFT version:', peft.__version__)
print('Accelerate version:', accelerate.__version__)
"
```

### 完整验证
```bash
# 查看所有已安装的包
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/pip list

# 检查CUDA
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/python -c "
import torch
print('CUDA available:', torch.cuda.is_available())
if torch.cuda.is_available():
    print('CUDA device:', torch.cuda.get_device_name(0))
"
```

## 常见问题

### 问题1: GCC编译错误（__has_builtin not detected）
**原因**: 系统GCC版本太旧（4.8.5）
**解决**: 使用Conda安装预编译的包，而不是pip

### 问题2: GLIBC版本不匹配
**原因**: CUDA PyTorch需要GLIBC 2.27+，系统只有2.17
**解决**: 使用CPU-only PyTorch，或通过Conda安装兼容的CUDA版本

### 问题3: SpecialTokensMixin导入错误
**原因**: transformers版本不兼容
**解决**: 使用transformers 4.44.0

### 问题4: EncoderDecoderCache导入错误
**原因**: peft 0.18.1需要transformers 4.44.0+
**解决**: 确保transformers版本 >= 4.44.0

### 问题5: accumulation-tree编译失败
**原因**: 旧版本GCC不支持C99模式
**解决**: 使用旧版本tdigest (0.4.1.0)

### 问题6: pkg_resources模块缺失
**原因**: setuptools 82.0.0移除了pkg_resources
**解决**: 降级到setuptools 69.5.1

### 问题7: git-lfs文件下载不完整
**原因**: PATH未包含环境的bin目录
**解决**:
```bash
export PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin:$PATH"
git clone https://huggingface.co/ctheodoris/Geneformer
```

## 目录结构

```
/home/xilab/software/
├── miniconda-envs/
│   └── mouse-geneformer-2/          # Conda环境
│       ├── bin/
│       ├── lib/
│       └── ...
├── Geneformer/                       # Geneformer源码和模型
│   ├── geneformer/                   # 源代码
│   ├── examples/                     # 示例脚本
│   ├── pretrained_models/            # 预训练模型
│   └── ...
└── Geneformer_install_docs/          # 安装文档
    ├── README.md                     # 本文档
    ├── install_geneformer.sh         # 安装脚本
    ├── requirements.txt              # Python包依赖
    └── environment.yml               # Conda环境配置
```

## 参考资源

- Geneformer GitHub: https://github.com/jkobject/geneformer
- Geneformer HuggingFace: https://huggingface.co/ctheodoris/Geneformer
- Geneformer 论文: https://www.nature.com/articles/s41586-023-06139-9

## 更新日志

- 2026-03-04: 初始版本，支持CentOS 7 + GCC 4.8.5 + GLIBC 2.17环境
