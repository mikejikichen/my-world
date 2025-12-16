# 强制删除Windows Store Python脚本

Write-Host "===== 强制删除Windows Store Python脚本 =====" -ForegroundColor Green

# 直接删除WindowsApps目录中的Python文件
$pythonPath = "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python.exe"
$python3Path = "C:\Users\Administrator\AppData\Local\Microsoft\WindowsApps\python3.exe"

# 强制删除文件
if (Test-Path $pythonPath) {
    Remove-Item -Path $pythonPath -Force -Confirm:$false
    Write-Host "已强制删除: $pythonPath" -ForegroundColor Green
}

if (Test-Path $python3Path) {
    Remove-Item -Path $python3Path -Force -Confirm:$false
    Write-Host "已强制删除: $python3Path" -ForegroundColor Green
}

# 验证删除结果
Write-Host "验证删除结果..." -ForegroundColor Cyan

# 使用cmd.exe来检查，避免PowerShell的语法问题
cmd.exe /c "where python 2>nul || echo Python已成功删除"
cmd.exe /c "python --version 2>nul || echo Python未安装"

Write-Host "" -ForegroundColor Green
Write-Host "删除操作完成！" -ForegroundColor Green
Write-Host "请现在安装官方Python到C盘。" -ForegroundColor Cyan