# 记忆分层

本文件是记忆分类的唯一正文。各目录的定位见 [storage-rules.md](storage-rules.md)，本文件不重复。

规则放 `docs/rules/`，产品需求放 `PRD.md` 及 `docs/02-prd/`，技术契约放 `SPEC.md` 及 `docs/04-spec/`，活动任务放 `tasks/tasks.json`。稳定背景和可复用经验放 `memory/project-memory.md`，恢复步骤放 `memory/handoff.md`。

## 文件边界

- `memory/handoff.md`：**当前有效**的恢复信息，随进度更新并取代旧内容。
- `memory/project-memory.md`：**长期有效**的稳定结论，只增补，不写易变状态。
- `memory/next-session/`：补充恢复材料，仅在 handoff 不足以说明时使用，不是第二份 handoff。

## 外部记忆系统

项目可自行接入外部记忆服务，这是**可选能力**，模板不要求、也不依赖。接入后须明确哪一方是记忆权威来源，避免本地 Markdown 与外部系统重复维护。正式项目记忆与日常助手记忆相互独立。

## 要求

记忆标注来源、日期和适用范围；易变化信息使用前复核。冲突时按用户明确要求和当前权威文档处理，记录冲突，不以旧记忆覆盖事实。