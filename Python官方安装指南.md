# Python官方安装指南

## 1. 下载官方Python安装包

1. 打开浏览器，访问Python官方下载页面：[https://www.python.org/downloads/windows/](https://www.python.org/downloads/windows/)
2. 在"Stable Releases"部分，点击最新稳定版本的"Download Windows installer (64-bit)"链接
3. 下载完成后，找到下载的`.exe`安装文件

## 2. 安装Python到C盘

1. 双击下载的安装文件，启动安装程序
2. **重要**：勾选底部的`Add Python X.Y to PATH`选项（X.Y表示版本号）
3. 选择`Customize installation`（自定义安装）
4. 在可选功能页面，保持默认选项，点击`Next`
5. 在高级选项页面，进行如下设置：
   - 勾选`Install for all users`
   - 安装路径设置为：`C:\PythonXX`（XX为版本号，如312表示Python 3.12）
   - 勾选所有其他高级选项
6. 点击`Install`开始安装
7. 安装完成后，点击`Close`

## 3. 验证Python安装

1. 打开命令提示符（Win+R，输入cmd，回车）
2. 运行以下命令检查Python版本：
   ```
   python --version
   ```
3. 运行以下命令检查pip版本：
   ```
   pip --version
   ```
4. 如果能看到版本信息，说明安装成功

## 4. 后续步骤

安装成功后，可以继续安装PyInstaller并生成EXE文件：

1. 安装PyInstaller：
   ```
   pip install pyinstaller
   ```
2. 生成EXE文件：
   ```
   pyinstaller --onefile --windowed test_script.py
   ```
