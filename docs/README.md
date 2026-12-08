# 文档目录

用途：项目正式文档与权威知识——需求、设计、规格、计划、验证证据、运营规范，以及正式的研究分析、业务知识与报告。

**本目录属于标准项目结构，内容为空不代表无用，请勿删除。**目录定位与存放边界以 [storage-rules.md](rules/storage-rules.md) 为准。

## 分类体系（按需采用）

以下 13 个目录是**可按项目需求采用的文档分类体系**，不是每个任务必须完整走完的十个阶段。不适用的目录留空即可，不编造内容。每个目录内都有 `README.md`；十个编号的生命周期目录另有 `TEMPLATE.md`，`adr/`、`reports/`、`rules/` 没有。

| 目录 | 职责 |
|---|---|
| [01-requirements/](01-requirements/) | 原始需求、访谈、需求分析 |
| [02-prd/](02-prd/) | 正式业务需求与产品需求 |
| [03-design/](03-design/) | 业务设计、系统架构、UI、UX |
| [04-spec/](04-spec/) | 详细执行规格、技术行为及接口契约 |
| [05-plans/](05-plans/) | 正式实施计划及方案评审 |
| [06-testing/](06-testing/) | 测试、验证用例及执行结果 |
| [07-deployment/](07-deployment/) | 发布、部署、配置及回滚方案 |
| [08-acceptance/](08-acceptance/) | 最终交付验收与确认 |
| [09-operations/](09-operations/) | 持续运营、维护、监控与异常处理 |
| [10-iterations/](10-iterations/) | 已实施的迭代及重大变更记录 |
| [adr/](adr/) | 重大架构及技术决策记录 |
| [reports/](reports/) | 独立审计、迁移、验证和专项评估报告；正式研究报告与业务知识分析 |
| [rules/](rules/) | 项目专属执行与管理规则 |

非软件类项目（内容生产、设计、研究）同样适用：需求写要做什么，PRD 写交付标准，design 写创作方案，testing 写质量检查，acceptance 写交付确认。

## 重叠边界（易放错处）

| 易混对 | 区分标准 |
|---|---|
| `03-design` 与 `04-spec` | design 定义**方案结构**（怎么做、分几块）；spec 定义**具体行为与执行契约**（输入输出、参数、边界条件） |
| `06-testing` 与 `08-acceptance` | testing 验证**实现是否正确**；acceptance 验证**交付是否满足需求** |
| `07-deployment` 与 `09-operations` | deployment 管理**发布与上线**（一次性）；operations 管理**上线后的持续运行**（长期） |
| `adr` 与 `memory` | adr 保存**重大决策的权威记录**；memory 保存**必要的决策背景及引用**，不复制正文 |
| 生命周期内报告 与 `reports/` | 测试、评审报告归**对应生命周期目录**；`reports/` 只放**独立专项及跨模块报告** |
| `10-iterations` 与 `tasks/completed/` | iterations 保存**重要已实施变更**；completed 保存**任务完成记录** |
| `docs/` 与 `archive/` | **历史文档不因「不再用于当前执行」就移出 `docs/`**；只有已整体退出活跃管理、但仍有保留价值的退役材料才进 `archive/` |

## 其他说明

内容生产、设计类项目可按需建立正式交付物目录（如 `outputs/`），但不强制加入所有项目的默认结构。**不得把正式交付物长期留在 `run/`。**