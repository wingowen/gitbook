# 投研项目文档

> AI Scout 投研系统 - 基于 AI 的投资研究分析系统文档

---

## 📚 文档导航

### AI Scout 投研系统
基于 AI 的投资研究分析系统，专注于产业与企业的智能化评估。

- [项目概述](./ai_scout/PROJECT_OVERVIEW.md) - 系统整体介绍
- [系统模块](./ai_scout/modules/README.md) - 各功能模块详细文档

### AI Scout Crawler 爬虫服务
提供 RESTful API 接口管理各类数据爬取任务。

- [项目概述](./ai_scout_crawler/PROJECT_OVERVIEW.md) - 爬虫服务介绍
- [系统模块](./ai_scout_crawler/modules/README.md) - API 和任务管理文档

### 重构任务
项目重构相关的任务清单和进度跟踪。

- [任务列表](./refactor-todos/README.md) - 所有重构任务
- [验证报告](./refactor-todos/VALIDATION_REPORT.md) - 验证结果

### 分析文档
- [交互分析](./交互分析.md)
- [重构状态分析](./重构状态分析.md)

---

## 🏗️ 系统架构

```
┌─────────────────┐      HTTP       ┌─────────────────┐
│   ai_scout      │ ◄──────────────► │ ai_scout_crawler│
│  (Django:8700)  │                  │  (Flask:5000)   │
└────────┬────────┘                  └────────┬────────┘
         │                                    │
         ▼                                    ▼
┌─────────────────┐                  ┌─────────────────┐
│  MySQL (test_as)│                  │ MySQL (test_asc)│
│ Redis (:6379/1,2)│                 │ Redis (:6379/5,6)│
└─────────────────┘                  └─────────────────┘
```

---

## 📝 更新记录

| 日期 | 更新内容 |
|------|----------|
| 2026-03-14 | 初始文档创建 |

---

*本文档使用 Docsify 构建，部署于 Gitee Pages*
