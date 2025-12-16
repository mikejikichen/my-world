import sys, os

print("=== Python环境检查 ===")
print(f"Python版本: {sys.version}")
print(f"Python路径: {sys.executable}")
print(f"是否有sys.executable: {'是' if sys.executable else '否'}")

print("\n=== PATH环境变量 ===")
path_list = os.environ.get('PATH', '').split(';')
for i, path in enumerate(path_list, 1):
    print(f"{i}. {path}")

print("\n=== Python相关环境变量 ===")
python_vars = ['PYTHONPATH', 'PYTHONHOME', 'PYTHONUSERBASE']
for var in python_vars:
    value = os.environ.get(var, '未设置')
    print(f"{var}: {value}")

print("\n=== 检查常见Python安装路径 ===")
common_paths = [
    "C:\\Python314",
    "C:\\Program Files\\Python314",
    "C:\\Program Files (x86)\\Python314",
    "C:\\Users\\Administrator\\AppData\\Local\\Programs\\Python\\Python314"
]

for path in common_paths:
    python_exe = os.path.join(path, "python.exe")
    exists = os.path.exists(python_exe)
    print(f"{path}: {'存在' if exists else '不存在'}")
    if exists:
        print(f"  -> python.exe: {'存在' if os.path.exists(python_exe) else '不存在'}")
        print(f"  -> pip.exe: {'存在' if os.path.exists(os.path.join(path, 'Scripts', 'pip.exe')) else '不存在'}")

print("\n=== 检查WindowsApps目录 ===")
windows_apps_path = "C:\\Users\\Administrator\\AppData\\Local\\Microsoft\\WindowsApps"
python_files = [f for f in os.listdir(windows_apps_path) if 'python' in f.lower()]
if python_files:
    print(f"WindowsApps中找到Python相关文件: {python_files}")
else:
    print("WindowsApps中没有Python相关文件")
