# Python环境修复脚本

Write-Host "===== Python环境修复脚本 =====" -ForegroundColor Green

# 1. 彻底删除Windows Store版本Python
Write-Host "1. 正在彻底删除Windows Store版本Python..." -ForegroundColor Cyan

# 卸载所有Python相关的UWP应用
Get-AppxPackage -Name "*Python*" | Remove-AppxPackage -AllUsers

# 删除WindowsApps目录中的Python文件
$pythonFiles = @(
    "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python.exe",
    "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python3.exe",
    "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\pythonw.exe",
    "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\pythonw3.exe"
)

foreach ($file in $pythonFiles) {
    if (Test-Path $file) {
        Remove-Item -Path $file -Force
        Write-Host "已删除: $file" -ForegroundColor Green
    }
}

# 2. 验证删除结果
Write-Host "2. 验证Windows Store版本是否已删除..." -ForegroundColor Cyan
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "警告：仍然能找到Python: $(Get-Command python).Path" -ForegroundColor Yellow
} else {
    Write-Host "✓ Windows Store版本已成功删除" -ForegroundColor Green
}

Write-Host "" -ForegroundColor Green
Write-Host "3. 安装官方Python指南:" -ForegroundColor Cyan
Write-Host "请按照以下步骤手动安装官方Python：" -ForegroundColor Cyan
Write-Host "1. 访问: https://www.python.org/downloads/windows/" -ForegroundColor White
Write-Host "2. 下载64位安装包" -ForegroundColor White
Write-Host "3. 运行安装程序，勾选'Add Python to PATH'" -ForegroundColor White
Write-Host "4. 选择'Customize installation'" -ForegroundColor White
Write-Host "5. 设置安装路径为: C:\Python312" -ForegroundColor White
Write-Host "6. 安装完成后运行: python --version" -ForegroundColor White

Write-Host "" -ForegroundColor Green
Write-Host "环境修复完成！" -ForegroundColor Green