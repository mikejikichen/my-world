import sys
import os

print("===== Python环境诊断工具 =====")
print(f"Python版本: {sys.version}")
print(f"Python路径: {sys.executable}")
print(f"Python安装目录: {os.path.dirname(sys.executable)}")

# 检查是否是Windows Store版本
is_windows_store = False
if "WindowsApps" in sys.executable or "AppData\\Local\\Packages" in sys.executable:
    is_windows_store = True

print(f"是否为Windows Store版本: {'是' if is_windows_store else '否'}")

print("\n===== 诊断结果 =====")
if is_windows_store:
    print("❌ 当前使用的是Windows Store版本的Python，此版本有以下限制：")
    print("   - 无法使用PyInstaller等工具生成EXE文件")
    print("   - 受到沙盒环境限制")
    print("   - 文件系统访问受限")
    
    print("\n✅ 解决方案：")
    print("1. 卸载Windows Store版本的Python")
    print("2. 安装官方Python到C盘")
    print("\n详细步骤请参考：最终解决方案_详细图文指南.md")
else:
    print("✅ 当前使用的是官方版本的Python，可以正常生成EXE文件")
    
    print("\n✅ 下一步操作：")
    print("1. 安装PyInstaller: pip install pyinstaller")
    print("2. 生成EXE文件: pyinstaller --onefile --windowed test_script.py")

print("\n===== 运行测试脚本 =====")
try:
    import tkinter as tk
    print("✅ tkinter库已安装，可以正常使用GUI功能")
except ImportError:
    print("❌ tkinter库未安装，请运行: pip install tkinter")

print("\n诊断完成。按回车键退出...")
input()