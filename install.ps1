# 把技能复制到 agent 宿主的技能目录（Windows / PowerShell）
# 用法: .\install.ps1 [-Target <目录>]
param(
    [string]$Target
)

$ErrorActionPreference = "Stop"

if (-not $Target) {
    $AgentHost = $env:AGENT_SKILLS_HOST
    if (-not $AgentHost) {
        $DetectedHosts = @(
            if ($env:CODEX_THREAD_ID -or $env:CODEX_SESSION_ID -or $env:CODEX_HOME) { "codex" }
            if ($env:CLAUDECODE -or $env:CLAUDE_CODE_ENTRYPOINT) { "claude" }
            if ($env:WORKBUDDY_SESSION_ID -or $env:WORKBUDDY_HOME -or ($env:Path -replace '\\', '/') -like '*/.workbuddy/binaries/*') {
                "workbuddy"
            }
        )
        if ($DetectedHosts.Count -ne 1) {
            throw "无法唯一识别当前宿主。请传入 -Target，或设置 AGENT_SKILLS_HOST 为 codex、claude 或 workbuddy。"
        }
        $AgentHost = $DetectedHosts[0]
    }
    $AgentRoot = switch -CaseSensitive ($AgentHost) {
        "codex" { if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" } }
        "claude" { if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME ".claude" } }
        "workbuddy" { if ($env:WORKBUDDY_HOME) { $env:WORKBUDDY_HOME } else { Join-Path $HOME ".workbuddy" } }
        default { throw "不支持的 AGENT_SKILLS_HOST: $AgentHost。请使用 codex、claude、workbuddy 或传入 -Target。" }
    }
    $Target = Join-Path $AgentRoot "skills"
}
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
