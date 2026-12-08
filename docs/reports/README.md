# reports

用途：独立专项与跨模块报告——验证、审计、迁移、评审证据，以及正式的研究报告与业务知识分析。生命周期内产生的测试、评审报告归对应生命周期目录，本目录放不属于单一生命周期阶段的报告。

**本目录属于标准项目结构，内容为空不代表无用，请勿删除。**目录定位与存放边界以 [storage-rules.md](../rules/storage-rules.md) 为准。

本 README 只作索引和存放说明，不承载具体模块事实。文件命名见 [naming-policy.md](../rules/naming-policy.md)；专业子目录按内容使用，不复制维护同一事实。

## 分类

研究报告、业务知识分析等**普通报告直接放在本目录**，文件名用 `<主题>.md`。数量较多时按需建立专题子目录，不预建分类目录。

以下是预置的专业子目录：

- [validations/](validations/)：证明结论成立的实测数据与复现步骤。
- [audits/](audits/)：合规或安全审计的过程、发现与结论。
- [migrations/](migrations/)：数据或系统迁移的方案、执行记录与结果核对。
- [reviews/](reviews/)：对方案或计划的评审意见、结论与采纳情况。
- [pending-cleanup/](pending-cleanup/)：已识别但尚未处理的遗留问题，记录原因与计划处理时间。`pending-cleanup/` 中的条目只是待确认的清理候选，**不构成删除授权**，须用户当次明确授权后才处理。

## 当前内容索引

- [audits/](audits/)
- [migrations/](migrations/)
- [pending-cleanup/](pending-cleanup/)
- [reviews/](reviews/)
- [validations/](validations/)
