# 把技能复制到 agent 宿主的技能目录（Windows / PowerShell）
# 用法: .\install.ps1 [-Target <目录>]    默认 $env:USERPROFILE\.workbuddy\skills
param(
    [string]$Target = (Join-Path $env:USERPROFILE ".workbuddy\skills")
)

$ErrorActionPreference = "Stop"
$Src = Join-Path $PSScriptRoot "skills"

if (-not (Test-Path $Src)) {
    Write-Error "找不到 skills 目录，请在解压后的包根目录运行本脚本"
    exit 1
}

New-Item -ItemType Directory -Force -Path $Target | Out-Null
Write-Host "从: $Src"
Write-Host "到: $Target"
Write-Host ""

$installed = 0
$skipped = 0

Get-ChildItem -Path $Src -Directory | ForEach-Object {
    $dest = Join-Path $Target $_.Name
    if (Test-Path $dest) {
        Write-Host "  跳过 $($_.Name)（目标已存在，未覆盖）"
        $script:skipped++
    } else {
        Copy-Item -Path $_.FullName -Destination $dest -Recurse
        $script:installed++
    }
}

Write-Host ""
Write-Host "已安装 $installed 个，跳过 $skipped 个。"
Write-Host ""
Write-Host "后续步骤"
Write-Host "1. 重启或新建会话，让宿主重新扫描技能目录。"
Write-Host "2. create-plan 若要出 PDF，需先按 README 构建 .runtime 并安装 Python 依赖。"
Write-Host "3. 不要一次全装：技能描述会常驻上下文，只保留常用的 8-10 个更划算。"
