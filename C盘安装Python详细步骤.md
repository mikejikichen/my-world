# C盘安装Python详细步骤

## 步骤1：卸载Windows Store版本的Python

1. 打开**设置** → **应用** → **应用和功能**
2. 在搜索框中输入"Python"
3. 选择"Python 3.13"（或你当前安装的版本）
4. 点击"卸载"
5. 按照提示完成卸载过程
6. 重启电脑以确保卸载彻底

## 步骤2：下载官方Python安装包

1. 访问Python官方网站：https://www.python.org/downloads/
2. 点击"Download Python 3.x.x"（选择最新稳定版本）
3. 等待下载完成

## 步骤3：安装官方Python到C盘

1. 双击下载的安装包（通常命名为`python-3.x.x.exe`）

2. **非常重要**：
   - 勾选"Add Python 3.x to PATH"选项
   - 点击"Customize installation"（自定义安装）

3. 在"Optional Features"页面：
   - 保持所有选项默认勾选
   - 点击"Next"

4. 在"Advanced Options"页面：
   - 勾选"Install for all users"
   - 修改"Install location"为`C:\Python3x`（例如`C:\Python313`）
   - 勾选"Add Python to environment variables"
   - 勾选"Precompile standard library"
   - 点击"Install"

5. 等待安装完成
6. 点击"Close"

## 步骤4：验证安装

1. 打开**命令提示符**（Win+R → 输入`cmd` → 回车）
2. 运行以下命令验证Python版本：
   ```bash
   python --version
   ```
3. 运行以下命令验证pip：
   ```bash
   pip --version
   ```
4. 运行以下命令查看Python安装路径：
   ```bash
   where python
   ```
   - 输出应该包含`C:\Python3x\python.exe`

## 步骤5：生成EXE文件

1. 安装PyInstaller：
   ```bash
   pip install pyinstaller
   ```

2. 导航到你的Python脚本目录：
   ```bash
   cd d:\exe生成
   ```

3. 生成EXE文件：
   ```bash
   pyinstaller --onefile --windowed test_script.py
   ```

4. 检查生成的EXE文件：
   - 生成的EXE文件将在`dist`目录中
   - 文件名：`test_script.exe`

## 步骤6：测试EXE文件

1. 双击`dist\test_script.exe`运行
2. 应该可以看到GUI窗口正常显示
3. 测试所有功能按钮是否正常工作

## 常见问题解决

### 1. 提示"python不是内部或外部命令"

- 检查是否勾选了"Add Python to PATH"
- 如果未勾选，需要手动添加Python到环境变量
- 或者重新安装Python并勾选该选项

### 2. 安装PyInstaller失败

- 尝试更新pip：`pip install --upgrade pip`
- 尝试使用管理员权限运行命令提示符

### 3. EXE文件运行出错

- 确保所有依赖都已正确安装
- 检查是否缺少外部资源文件（如图标、数据文件等）
- 尝试使用`--debug`参数生成以便调试

## 验证安装成功的标志

- ✅ `python --version`显示Python版本
- ✅ `where python`显示`C:\Python3x\python.exe`
- ✅ `pip install pyinstaller`安装成功
- ✅ 可以成功生成和运行EXE文件

## 紧急联系

如果在安装过程中遇到任何问题，请随时联系我，我会提供进一步的帮助！