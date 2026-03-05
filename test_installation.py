#!/usr/bin/env python3
"""
Geneformer 安装验证脚本

用法:
    python test_installation.py
    或指定环境路径:
    /path/to/env/bin/python test_installation.py
"""

import sys
import traceback

# 测试结果收集
test_results = []

def test_import(module_name, description):
    """测试模块导入"""
    try:
        __import__(module_name)
        test_results.append(("PASS", description, module_name))
        print(f"✓ {description}")
        return True
    except Exception as e:
        test_results.append(("FAIL", description, f"{module_name}: {str(e)}"))
        print(f"✗ {description}: {str(e)}")
        return False

def test_version(module_name, attr="__version__", description=""):
    """测试模块版本"""
    try:
        module = __import__(module_name)
        version = getattr(module, attr, "Unknown")
        test_results.append(("PASS", description, f"{module_name} {version}"))
        print(f"✓ {description}: {version}")
        return True
    except Exception as e:
        test_results.append(("FAIL", description, str(e)))
        print(f"✗ {description}: {str(e)}")
        return False

def test_function(description, func):
    """测试函数执行"""
    try:
        result = func()
        test_results.append(("PASS", description, str(result)))
        print(f"✓ {description}: {result}")
        return True
    except Exception as e:
        test_results.append(("FAIL", description, str(e)))
        print(f"✗ {description}: {str(e)}")
        return False

def main():
    print("=" * 60)
    print("Geneformer 安装验证测试")
    print("=" * 60)
    print()

    # 测试1: 基础模块导入
    print("1. 基础模块导入测试")
    print("-" * 40)
    test_import("geneformer", "Geneformer")
    test_import("torch", "PyTorch")
    test_import("transformers", "Transformers")
    test_import("peft", "PEFT")
    test_import("accelerate", "Accelerate")
    test_import("datasets", "Datasets")
    print()

    # 测试2: 版本信息
    print("2. 版本信息测试")
    print("-" * 40)
    test_version("torch", "__version__", "PyTorch版本")
    test_version("transformers", "__version__", "Transformers版本")
    test_version("peft", "__version__", "PEFT版本")
    test_version("accelerate", "__version__", "Accelerate版本")
    test_version("datasets", "__version__", "Datasets版本")
    print()

    # 测试3: CUDA检测
    print("3. CUDA环境测试")
    print("-" * 40)
    try:
        import torch
        cuda_available = torch.cuda.is_available()
        test_results.append(("PASS", "CUDA可用性", str(cuda_available)))
        print(f"✓ CUDA可用: {cuda_available}")

        if cuda_available:
            cuda_version = torch.version.cuda
            device_count = torch.cuda.device_count()
            device_name = torch.cuda.get_device_name(0) if device_count > 0 else "N/A"

            test_results.append(("PASS", "CUDA版本", cuda_version))
            test_results.append(("PASS", "GPU数量", str(device_count)))
            test_results.append(("PASS", "GPU名称", device_name))

            print(f"  CUDA版本: {cuda_version}")
            print(f"  GPU数量: {device_count}")
            print(f"  GPU名称: {device_name}")
    except Exception as e:
        test_results.append(("FAIL", "CUDA检测", str(e)))
        print(f"✗ CUDA检测失败: {str(e)}")
    print()

    # 测试4: 特殊功能测试
    print("4. 特殊功能测试")
    print("-" * 40)

    # 测试transformers特殊类
    try:
        from transformers import Cache, DynamicCache, EncoderDecoderCache, SpecialTokensMixin
        test_results.append(("PASS", "Transformers特殊类", "全部可用"))
        print("✓ Transformers特殊类: Cache, DynamicCache, EncoderDecoderCache, SpecialTokensMixin")
    except ImportError as e:
        test_results.append(("FAIL", "Transformers特殊类", str(e)))
        print(f"✗ Transformers特殊类: {str(e)}")

    # 测试accelerate特殊函数
    try:
        from accelerate.utils.memory import clear_device_cache
        test_results.append(("PASS", "Accelerate内存管理", "clear_device_cache可用"))
        print("✓ Accelerate内存管理: clear_device_cache")
    except ImportError as e:
        test_results.append(("FAIL", "Accelerate内存管理", str(e)))
        print(f"✗ Accelerate内存管理: {str(e)}")

    # 测试pkg_resources
    try:
        import pkg_resources
        test_results.append(("PASS", "pkg_resources", "可用"))
        print("✓ pkg_resources: 可用")
    except ImportError as e:
        test_results.append(("FAIL", "pkg_resources", str(e)))
        print(f"✗ pkg_resources: {str(e)}")
    print()

    # 测试5: Python环境信息
    print("5. Python环境信息")
    print("-" * 40)
    print(f"✓ Python版本: {sys.version}")
    print(f"✓ Python路径: {sys.executable}")
    print()

    # 测试总结
    print("=" * 60)
    print("测试总结")
    print("=" * 60)

    passed = sum(1 for r in test_results if r[0] == "PASS")
    failed = sum(1 for r in test_results if r[0] == "FAIL")
    total = len(test_results)

    print(f"总测试数: {total}")
    print(f"通过: {passed}")
    print(f"失败: {failed}")

    if failed > 0:
        print()
        print("失败的测试:")
        print("-" * 40)
        for result in test_results:
            if result[0] == "FAIL":
                print(f"  {result[1]}: {result[2]}")
        print()
        print("建议: 查看TROUBLESHOOTING.md获取解决方案")
        return 1
    else:
        print()
        print("🎉 所有测试通过！Geneformer安装成功！")
        return 0

if __name__ == "__main__":
    try:
        exit_code = main()
        sys.exit(exit_code)
    except KeyboardInterrupt:
        print("\n\n测试被用户中断")
        sys.exit(1)
    except Exception as e:
        print(f"\n\n测试过程中发生未预期的错误:")
        print(traceback.format_exc())
        sys.exit(1)
