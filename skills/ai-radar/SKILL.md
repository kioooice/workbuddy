---
name: ai-radar
description: This skill should be used when the user wants to collect Chinese AI industry intelligence, scan tech news sites, analyze user pain points, or generate AI radar reports. Triggers include: "AI情报收集", "AI雷达", "抓取AI工具", "扫描国内AI动态", "生成AI日报", "挖掘AI痛点".
---

# AI Radar - 国内AI情报收集系统

## Overview

国内AI情报深度抓取与报告生成系统。自动扫描机器之心、开源中国、B站等数据源，提取热门工具/框架、分析用户痛点、提炼创业机会。

## 工作流程

### Step 1: 数据源扫描

使用 `Browser Automation` skill 依次抓取以下数据源：

| 数据源 | URL | 操作 | 内容 |
|--------|-----|------|------|
| 机器之心 | https://www.jiqizhixin.com | 首页滚动3次 | 最新AI资讯 |
| 开源中国-资讯 | https://www.oschina.net/news | 滚动3次 | 技术新闻/工具发布 |
| 开源中国-项目 | https://www.oschina.net/project | 滚动2次 | 开源项目列表 |
| B站-AI工具 | https://search.bilibili.com?keyword=AI工具 | 滚动3次 | 视频列表 |
| B站-LangChain | https://search.bilibili.com?keyword=LangChain教程 | 滚动3次 | 教程视频 |
| B站-深度评论 | 选3个热门AI视频 | 逐个抓取 | 用户评论/槽点 |

**滚动技巧**:
- 每次滚动后等待 2-3 秒，触发懒加载
- B站视频评论需滚动到底部
- 记录每个数据源的抓取状态和失败原因

### Step 2: 重复检测

读取 `china-ai-radar/` 目录下最近7天的所有文件:
```
d:/02-Projects/daily/china-ai-radar/*.txt
```

提取已记录的工具名、槽点主题，与今日内容对比，跳过重复项目。

统计格式: **"今日 X 条，其中 Y 条为新发现，Z 条为重复已跳过"**

### Step 3: 数据提取

从抓取内容中提炼:

**新工具/框架** (至少10个):
- 名称、来源、技术栈
- GitHub链接或项目地址
- 热度评分 (⭐)
- 简要说明

**用户痛点/槽点** (至少10条):
- 痛点分类: 访问限制、使用门槛、学习曲线、工具选择、开发复杂度等
- 原文摘录 (引用用户真实评论)
- 分析说明

**创业机会** (3-6个):
每个机会包含:
- 项目名称 + MVP形态
- 核心功能 (保留什么)
- 差异化定位 (砍掉什么)
- 技术栈建议

### Step 4: 报告生成

生成 Markdown 日报，结构如下:

```markdown
# 国内AI情报日报
日期: YYYY-MM-DD
抓取状态: 今日 X 条，其中 Y 条新发现，Z 条跳过

## 热门工具 TOP 15
[表格: 排名/名称/来源/技术栈/GitHub/热度/备注]

## 用户痛点分析
[分类整理的痛点 + 原文引用]

## 创业机会
[每个机会的详细分析]

## 数据洞察
[热度趋势/技术栈分布/开源vs闭源]
```

### Step 5: 经验提炼 & 记忆更新

将本次抓取的重要发现写入长期记忆：

#### 5.1 每日日志更新
追加到 `d:/02-Projects/daily/.workbuddy/memory/YYYY-MM-DD.md`:
```markdown
## AI情报收集

**数据源状态**:
- 机器之心: 成功/失败
- 开源中国: 成功/失败
- B站: 成功/失败

**发现**:
- 新工具: X 个
- 痛点: X 条
- 创业机会: X 个

**Top 3 值得关注的工具**:
1. [名称] - [亮点]
```

#### 5.2 MEMORY.md 更新（仅长期有效信息）

检查以下内容是否需要更新：

**工具列表**（如有新热门工具）:
```markdown
## 🛠 技术栈 & 工具

### 热门AI工具
| 工具 | 来源 | 特点 |
|------|------|------|
```

**痛点分类**（如有新痛点类型）:
```markdown
### 用户痛点分类
- [已有的分类]
- [新增分类]
```

**数据源**（如有新来源）:
```markdown
### 数据源配置
- [已有的数据源]
```

#### 5.3 经验规则更新
如果发现新的工作流程或教训，更新 MEMORY.md 的经验规则部分。

## 噪音过滤规则

**忽略**:
- 裁员新闻
- 融资公告
- 财报发布
- 明显的广告推广

**保留**:
- 技术讨论
- 用户吐槽
- 工具推荐
- 教程分享

## 输出要求

- 报告最少 5000 字符
- 至少 10 个工具
- 至少 10 条痛点
- 中文输出，语气接地气
