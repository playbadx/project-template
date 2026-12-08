# 任务格式

活动任务存放于 `tasks.json` 的 `tasks` 数组。每项包括：

- `id`：唯一任务编号。
- `title`：任务标题。
- `status`：`todo`、`doing`、`blocked`、`pending-confirmation`。
- `owner`：执行负责人。
- `requirement_id`：原始需求编号。**常规任务可留空**（`null` 或省略）；仅当任务源自正式需求文档时填写。
- `related_files`：项目相对路径数组。
- `acceptance`：验收条件数组。
- `validation`：执行方法、实际结果、证据引用与限制。未执行的项须明确标注，不得写为通过。
- `created_at`、`updated_at`：含时区的时间。
- `next_action`：下一步；阻塞时说明原因及恢复条件。

完成后从活动数组移除，在 `completed` 中保存同编号的 JSON 或 Markdown 记录，状态记为 `completed`，包含完成时间与验证结果。台账应采用原子更新或受控合并。

## 登记门槛

不是所有工作都要建任务条目，按 [project-flow-policy.md](../docs/rules/project-flow-policy.md) 的三类分档：

- **轻量任务**（咨询、只读查询、简单解释、单文件小改）：不建条目。
- **常规任务**：按需建条目，`requirement_id` 可空。
- **重大任务**：必须建条目，且须有对应需求来源。

## 摘要同步

每次任务变更后重新生成 `tasks-summary.md`；它只从 `tasks.json` 派生，不作为第二份任务事实。

模板**不提供**摘要生成脚本。摘要需按台账逐项整理，核对编号、标题、状态与负责人。若项目自行引入生成脚本，须保证重复执行安全且结果与台账一致。