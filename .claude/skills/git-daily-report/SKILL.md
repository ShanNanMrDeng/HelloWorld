---
name: git-daily-report
description: 基于 IDEA 集成的 Git，自动读取今日代码提交记录，AI 分析提交内容生成详细、生动的工程师工作日报，包含完成任务、代码量、修复bug、问题总结、明日计划。
license: MIT
metadata:
   author: dev-user
   version: "2.0.0"
   category: development
   tool: IDEA + Git
---

# Git 智能工作日报生成 Skill

## 核心能力
自动读取 IDEA 中今日 Git 提交记录，自动提取完成功能、代码修改、bug 修复，自动统计新增/删除/总行数，自动生成标准化研发日报。

## 触发方式
- 生成今日Git工作日报
- 根据Git提交写日报
- IDEA Git 日志生成日报
- 帮我整理今天的代码提交
- 生成详细日报
- 分析今日提交写日报

## 执行方式
1. 打开 IDEA 底部 Terminal
2. 运行命令：chmod +x scripts/git-report.sh && ./scripts/git-report.sh
3. 等待 1 秒自动生成完整日报

## 详细日报生成（AI 增强）

当用户说「生成详细日报」「分析今日提交写日报」时，执行以下流程：

1. 读取今日所有 commit：`git log --since=00:00 --pretty=format:"%h %s"`
2. 读取每个提交的文件改动：`git show --stat <hash>`
3. 结合上下文（当前项目结构、已打开的文件）用 AI 分析
4. 生成详细、生动的日报

### 详细日报模板
```markdown
## 一、今日完成工作
1. **功能名称** - 具体做了什么，实现方式，使用的技术栈

## 二、代码统计
- 提交次数：X 次
- 新增代码：X 行
- 删除代码：X 行
- 总修改：X 个文件

## 三、Bug 修复 & 优化
- 无 / 具体描述

## 四、遇到问题 & 解决方案
- 问题：xxx
  解决：xxx

## 五、明日计划
- 具体任务

## 六、需协助事项
- 无 / 具体描述
```

## 输出模板（快速统计版）
---
# 工作日报
日期：{{date}}
姓名：{{name}}
项目：{{project}}

## 一、今日完成工作
{{git_tasks}}

## 二、代码统计
- 提交次数：{{commit_count}}
- 新增代码：{{insertions}}
- 删除代码：{{deletions}}
- 总修改：{{files}} 个文件

## 三、Bug 修复 & 优化
{{bug_fixes}}

## 四、遇到问题 & 解决方案
{{problems}}

## 五、明日计划
{{plan}}

## 六、需协助事项
{{help}}
---