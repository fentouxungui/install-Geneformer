# Geneformer 安装文档目录

> **完整的一站式Geneformer安装指南** - 包含自动化脚本、详细文档和问题排查

本文档包提供了Geneformer在CentOS 7 + GCC 4.8.5环境下的完整安装解决方案。

**安装状态**: ✅ 已验证可用 (18/18 测试通过)

## 📁 文档列表

| 文件 | 说明 | 适合人群 |
|------|------|----------|
| [QUICKSTART.md](QUICKSTART.md) | 快速入门指南 | 想快速安装的用户 |
| [README.md](README.md) | 完整安装文档 | 首次安装或需要详细了解 |
| [install_geneformer.sh](install_geneformer.sh) | 自动化安装脚本 | 所有用户（推荐） |
| [requirements.txt](requirements.txt) | Python包依赖清单 | 使用pip安装的用户 |
| [environment.yml](environment.yml) | Conda环境配置文件 | 使用conda env的用户 |
| [TROUBLESHOOTING.md](TROUBLESHOOTING.md) | 问题排查指南 | 遇到安装问题 |
| [test_installation.py](test_installation.py) | 安装验证脚本 | 验证安装是否成功 |

---

## 💻 系统要求

| 项目 | 最低要求 | 推荐配置 |
|------|---------|---------|
| 操作系统 | CentOS 7+ / Ubuntu 18.04+ | CentOS 7+ |
| Python | 3.10 | 3.10 |
| 内存 | 8GB | 16GB+ |
| 磁盘空间 | 10GB | 20GB+ |
| GCC | 4.8.5+ | 7.0+ |
| GLIBC | 2.17+ | 2.27+ |
| GPU | 可选 | NVIDIA CUDA GPU |

**已测试环境**: CentOS 7, GCC 4.8.5, GLIBC 2.17

---

## 🚀 快速开始

### 方法1: 一键安装（推荐）

```bash
# 进入文档目录
cd /home/xilab/software/Geneformer_install_docs

# 运行安装脚本
bash install_geneformer.sh
```

### 方法2: 使用Conda环境文件

```bash
# 创建环境（指定路径）
conda env create -f environment.yml -p /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 激活环境
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 克隆Geneformer（需要git-lfs）
git clone https://huggingface.co/ctheodoris/Geneformer /home/xilab/software/Geneformer

# 安装Geneformer
cd /home/xilab/software/Geneformer && pip install .
```

---

## 📖 文档说明

### QUICKSTART.md
- 快速安装指南
- 最少的步骤完成安装
- 基本验证测试

### README.md
- 详细的安装说明
- 系统要求和环境配置
- 完整的安装步骤
- 已安装软件包版本列表
- 常见问题解答

### install_geneformer.sh
- 自动化安装脚本
- 包含所有安装步骤
- 自动验证安装结果
- 适用于CentOS 7 + GCC 4.8.5环境

### requirements.txt
- Python包依赖清单
- 包含特定版本要求
- 包含详细的注释说明
- 适用于pip安装

### environment.yml
- Conda环境配置文件
- 包含Conda包和pip包
- 可用于复现完全相同的环境

### TROUBLESHOOTING.md
- 详细的问题排查指南
- 按问题类型分类
- 包含错误信息和解决方案
- 调试技巧

### test_installation.py
- 自动化安装验证脚本
- 检查所有关键组件
- 提供详细的测试报告
- 适用于安装后验证

---

## 📦 安装后的环境

### 安装文档包路径
```
/home/xilab/software/Geneformer_install_docs/
```

### Conda环境路径
```
/home/xilab/software/miniconda-envs/mouse-geneformer-2
```

### Geneformer代码路径
```
/home/xilab/software/Geneformer
```

### 主要软件版本
| 软件 | 版本 |
|------|------|
| Geneformer | 0.1.0 |
| PyTorch | 2.6.0+cu124 |
| Transformers | 4.44.0 |
| Accelerate | 1.12.0 |
| Datasets | 4.6.1 |
| PEFT | 0.18.1 |

---

## ✅ 验证安装

### 方法1: 使用验证脚本（推荐）

```bash
# 运行完整测试脚本
/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin/python \
    /home/xilab/software/Geneformer_install_docs/test_installation.py
```

### 方法2: 手动验证

```bash
# 激活环境
conda activate /home/xilab/software/miniconda-envs/mouse-geneformer-2

# 快速验证
python -c "import geneformer; print('Geneformer 安装成功！')"

# 查看详细信息
python -c "
import geneformer
import torch
import transformers
import peft

print('Geneformer: OK')
print('PyTorch:', torch.__version__)
print('CUDA:', torch.cuda.is_available())
print('Transformers:', transformers.__version__)
"
```

---

## 🔧 常见问题

如果遇到安装问题，请：
1. 查看 [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
2. 检查系统兼容性（GCC 4.8.5, GLIBC 2.17）
3. 确保使用Conda安装编译依赖的包

---

## 📚 更多资源

- [Geneformer GitHub](https://github.com/jkobject/geneformer)
- [Geneformer HuggingFace](https://huggingface.co/ctheodoris/Geneformer)
- [Geneformer 论文](https://www.nature.com/articles/s41586-023-06139-9)

---

## 📝 安装文档版本

- **创建时间**: 2026-03-04
- **测试环境**: CentOS 7, GCC 4.8.5, GLIBC 2.17
- **Geneformer版本**: 0.1.0

---

## 📧 获取帮助

如遇到文档未覆盖的问题，请：
1. 查看 [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
2. 访问 [Geneformer GitHub Issues](https://github.com/jkobject/geneformer/issues)
3. 检查系统日志和错误信息
