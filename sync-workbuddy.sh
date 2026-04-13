#!/bin/bash
# WorkBuddy Config Sync Script
# 用法: ./sync-workbuddy.sh [push|pull|status]

REPO="https://github.com/kioooice/workbuddy.git"
BACKUP_DIR="$HOME/.workbuddy.bak"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

case "${1:-pull}" in
  push)
    echo "📤 推送本地更改到 GitHub..."
    cd "$HOME/.workbuddy" || exit 1
    git add -A
    git commit -m "sync: $(date +'%Y-%m-%d %H:%M')"
    git push origin master
    echo "✅ 推送完成"
    ;;

  pull)
    echo "📥 从 GitHub 拉取最新配置..."

    # 如果已存在配置，先备份
    if [ -d "$HOME/.workbuddy" ]; then
      echo "📦 备份现有配置到 $BACKUP_DIR.$TIMESTAMP"
      cp -r "$HOME/.workbuddy" "$BACKUP_DIR.$TIMESTAMP"
    fi

    # 拉取最新
    cd "$HOME/.workbuddy" || {
      echo "📁 目录不存在，克隆仓库..."
      git clone "$REPO" "$HOME/.workbuddy"
    }

    cd "$HOME/.workbuddy"
    git pull origin master
    echo "✅ 拉取完成"
    ;;

  status)
    echo "📊 查看同步状态..."
    cd "$HOME/.workbuddy"
    git status
    echo ""
    echo "远程: $(git remote get-url origin)"
    echo "最新提交: $(git log -1 --format='%h %s' --abbrev-commit)"
    ;;

  *)
    echo "用法: sync-workbuddy.sh [push|pull|status]"
    echo "  push   - 推送本地更改到 GitHub"
    echo "  pull   - 从 GitHub 拉取最新配置 (默认)"
    echo "  status - 查看同步状态"
    ;;
esac
