# Python官方手动安装详细指南

## 第一步：直接下载官方Python安装包

点击以下链接下载最新Python官方安装包：
[Python 3.12.4 64位官方安装包](https://www.python.org/ftp/python/3.12.4/python-3.12.4-amd64.exe)

## 第二步：运行安装程序

1. 双击下载的 `python-3.12.4-amd64.exe` 文件
2. **非常重要**：勾选左下角的 `Add Python 3.12 to PATH` 选项
3. 选择 `Customize installation`（自定义安装）

## 第三步：自定义安装选项

1. 在"Optional Features"页面，保持默认选项，点击 `Next`

2. 在"Advanced Options"页面，进行以下设置：
   - ✅ 勾选 `Install for all users`
   - ✅ 勾选 `Associate files with Python`
   - ✅ 勾选 `Create shortcuts for installed applications`
   - ✅ 勾选 `Add Python to environment variables`
   - ✅ 勾选 `Precompile standard library`
   - ✅ 勾选 `Download debugging symbols`
   - ✅ 勾选 `Download debug binaries (requires VS 2017 or later)`
   - **安装路径**：设置为 `C:\Python312`

3. 点击 `Install` 开始安装

## 第四步：安装完成后验证

1. 关闭所有已打开的命令提示符窗口
2. 重新打开一个新的命令提示符窗口
3. 运行以下命令：
   ```
   python --version
   ```
   应该显示：`Python 3.12.4`

4. 运行以下命令：
   ```
   pip --version
   ```
   应该显示pip的版本信息

## 第五步：安装PyInstaller

在命令提示符中运行：
```
pip install pyinstaller
```

## 第六步：生成EXE文件

在命令提示符中，导航到 `d:\exe生成` 目录，然后运行：
```
pyinstaller --onefile --windowed test_script.py
```

## 如果仍然有问题

如果安装后仍然显示Windows Store版本的Python，请按照以下步骤操作：

1. 按 `Win + R` 打开"运行"窗口
2. 输入 `sysdm.cpl` 并按回车
3. 点击"高级"选项卡
4. 点击"环境变量"
5. 在"系统变量"中找到 `Path` 变量，点击"编辑"
6. 找到包含 `WindowsApps` 的路径，点击"删除"
7. 确保 `C:\Python312` 和 `C:\Python312\Scripts` 在Path列表的顶部
8. 点击"确定"保存更改
9. 重新打开命令提示符窗口验证
