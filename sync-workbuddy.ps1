# WorkBuddy Config Sync Script (PowerShell)
# 用法: .\sync-workbuddy.ps1 [-Action] [push|pull|status]

param(
    [ValidateSet("push", "pull", "status")]
    [string]$Action = "pull"
)

$Repo = "https://github.com/kioooice/workbuddy.git"
$WorkbuddyDir = "$env:USERPROFILE\.workbuddy"
$BackupDir = "$env:USERPROFILE\.workbuddy.bak"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

function Write-Step($msg) {
    Write-Host "  $msg" -ForegroundColor Cyan
}

function Write-Success($msg) {
    Write-Host "✅ $msg" -ForegroundColor Green
}

function Write-Warn($msg) {
    Write-Host "⚠️  $msg" -ForegroundColor Yellow
}

switch ($Action) {
    "push" {
        Write-Host "📤 推送本地更改到 GitHub..." -ForegroundColor Magenta
        Set-Location $WorkbuddyDir
        git add -A
        git commit -m "sync: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        git push origin master
        Write-Success "推送完成"
    }

    "pull" {
        Write-Host "📥 从 GitHub 拉取最新配置..." -ForegroundColor Magenta

        if (Test-Path $WorkbuddyDir) {
            $backupPath = "$BackupDir.$Timestamp"
            Write-Step "📦 备份现有配置到 $backupPath"
            Copy-Item -Recurse -Path $WorkbuddyDir -Destination $backupPath
        }

        Set-Location $WorkbuddyDir
        git pull origin master
        Write-Success "拉取完成"
    }

    "status" {
        Write-Host "📊 查看同步状态..." -ForegroundColor Magenta
        Set-Location $WorkbuddyDir
        git status
        Write-Host ""
        Write-Host "远程: $(git remote get-url origin)"
        Write-Host "最新提交: $(git log -1 --format='%h %s' --abbrev-commit)"
    }
}
