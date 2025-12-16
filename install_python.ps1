# Python官方自动安装脚本

Write-Host "===== Python官方自动安装脚本 =====" -ForegroundColor Green
Write-Host "正在检查系统环境..." -ForegroundColor Cyan

# 检查是否已经安装Python
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "系统已安装Python: $(python --version)" -ForegroundColor Yellow
    exit 0
}

Write-Host "正在下载最新的Python官方安装包..." -ForegroundColor Cyan

# 下载最新Python安装包
$pythonUrl = "https://www.python.org/ftp/python/3.12.4/python-3.12.4-amd64.exe"
$installerPath = "$env:TEMP\python-3.12.4-amd64.exe"

Invoke-WebRequest -Uri $pythonUrl -OutFile $installerPath

Write-Host "下载完成，正在安装Python到C盘..." -ForegroundColor Cyan

# 安装Python到C盘
$installArgs = @(
    "/quiet",
    "/passive",
    "InstallAllUsers=1",
    "TargetDir=C:\Python312",
    "PrependPath=1",
    "Include_test=0",
    "Include_doc=0",
    "Include_dev=0"
)

Start-Process -FilePath $installerPath -ArgumentList $installArgs -Wait

Write-Host "安装完成，正在验证..." -ForegroundColor Cyan

# 验证安装
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "===== 安装成功！ =====" -ForegroundColor Green
    Write-Host "Python版本: $(python --version)" -ForegroundColor Green
    Write-Host "Python安装路径: C:\Python312" -ForegroundColor Green
    Write-Host "Pip版本: $(pip --version)" -ForegroundColor Green
    Write-Host "" -ForegroundColor Green
    Write-Host "接下来可以安装PyInstaller: pip install pyinstaller" -ForegroundColor Yellow
} else {
    Write-Host "===== 安装失败！ =====" -ForegroundColor Red
    Write-Host "请手动安装Python，步骤如下:" -ForegroundColor Red
    Write-Host "1. 访问 https://www.python.org/downloads/windows/" -ForegroundColor Red
    Write-Host "2. 下载64位安装包" -ForegroundColor Red
    Write-Host "3. 勾选Add Python to PATH" -ForegroundColor Red
    Write-Host "4. 选择Customize installation" -ForegroundColor Red
    Write-Host "5. 安装路径设置为C:\Python312" -ForegroundColor Red
}

# 清理临时文件
Remove-Item -Path $installerPath -ErrorAction SilentlyContinue