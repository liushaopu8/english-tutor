# install.ps1 —— 在新电脑上一键建 symlink,让 Claude Code 读到此 repo 的内容
#
# 前置:
#   - Windows 开发者模式已打开(Settings > Privacy & security > For developers > Developer Mode)
#   - 已 git clone 此 repo 到 D:\ai-agent\english-tutor\
#
# 用法:
#   powershell -ExecutionPolicy Bypass -File scripts\install.ps1
#
# 会建两个链接:
#   ~/.claude/agents/english-tutor.md  → D:\ai-agent\english-tutor\agent.md   (file symlink)
#   ~/english-tutor                    → D:\ai-agent\english-tutor\workspace  (directory junction)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$AgentSrc = Join-Path $RepoRoot "agent.md"
$WorkspaceSrc = Join-Path $RepoRoot "workspace"

$UserHome = $env:USERPROFILE
$AgentLinkDir = Join-Path $UserHome ".claude\agents"
$AgentLink = Join-Path $AgentLinkDir "english-tutor.md"
$WorkspaceLink = Join-Path $UserHome "english-tutor"

Write-Host "== english-tutor install =="
Write-Host "Repo root:      $RepoRoot"
Write-Host "Agent source:   $AgentSrc"
Write-Host "Workspace src:  $WorkspaceSrc"
Write-Host ""

# 校验源文件存在
if (-not (Test-Path $AgentSrc)) { throw "缺失 agent.md: $AgentSrc" }
if (-not (Test-Path $WorkspaceSrc)) { throw "缺失 workspace/: $WorkspaceSrc" }

# 确保 ~/.claude/agents/ 目录存在
if (-not (Test-Path $AgentLinkDir)) {
    New-Item -ItemType Directory -Force -Path $AgentLinkDir | Out-Null
    Write-Host "已建 $AgentLinkDir"
}

# 处理已存在的目标(如果不是 symlink,备份;是就删掉重建)
function Remove-IfExists($path, $label) {
    if (Test-Path $path) {
        $item = Get-Item $path -Force
        if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            Write-Host "→ $label 已是链接,删掉重建"
            & cmd /c rmdir "`"$path`""  2>$null
            if (Test-Path $path) { Remove-Item $path -Force }
        } else {
            $backup = "$path.pre-install-$(Get-Date -Format yyyyMMdd-HHmmss)"
            Write-Host "→ $label 已存在实体,备份到 $backup"
            Move-Item $path $backup
        }
    }
}

Remove-IfExists $AgentLink "agent link"
Remove-IfExists $WorkspaceLink "workspace link"

# 建 symlink / junction(用 cmd mklink,PowerShell 的 New-Item -ItemType SymbolicLink
# 在某些 PS 版本上依旧要 admin,cmd 更稳)
Write-Host ""
Write-Host "建 file symlink: $AgentLink → $AgentSrc"
& cmd /c mklink "`"$AgentLink`"" "`"$AgentSrc`""

Write-Host "建 junction:    $WorkspaceLink → $WorkspaceSrc"
& cmd /c mklink /J "`"$WorkspaceLink`"" "`"$WorkspaceSrc`""

Write-Host ""
Write-Host "== 完成 =="
Write-Host "验证:"
Write-Host "  Get-Item '$AgentLink'      # LinkType 应为 SymbolicLink"
Write-Host "  Get-Item '$WorkspaceLink'  # LinkType 应为 Junction"
Write-Host ""
Write-Host "现在打开一个 Claude Code 会话,扔一个英文词(比如: gauge 什么意思)"
Write-Host "主 Claude 应该自动 spawn english-tutor agent。"
