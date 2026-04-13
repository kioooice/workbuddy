---
name: github-trending-cn
description: "GitHub Trending Monitor. Fetch GitHub trending repos by daily/weekly/monthly period using real GitHub Search API. Runs scripts/github_trending.py (no pip deps, stdlib only). Use when user asks for 今日热门, 本周热门, 本月热门, GitHub trending, 开源动态, or popular repos. Supports language filter (python/javascript/go/rust etc.) and GITHUB_TOKEN for higher rate limits. 触发词：GitHub、trending、开源、热门项目."
description_zh: "获取 GitHub 今日/本周/本月热门项目，支持语言过滤"
description_en: "Fetch GitHub trending repos (daily/weekly/monthly) with language filter"
version: 2.1.0
allowed-tools: Bash,Read,Write
---

# GitHub Trending CN

获取 GitHub 真实热门项目数据，支持今日 / 本周 / 本月，可按编程语言过滤，并自动生成日报。

## 快速开始

```bash
# 今日热门（默认）
python3 scripts/github_trending.py

# 本周热门，Top 25
python3 scripts/github_trending.py --period weekly --limit 25

# 本月热门，只看 Python 项目
python3 scripts/github_trending.py --period monthly --language python

# 输出 JSON（方便进一步处理）
python3 scripts/github_trending.py --period daily --json
```

## 参数说明

| 参数 | 简写 | 默认值 | 说明 |
|------|------|--------|------|
| `--period` | `-p` | `daily` | 时间范围：`daily` / `weekly` / `monthly` |
| `--limit` | `-n` | `20` | 返回项目数量 |
| `--language` | `-l` | 全部 | 编程语言过滤，如 `python`、`go`、`rust` |
| `--token` | `-t` | 环境变量 | GitHub PAT，也可设置 `GITHUB_TOKEN` |
| `--json` | — | 否 | 输出原始 JSON |

## 提高 API 限额

不带 token 时，GitHub API 限制为 10 次/分钟；带 token 可提升到 30 次/分钟。

```bash
export GITHUB_TOKEN=your_personal_access_token
python3 scripts/github_trending.py --period weekly
```

## 实现说明

- **无任何 pip 依赖**，仅使用 Python 标准库
- 调用 `https://api.github.com/search/repositories` 真实 API
- 按 `pushed:>=DATE stars:>=10` 过滤 + `sort=stars` 排序
- 多语言补充策略：先全量抓取，再按主流语言补充，确保结果多样性

---

# 📋 完整工作流程

## Step 1: 数据抓取

使用脚本获取 GitHub Trending 项目：

```bash
cd d:/02-Projects/daily/github-trending
python3 scripts/github_trending.py --period daily --limit 20 --json
```

**备选方案**（如 API 限流）：
- 使用 `Browser Automation` skill 访问 https://github.com/trending
- 解析 HTML 提取项目信息

## Step 2: 重复检测

**读取最近 7 天的历史数据**：

读取 `d:/02-Projects/daily/github-trending/` 目录下最近 7 天的所有 `.md` 文件：
- 提取已展示过的项目路径（owner/repo 格式）
- 对比今日项目，跳过重复项目

**统计格式**：在报告开头注明：
> "今日 X 个项目，其中 Y 个为新发现，Z 个为重复项目已跳过"

## Step 3: GitHub API 补充信息

对每个项目通过 API 获取详细信息：
- 语言、Star 数、Fork 数
- 项目描述、主题标签
- 创建时间、最后更新时间

API 端点：`https://api.github.com/repos/{owner}/{repo}`

## Step 4: 生成报告

生成 Markdown 日报，保存到 `d:/02-Projects/daily/github-trending/YYYY-MM-DD-trending.md`

### 报告模板结构

```markdown
# GitHub Trending 日报

**今日 {{DATE}}** | 共 **{{TOTAL}}** 个项目，其中 **{{NEW}}** 个为新发现，**{{DUP}}** 个为重复项目已跳过

---

## 📊 热门项目总览

| 排名 | 项目 | 语言 | 总 Stars | 今日 Stars |
|:---:|------|------|----------:|----------:|
{{TABLE_ROWS}}

---

## 🔥 重点项目详解

{{PROJECT_CARDS}}

---

## 📈 语言分布

```
{{LANGUAGE_DISTRIBUTION}}
```

## 🎯 趋势洞察

{{TRENDS}}

---

*报告生成时间: {{TIMESTAMP}}*
```

### 项目卡片模板

```markdown
### {{RANK}}. {{OWNER}}/{{REPO}} ⭐ {{TODAY_STARS}} stars today
- **链接**: https://github.com/{{OWNER}}/{{REPO}}
- **语言**: {{LANGUAGE}}
- **Stars**: {{STARS}} | **Forks**: {{FORKS}}
- **描述**: {{DESCRIPTION}}
- **亮点**:
  - {{HIGHLIGHT_1}}
  - {{HIGHLIGHT_2}}
  - {{HIGHLIGHT_3}}
```

## Step 5: 经验提炼 & 记忆更新

### 5.1 每日日志更新
追加到 `d:/02-Projects/daily/.workbuddy/memory/YYYY-MM-DD.md`:
```markdown
## GitHub Trending 抓取

**获取项目数**: X 个
**新发现**: X 个
**重复跳过**: X 个

**Top 3 热门项目**:
1. [owner/repo] - [亮点]
```

### 5.2 MEMORY.md 更新（仅长期有效信息）

**技术栈观察**（如有新的热门语言/框架）:
```markdown
### 技术趋势
| 语言/框架 | 热度 | 备注 |
|-----------|------|------|
```

**项目模式**（如有新的项目类型）:
```markdown
### 项目类型分布
- [已有的模式]
```

**API 限流问题**:
```markdown
### GitHub 抓取注意
- API 限流处理经验：
```

### 5.3 经验规则更新
如果发现新的工作流程或教训，更新 MEMORY.md 的经验规则部分。

---

## 📁 输出规范

| 项目 | 规范 |
|------|------|
| 报告位置 | `d:/02-Projects/daily/github-trending/YYYY-MM-DD-trending.md` |
| 表格格式 | 简洁表格：排名、项目名、语言、总 Star、今日 Star |
| 详细介绍 | 每个项目的信息卡片（Star、Fork、标签、描述、亮点） |
| 报告开头 | 注明 "今日 X 个项目，其中 Y 个为新发现，Z 个为重复项目已跳过" |
| 语言分布 | 横向柱状图展示 |
| 趋势洞察 | 5-6 条关键趋势分析 |

---

## ⚠️ 注意事项

1. **API 限流**：不带 token 时注意限制请求频率
2. **重复检测**：必须读取历史文件避免重复展示
3. **报告完整性**：每个项目必须有链接、描述、亮点
4. **中文输出**：所有内容使用中文

## 常见问题

**Q: 提示 HTTP 403 / rate limit exceeded？**  
A: 设置 `GITHUB_TOKEN` 环境变量，或稍等片刻再试。

**Q: 结果和 github.com/trending 不完全一致？**  
A: GitHub 官方 Trending 页面使用内部算法，此脚本通过 Search API 按近期 stars 增量近似实现，结果高度吻合但不完全相同。

**Q: 支持哪些编程语言？**  
A: 所有 GitHub 支持的语言标识符，如 `python`、`javascript`、`typescript`、`go`、`rust`、`java`、`cpp`、`swift`、`kotlin` 等。
