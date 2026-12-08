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
| `requirement_id` | 重大任务必填 | 需求来源编号，见下方「需求来源」 |
| `depends_on` | 否 | 依赖的任务编号数组；被依赖任务未完成时本任务不应开始 |
| `related_files` | 否 | 项目相对路径数组。表示与任务**相关**的文件，**不代表独占修改权**——多个任务可以同时关联同一份文件 |
| `claimed_files` | 否 | 项目相对路径数组。任务**独占修改**的文件，仅用于未使用 Git 时的并行协调：同一文件同一时间只能被一个任务声明。任务结束或取消后释放。占用规则见 [collaboration-policy.md](../docs/rules/collaboration-policy.md) |
| `acceptance` | 是 | 验收条件数组，须可观察、可验证 |
| `result_refs` | `completed` 时必填 | 结果索引：指向正式成果与验证证据的位置，不复制内容 |
| `validation` | `completed` 时必填 | 实际执行的验证方法与结果（PASS / FAIL / N/A / 未验证），见 [validation-rules.md](../docs/rules/validation-rules.md) |
| `created_at` / `updated_at` | 是 | 含时区的 ISO 8601 时间 |
| `next_action` | 否 | 下一步；阻塞时说明原因及恢复条件。**任务中断后需要恢复时，本字段同时写恢复信息：接着读什么、从哪一步继续**——接手 Agent 无 handoff 时靠它恢复 |

## 需求来源

`requirement_id` 指向任务所依据的变更来源，**不要求每次都是新建的需求文档**：

- 新需求：指向 `docs/01-requirements/` 中留存的原始需求。
- 对已有需求的修复、维护、迁移：引用既有需求编号，或记录获授权的变更来源（如某次评审结论、故障单、用户当次指令的摘要）。
- 不为满足字段要求而制造没有人提出过的「需求」。

## 状态

| 状态 | 含义 |
|---|---|
| `todo` | 未开始 |
| `doing` | 进行中 |
| `blocked` | 被阻塞，`next_action` 须写明原因与恢复条件 |
| `pending-confirmation` | 已完成待确认 |

### 终态（不再执行的任务）

| 终态 | 适用场景 | 记录要求 |
|---|---|---|
| `completed` | 验收条件满足；或验收条件未全部满足但残余风险已由用户明确接受 | 记录完成时间、验证结果；风险被接受时写明接受人与范围 |
| `cancelled` | 需求取消或决定不做 | 记录取消原因、决定人与日期 |
| `superseded` | 被另一任务取代 | `next_action` 写明取代者编号 |

三种终态**都移入 `completed/` 并保留记录**，不直接删除——避免后来者重复提出已被否决的工作。

### 取消任务的验证字段

取消或被取代的任务**不虚构验证结果**：

- `validation` 填 `N/A`，理由写「任务未执行」或「已由 X 取代」。
- 已部分执行并产生可复用结论的，如实记录已做的验证，未做的标 `未验证`。
- `result_refs` 指向已产生的中间成果；没有成果时留空。

### 被依赖的任务取消后

某任务进入 `cancelled` 或 `superseded` 后，所有 `depends_on` 指向它的任务须**重新评估依赖**，不自动开始：

- 有取代者：把 `depends_on` 改为指向取代者。
- 无取代者：判断该依赖是否仍然成立。不再需要的从数组移除；仍然需要但短期内无人承接的，将本任务置为 `blocked`，在 `next_action` 写明原因。
- 评估结论记入被影响任务的 `next_action`，让后来者知道依赖变过。

## 生命周期

进入终态后从活动数组移除，在 `completed/` 中保存同编号的 JSON 或 Markdown 记录，包含终态、时间、验证结果与证据引用。台账应采用原子更新或受控合并。

## 登记门槛

不是所有工作都要建任务条目，按 [project-flow-policy.md](../docs/rules/project-flow-policy.md) 的三类分档：

- **轻量任务**：不建条目。
- **常规任务**：按需建条目，`requirement_id` 可空。
- **重大任务**：必须建条目，且须有对应需求来源。

## 摘要同步

`tasks-summary.md` 只从 `tasks.json` 派生，须与台账保持一致，不作为第二份任务事实。模板不提供摘要生成工具，按台账逐项整理即可。
