# rules

用途：项目专属执行、存放与验证规则。

**本目录属于标准项目结构，内容为空不代表无用，请勿删除。**目录定位与存放边界以 [storage-rules.md](storage-rules.md) 为准。

本 README 只作索引与加载导航，不承载规则正文。模块专用规则可置 `docs/rules/NN-module-slug/`，由同名索引引用。

## 按场景加载（常用）

| 要做的事 | 规则 |
|---|---|
| 判断文件放哪个目录 | [storage-rules.md](storage-rules.md)（目录定位唯一权威正文） |
| 判断任务要不要登记台账 | [project-flow-policy.md](project-flow-policy.md)（三类工作分档） |
| 留存用户原始需求 | [original-requirements-truth-policy.md](original-requirements-truth-policy.md) |
| 命名文件、模块、ADR | [naming-policy.md](naming-policy.md) |
| 验证做到什么程度 | [validation-rules.md](validation-rules.md)、[validation-matrices.md](validation-matrices.md) |
| 收口前自检 | [completion-checklist.md](completion-checklist.md) |
| 多个 Agent 同时改同一处 | [collaboration-policy.md](collaboration-policy.md) |
| 跨项目边界操作 | [project-boundary-policy.md](project-boundary-policy.md) |

## 按主题分类

**流程与需求**
- [project-rules.md](project-rules.md) —— 规则总入口与加载导航
- [project-flow-policy.md](project-flow-policy.md) —— 三类工作分档与流转顺序
- [original-requirements-truth-policy.md](original-requirements-truth-policy.md) —— 原始需求唯一来源与追加规则

**目录与命名**
- [storage-rules.md](storage-rules.md) —— 一级目录定位、内容归属、路径与环境适配
- [naming-policy.md](naming-policy.md) —— 文件、模块、ADR 命名

**验证与交付**
- [validation-rules.md](validation-rules.md) —— 验证原则与证据要求
- [validation-matrices.md](validation-matrices.md) —— 各类变更的验证矩阵
- [bugfix-validation-policy.md](bugfix-validation-policy.md) —— 缺陷修复的验证要求
- [acceptance-policy.md](acceptance-policy.md) —— 验收判定标准
- [completion-checklist.md](completion-checklist.md) —— 完成前的自检清单

**协作与边界**
- [collaboration-policy.md](collaboration-policy.md) —— 多执行者协作与冲突处理
- [project-boundary-policy.md](project-boundary-policy.md) —— 项目边界与授权范围
- [agent-compatibility-policy.md](agent-compatibility-policy.md) —— 不同 Agent 的能力差异与降级
- [doc-sync-policy.md](doc-sync-policy.md) —— 文档与实现的同步时机

**记忆与记录**
- [memory-classification-policy.md](memory-classification-policy.md) —— 什么进 memory、什么不进
- [conversation-history-policy.md](conversation-history-policy.md) —— 对话归档的留存边界
- [iteration-policy.md](iteration-policy.md) —— 迭代记录的写入时机与粒度

**运维与清理**
- [deployment-policy.md](deployment-policy.md) —— 部署与发布的约束
- [external-integrations-policy.md](external-integrations-policy.md) —— 外部集成与第三方依赖
- [cleanup-policy.md](cleanup-policy.md) —— 临时产物与测试残留的清理