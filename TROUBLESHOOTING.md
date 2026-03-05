# Geneformer 安装问题排查指南

## 目录
1. [编译相关问题](#编译相关问题)
2. [依赖包问题](#依赖包问题)
3. [CUDA相关问题](#cuda相关问题)
4. [Git和下载问题](#git和下载问题)
5. [运行时问题](#运行时问题)
6. [系统兼容性问题](#系统兼容性问题)

---

## 编译相关问题

### 问题1: GCC编译错误 - `__has_builtin not detected`

**错误信息:**
```
error: '__has_builtin' macro is not a supported compiler builtin
```

**原因:**
- 系统GCC版本太旧（4.8.5），不支持现代C++特性
- pip尝试从源码编译包

**解决方案:**
```bash
# 使用Conda安装预编译的包，不要用pip
conda install -y -p /path/to/env pandas numpy scipy scikit-learn

# 而不是
# pip install pandas numpy scipy scikit-learn
```

**相关包:**
- pandas
- numpy
- scipy
- scikit-learn
- pyarrow
- h5py
- greenlet
- llvmlite
- numba

---

### 问题2: C99模式编译错误

**错误信息:**
```
error: 'for' loop initial declarations are only allowed in C99 mode
```

**原因:**
- 旧版本GCC默认不支持C99
- tdigest的新版本需要C99

**解决方案:**
```bash
# 安装旧版本tdigest
pip install "tdigest==0.4.1.0"
```

---

## 依赖包问题

### 问题3: `SpecialTokensMixin` 导入错误

**错误信息:**
```python
ImportError: cannot import name 'SpecialTokensMixin' from 'transformers'
```

**原因:**
- transformers版本不兼容
- Geneformer需要特定版本的transformers

**解决方案:**
```bash
# 安装兼容的transformers版本
pip install transformers==4.44.0
```

---

### 问题4: `EncoderDecoderCache` 导入错误

**错误信息:**
```python
ImportError: cannot import name 'EncoderDecoderCache' from 'transformers'
```

**原因:**
- peft 0.18.1需要transformers 4.44.0+
- 旧版本transformers没有这个类

**解决方案:**
```bash
# 确保transformers版本 >= 4.44.0
pip install "transformers>=4.44.0"
```

---

### 问题5: `clear_device_cache` 导入错误

**错误信息:**
```python
ImportError: cannot import name 'clear_device_cache' from 'accelerate.utils.memory'
```

**原因:**
- peft需要较新版本的accelerate
- accelerate版本太旧

**解决方案:**
```bash
# 升级accelerate
pip install "accelerate>=0.21.0"
```

---

### 问题6: `pkg_resources` 模块缺失

**错误信息:**
```python
ModuleNotFoundError: No module named 'pkg_resources'
```

**原因:**
- setuptools 82.0.0移除了pkg_resources
- Geneformer的某些依赖仍使用pkg_resources

**解决方案:**
```bash
# 降级setuptools
pip install "setuptools==69.5.1"
```

---

## CUDA相关问题

### 问题7: GLIBC版本不匹配

**错误信息:**
```
version 'GLIBC_2.27' not found (required by /lib64/libcudart.so.12)
```

**原因:**
- CUDA PyTorch需要GLIBC 2.27+
- 系统只有GLIBC 2.17（CentOS 7默认）

**解决方案1: 使用CPU-only PyTorch**
```bash
conda install -y -p /path/to/env pytorch torchvision torchaudio cpuonly -c pytorch
```

**解决方案2: 使用Conda安装CUDA PyTorch**
```bash
# Conda的CUDA版本通常更兼容旧系统
conda install -y -p /path/to/env pytorch torchvision torchaudio -c pytorch
```

---

### 问题8: CUDA不可用

**检查:**
```python
import torch
print("CUDA available:", torch.cuda.is_available())
```

**如果输出False:**

**可能原因1: 驱动未安装**
```bash
# 检查NVIDIA驱动
nvidia-smi

# 如果命令不存在，需要安装NVIDIA驱动
```

**可能原因2: PyTorch是CPU版本**
```bash
# 检查PyTorch版本
python -c "import torch; print(torch.__version__)"

# 如果包含+cu124说明是CUDA版本
# 如果是纯数字说明是CPU版本，需要重新安装
```

---

## Git和下载问题

### 问题9: git-lfs命令不存在

**错误信息:**
```
git: 'lfs' is not a git command
```

**解决方案:**
```bash
# 通过Conda安装git-lfs
conda install -y -p /path/to/env git-lfs

# 或设置PATH
export PATH="/path/to/env/bin:$PATH"
```

---

### 问题10: Geneformer克隆不完整

**错误信息:**
```
error: http: unable to verify certificate
或
fatal: 远端意外挂断了
```

**原因:**
- git-lfs未正确配置
- PATH未包含环境的bin目录

**解决方案:**
```bash
# 设置PATH
export PATH="/home/xilab/software/miniconda-envs/mouse-geneformer-2/bin:$PATH"

# 重新克隆
git clone https://huggingface.co/ctheodoris/Geneformer /home/xilab/software/Geneformer
```

---

### 问题11: 网络超时

**错误信息:**
```
WARNING: Connection timed out while downloading
```

**解决方案:**
```bash
# 使用国内镜像
pip install -i https://pypi.tuna.tsinghua.edu.cn/simple package_name

# 或增加超时时间
pip install --default-timeout=1000 package_name
```

---

## 运行时问题

### 问题12: ModuleNotFoundError

**错误信息:**
```python
ModuleNotFoundError: No module named 'xxx'
```

**解决方案:**
```bash
# 检查环境是否激活
conda activate /path/to/env

# 或检查PATH
echo $PATH | grep "/path/to/env/bin"

# 重新安装缺失的包
pip install xxx
```

---

### 问题13: 版本冲突警告

**错误信息:**
```
ERROR: pip's dependency resolver does not currently take into account all the package versions
```

**解决方案:**
```bash
# 按照特定顺序安装
pip install --upgrade pip
pip install transformers==4.44.0
pip install accelerate==1.12.0
pip install datasets==4.6.1
```

---

## 系统兼容性问题

### 问题14: 内存不足

**错误信息:**
```
MemoryError: Cannot allocate memory
```

**解决方案:**
```bash
# 增加swap空间
sudo dd if=/dev/zero of=/swapfile bs=1G count=8
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
```

---

### 问题15: 磁盘空间不足

**检查:**
```bash
df -h
```

**解决方案:**
```bash
# 清理conda缓存
conda clean --all -y

# 清理pip缓存
pip cache purge

# 删除不需要的包
conda remove -n env_name --all
```

---

## 获取帮助

如果以上方案都无法解决问题：

1. **收集信息:**
   ```bash
   # 系统信息
   uname -a
   cat /etc/os-release

   # GCC和GLIBC版本
   gcc --version
   ldd --version

   # Python和包版本
   python --version
   pip list

   # Conda信息
   conda info
   conda list
   ```

2. **查看日志:**
   - 安装日志
   - 错误堆栈跟踪

3. **参考资源:**
   - [Geneformer GitHub Issues](https://github.com/jkobject/geneformer/issues)
   - [HuggingFace Forums](https://discuss.huggingface.co/)
   - [Conda Documentation](https://docs.conda.io/)

---

## 调试技巧

### 1. 逐步安装

```bash
# 不要一次安装所有包，逐步安装并验证
conda install -y -p /path/to/env python=3.10
# 测试
/path/to/env/bin/python --version

conda install -y -p /path/to/env pandas
# 测试
/path/to/env/bin/python -c "import pandas"
```

### 2. 查看详细错误

```bash
# 使用pip的verbose模式
pip install -vvv package_name

# 使用conda的debug模式
conda install --debug package_name
```

### 3. 隔离测试

```bash
# 创建最小测试环境
conda create -n test python=3.10
conda activate test
pip install transformers==4.44.0
python -c "import transformers"
```

---

## 版本兼容性矩阵

| 包 | 测试通过的版本 | 说明 |
|---|---|---|
| Python | 3.10 | 推荐使用3.10 |
| PyTorch | 2.6.0+cu124 | CUDA版本 |
| Transformers | 4.44.0 | 必须使用此版本 |
| Accelerate | 1.12.0 | 兼容peft |
| Datasets | 4.6.1 | 稳定版本 |
| PEFT | 0.18.1 | 通过Conda安装 |
| Setuptools | 69.5.1 | pkg_resources兼容 |
| tdigest | 0.4.1.0 | 避免编译 |
| NumPy | <2.0 | 兼容性问题 |
