# WorkBuddy 配置同步

WorkBuddy 的技能、配置、记忆系统跨设备同步方案。

## 📁 同步内容

| 文件/目录 | 说明 |
|-----------|------|
| `skills/` | 所有技能配置 |
| `IDENTITY.md` | 身份配置 |
| `SOUL.md` | 灵魂配置 |
| `USER.md` | 用户配置 |
| `sync-workbuddy.ps1` | Windows 同步脚本 |
| `sync-workbuddy.sh` | Linux/macOS 同步脚本 |

## 🚀 快速开始

### 新设备初始化

```powershell
# 1. 克隆仓库到 ~/.workbuddy
git clone https://github.com/kioooice/workbuddy.git $env:USERPROFILE\.workbuddy

# 2. 拉取最新配置
cd $env:USERPROFILE\.workbuddy
.\sync-workbuddy.ps1 -Action pull
```

### 同步命令

```powershell
# 拉取远程最新配置
.\sync-workbuddy.ps1 -Action pull

# 推送本地更改到 GitHub
.\sync-workbuddy.ps1 -Action push

# 查看同步状态
.\sync-workbuddy.ps1 -Action status
```

## ⚠️ 注意事项

1. **敏感信息**：以下文件不在同步范围内
   - `argv.json` - 启动参数
   - `mcp.json` - MCP 配置
   - `settings.json` - 用户设置

2. **冲突处理**：拉取前会自动备份现有配置到 `~/.workbuddy.bak.{timestamp}`

3. **工作记忆**：`d:/02-Projects/daily/.workbuddy/memory/` 不在此仓库，需单独同步

## 🔄 推荐工作流

```
日常使用:
  1. 完成任务 → 技能自动记录到 memory/
  2. 晚8点 → 自动整理经验、更新 MEMORY.md

定期同步 (建议每天/每次大改动后):
  .\sync-workbuddy.ps1 -Action push

换设备:
  git clone → .\sync-workbuddy.ps1 -Action pull
```

## 📝 自定义同步内容

如需修改同步范围，编辑 `.gitignore`：

```gitignore
# 添加要同步的文件
+ mcp.json
+ settings.json

# 排除的文件
skills/unwanted-skill/
```

---

*最后更新: 2026-04-14*
