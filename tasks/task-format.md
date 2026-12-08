# 任务格式

活动任务存放于 `tasks.json` 的 `tasks` 数组。本文件是任务字段的唯一定义。

## 字段

| 字段 | 必填 | 说明 |
|---|---|---|
| `id` | 是 | 唯一任务编号 |
| `title` | 是 | 任务标题 |
| `status` | 是 | 见下方「状态」 |
| `owner` | 是 | 执行负责人 |
| `priority` | 否 | 优先级，分级在 `PROJECT_MASTER.md` 说明；未分级时省略 |
| `type` | 是 | `routine`（常规）或 `major`（重大），对应 [project-flow-policy.md](../docs/rules/project-flow-policy.md) 的分档；轻量任务不建条目 |
| `requirement_id` | 重大任务必填 | 原始需求编号。常规任务可留空 |
| `depends_on` | 否 | 依赖的任务编号数组；被依赖任务未完成时本任务不应开始 |
| `related_files` | 否 | 项目相对路径数组 |
| `acceptance` | 是 | 验收条件数组，须可观察、可验证 |
| `result_refs` | 完成时必填 | 结果索引：指向正式成果与验证证据的位置，不复制内容 |
| `validation` | 完成时必填 | 实际执行的验证方法与结果（PASS / FAIL / N/A / 未验证），见 [validation-rules.md](../docs/rules/validation-rules.md) |
| `created_at` / `updated_at` | 是 | 含时区的 ISO 8601 时间 |
| `next_action` | 否 | 下一步；阻塞时说明原因及恢复条件 |

## 状态

| 状态 | 含义 |
|---|---|
| `todo` | 未开始 |
| `doing` | 进行中 |
| `blocked` | 被阻塞，`next_action` 须写明原因与恢复条件 |
| `pending-confirmation` | 已完成待确认 |

### 不再执行的任务

| 终态 | 适用场景 | 记录要求 |
|---|---|---|
| `completed` | 已完成并通过验证 | 记录完成时间与验证结果 |
| `cancelled` | 需求取消或决定不做 | 记录取消原因、决定人与日期 |
| `superseded` | 被另一任务取代 | `next_action` 写明取代者编号 |

取消、终止与被取代的任务**同样移入 `completed/` 并保留记录**，不直接删除——避免后来者重复提出已被否决的工作。

## 生命周期

完成后从活动数组移除，在 `completed/` 中保存同编号的 JSON 或 Markdown 记录，包含终态、时间与验证结果。台账应采用原子更新或受控合并。

## 登记门槛

不是所有工作都要建任务条目，按 [project-flow-policy.md](../docs/rules/project-flow-policy.md) 的三类分档：

- **轻量任务**：不建条目。
- **常规任务**：按需建条目，`requirement_id` 可空。
- **重大任务**：必须建条目，且须有对应需求来源。

## 摘要同步

`tasks-summary.md` 只从 `tasks.json` 派生，须与台账保持一致，不作为第二份任务事实。模板不提供摘要生成工具，按台账逐项整理即可。