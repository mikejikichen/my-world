# Python彻底卸载与官方安装指南

## 第一步：彻底卸载Windows Store版本Python

### 方法一：通过设置卸载
1. 按下 `Win + I` 打开设置
2. 点击 `应用` → `应用和功能`
3. 在应用列表中找到 `Python`
4. 点击三个点，选择 `卸载`
5. 按照提示完成卸载

### 方法二：通过PowerShell卸载
打开PowerShell，运行以下命令：
```powershell
Get-AppxPackage -Name "*Python*" | Remove-AppxPackage
```

### 方法三：手动删除残留文件
删除以下路径中的Python相关文件：
```
C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python.exe
C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python3.exe
```

## 第二步：手动安装官方Python到C盘

1. **下载官方Python**：
   - 访问：https://www.python.org/downloads/windows/
   - 下载 `Windows installer (64-bit)`

2. **运行安装程序**：
   - 双击下载的 `.exe` 文件
   - **重要**：勾选 `Add Python X.Y to PATH`
   - 选择 `Customize installation`

3. **自定义安装**：
   - 可选功能保持默认，点击 `Next`

4. **高级选项**：
   - 勾选 `Install for all users`
   - **安装路径**设置为：`C:\Python312`
   - 勾选所有其他高级选项
   - 点击 `Install`

5. **验证安装**：
   - 打开命令提示符
   - 运行：`python --version`
   - 运行：`pip --version`

## 第三步：安装PyInstaller

安装完成后，运行以下命令安装PyInstaller：
```
pip install pyinstaller
```

## 第四步：生成EXE文件

运行以下命令生成EXE文件：
```
pyinstaller --onefile --windowed test_script.py
```
