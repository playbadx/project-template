# 任务格式

活动任务存放于 tasks.json 的 tasks 数组。每项包括：

- id：唯一任务编号。
- title：任务标题。
- status：todo、doing、blocked、pending-confirmation。
- owner：执行负责人。
- requirement_id：原始需求编号。
- related_files：项目相对路径数组。
- acceptance：验收条件数组。
- validation：执行方法、实际结果、证据引用与限制。
- created_at、updated_at：含时区的时间。
- next_action：下一步；阻塞时说明原因及恢复条件。

完成后从活动数组移除，在 completed 中保存同编号的 JSON 或 Markdown 记录，状态记为 completed，包含完成时间与验证结果。台账应采用原子更新或受控合并。

## 摘要同步

每次任务变更后重新生成 tasks-summary.md；它只从 tasks.json 派生，不作为第二份任务事实。Skill 脚本的 summary 命令支持预览和 --apply；无脚本能力时按台账逐项生成并核对编号、标题、状态、负责人。
