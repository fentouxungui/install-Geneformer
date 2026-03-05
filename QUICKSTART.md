# Geneformer 快速入门指南

## 一键安装

### 1. 使用安装脚本（推荐）

```bash
# 克隆或下载安装脚本后
cd /home/xilab/software/Geneformer_install_docs

# 运行安装脚本（使用默认路径）
bash install_geneformer.sh

# 或指定自定义路径
bash install_geneformer.sh /your/custom/path/geneformer-env
```

### 2. 使用Conda环境文件

```bash
# 创建环境
conda env create -f environment.yml -p /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 克隆Geneformer仓库
git clone https://huggingface.co/ctheodoris/Geneformer /home/xilab/software/Geneformer

# 安装Geneformer
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2
cd /home/xilab/software/Geneformer
pip install .
```

## 激活环境

```bash
# 方法1: 使用conda activate
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 方法2: 设置PATH
export PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin:$PATH"
```

## 验证安装

```bash
python -c "import geneformer; print('Geneformer 安装成功！')"
```

## 快速测试

### 测试1: 检查环境

```bash
python -c "
import geneformer
import torch
import transformers
import peft

print('✓ Geneformer: OK')
print('✓ PyTorch:', torch.__version__)
print('✓ CUDA:', torch.cuda.is_available())
print('✓ Transformers:', transformers.__version__)
"
```

### 测试2: 加载预训练模型

```python
from transformers import AutoTokenizer, AutoModelForMaskedLM

# 加载Geneformer模型
model_name = "ctheodoris/Geneformer"
tokenizer = AutoTokenizer.from_pretrained(model_name, trust_remote_code=True)
model = AutoModelForMaskedLM.from_pretrained(model_name, trust_remote_code=True)

print("模型加载成功！")
```

## 常用命令

### 查看已安装的包

```bash
pip list | grep -E "(torch|transformers|geneformer|peft|accelerate)"
```

### 查看环境信息

```bash
conda list -p /home/xilab/software/miniconda-envs/mouse-geneformer-2
```

### 运行Geneformer示例

```bash
# Geneformer示例脚本位置
cd /home/xilab/software/Geneformer/examples

# 查看可用示例
ls -l
```

## 使用示例

### 基本用法

```python
import geneformer as gf

# 您的Geneformer代码...
```

### 使用预训练模型进行嵌入提取

```python
from geneformer import EmbExtractor

# 配置参数
emb_extractor = EmbExtractor(
    model_directory="/path/to/model",
    output_directory="/path/to/output",
    output_prefix="embeddings",
    # 其他参数...
)

# 运行嵌入提取
emb_extractor.extract_embeddings("/path/to/input_data.h5ad")
```

## 文件位置

| 项目 | 路径 |
|------|------|
| Conda环境 | `/home/xilab/software/miniconda-envs/mouse-geneformer-2` |
| Geneformer源码 | `/home/xilab/software/Geneformer` |
| 安装文档 | `/home/xilab/software/Geneformer_install_docs` |
| 预训练模型 | `/home/xilab/software/Geneformer/pretrained_models` |

## 卸载

```bash
# 删除conda环境
conda remove -p /home/xilab/software/miniconda-envs/mouse-geneformer-2 --all

# 删除Geneformer源码（可选）
rm -rf /home/xilab/software/Geneformer
```

## 下一步

1. 阅读 [README.md](README.md) 了解详细安装说明
2. 查看 [TROUBLESHOOTING.md](TROUBLESHOOTING.md) 解决常见问题
3. 访问 [Geneformer GitHub](https://github.com/jkobject/geneformer) 查看完整文档
