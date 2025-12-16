# 完全删除Windows Store版本Python的脚本

Write-Host "===== 完全删除Windows Store版本Python =====" -ForegroundColor Green
Write-Host "正在执行彻底删除操作..." -ForegroundColor Cyan

# 1. 卸载所有Python相关的UWP应用
Write-Host "1. 卸载所有Python相关的UWP应用..." -ForegroundColor Yellow
$pythonApps = Get-AppxPackage -AllUsers | Where-Object { $_.Name -like "*Python*" }

if ($pythonApps) {
    foreach ($app in $pythonApps) {
        Write-Host "正在卸载: $($app.Name)" -ForegroundColor Cyan
        Remove-AppxPackage -Package $app.PackageFullName -AllUsers -ErrorAction SilentlyContinue
    }
    Write-Host "✓ 已卸载所有Python UWP应用" -ForegroundColor Green
} else {
    Write-Host "✓ 没有找到Python UWP应用" -ForegroundColor Green
}

# 2. 删除WindowsApps目录中的Python文件
Write-Host "2. 删除WindowsApps目录中的Python文件..." -ForegroundColor Yellow

# 找到WindowsApps目录
$windowsAppsPath = "C:\Users\$env:USERNAME\AppData\Local\Microsoft\WindowsApps"

# Python相关文件列表
$pythonFilesToDelete = @(
    "python.exe",
    "python3.exe",
    "pythonw.exe",
    "pythonw3.exe",
    "pip.exe",
    "pip3.exe"
)

# 删除所有Python相关文件
foreach ($file in $pythonFilesToDelete) {
    $filePath = Join-Path -Path $windowsAppsPath -ChildPath $file
    if (Test-Path $filePath) {
        try {
            # 使用icacls获取权限并删除
            icacls "$filePath" /grant Everyone:F /T | Out-Null
            Remove-Item -Path $filePath -Force -Confirm:$false
            Write-Host "✓ 已删除: $file" -ForegroundColor Green
        } catch {
            Write-Host "✗ 删除失败: $file - $($_.Exception.Message)" -ForegroundColor Red
        }
    } else {
        Write-Host "✓ 未找到: $file" -ForegroundColor Green
    }
}

# 3. 清理环境变量
Write-Host "3. 清理环境变量中的WindowsApps路径..." -ForegroundColor Yellow

# 获取当前用户Path
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")

# 获取系统Path
$systemPath = [Environment]::GetEnvironmentVariable("Path", "Machine")

# 检查并清理用户Path
$cleanUserPath = $userPath -split ';' | Where-Object { $_ -notlike "*WindowsApps*" } | Where-Object { $_ -ne "" }
[Environment]::SetEnvironmentVariable("Path", ($cleanUserPath -join ";"), "User")
Write-Host "✓ 已清理用户环境变量" -ForegroundColor Green

# 检查并清理系统Path
$cleanSystemPath = $systemPath -split ';' | Where-Object { $_ -notlike "*WindowsApps*" } | Where-Object { $_ -ne "" }
[Environment]::SetEnvironmentVariable("Path", ($cleanSystemPath -join ";"), "Machine")
Write-Host "✓ 已清理系统环境变量" -ForegroundColor Green

# 4. 验证删除结果
Write-Host "4. 验证删除结果..." -ForegroundColor Yellow

# 检查Python命令是否仍然可用
$pythonFound = $false
try {
    $pythonPath = Get-Command python -ErrorAction SilentlyContinue
    if ($pythonPath) {
        Write-Host "✗ 警告：仍然能找到Python: $($pythonPath.Path)" -ForegroundColor Red
        $pythonFound = $true
    }
} catch {
    Write-Host "✓ 系统中已没有Python命令" -ForegroundColor Green
}

# 检查WindowsApps目录
$remainingPythonFiles = Get-ChildItem -Path $windowsAppsPath -Filter "python*.exe" -ErrorAction SilentlyContinue
if ($remainingPythonFiles) {
    Write-Host "✗ 警告：WindowsApps目录中仍然有Python文件：" -ForegroundColor Red
    foreach ($file in $remainingPythonFiles) {
        Write-Host "  - $($file.Name)" -ForegroundColor Red
    }
    $pythonFound = $true
} else {
    Write-Host "✓ WindowsApps目录中没有Python文件" -ForegroundColor Green
}

# 5. 最终结果
Write-Host "" -ForegroundColor Green
if ($pythonFound) {
    Write-Host "⚠️  删除操作已完成，但系统中仍可能有Python残留" -ForegroundColor Yellow
    Write-Host "建议重启计算机后再次检查" -ForegroundColor Yellow
} else {
    Write-Host "✅ Windows Store版本Python已完全删除！" -ForegroundColor Green
}

Write-Host "" -ForegroundColor Green
Write-Host "下一步：请安装官方Python到C盘" -ForegroundColor Cyan
Write-Host "安装路径建议：C:\Python312" -ForegroundColor Cyan