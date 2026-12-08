# 文档目录

用途：项目正式文档与权威知识——按生命周期编号组织的需求、设计、规格、计划、验证与运营记录。

**本目录属于标准项目结构，内容为空不代表无用，请勿删除。**目录定位与存放边界以 [storage-rules.md](rules/storage-rules.md) 为准。

## 分类体系（按需采用）

以下 13 个目录是**可按项目需求采用的文档分类体系**，不是每个任务必须完整走完的十个阶段。不适用的目录留空即可，说明理由，不编造内容。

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
| [reports/](reports/) | 独立审计、迁移、验证和专项评估报告 |
| [rules/](rules/) | 项目专属执行与管理规则 |

## 重叠边界（易放错处）

| 易混对 | 区分标准 |
|---|---|
| `03-design` 与 `04-spec` | design 定义**方案结构**（怎么做、分几块）；spec 定义**具体行为与执行契约**（输入输出、参数、边界条件） |
| `06-testing` 与 `08-acceptance` | testing 验证**实现是否正确**（功能是否符合规格）；acceptance 验证**交付是否满足需求**（用户是否认可） |
| `07-deployment` 与 `09-operations` | deployment 管理**发布与上线**（一次性动作）；operations 管理**上线后的持续运行**（长期状态） |
| `adr` 与 `memory` | adr 保存**重大决策的权威记录**（当时选了什么、为什么）；memory 保存**必要的决策背景及引用**，不复制决策正文 |
| 生命周期内报告 与 `reports/` | 测试、评审报告优先归入**对应生命周期目录**（如 `06-testing/reports/`）；`reports/` 主要保存**独立专项报告及跨模块报告** |
| `10-iterations` 与 `tasks/completed/` | iterations 保存**重要已实施变更**（对项目产生持久影响的）；completed 保存**任务完成记录**（谁在何时做完了什么） |

## 其他说明

生命周期目录保存模块事实；专业子目录保存对应细分材料。规则、报告和决策各有唯一归属。

内容生产、设计类项目可按需建立正式交付物目录（如 `outputs/`），但不强制加入所有项目的默认结构。**不得把正式交付物长期留在 `run/`。**

## 当前内容索引

- [01-requirements/](01-requirements/)
- [02-prd/](02-prd/)
- [03-design/](03-design/)
- [04-spec/](04-spec/)
- [05-plans/](05-plans/)
- [06-testing/](06-testing/)
- [07-deployment/](07-deployment/)
- [08-acceptance/](08-acceptance/)
- [09-operations/](09-operations/)
- [10-iterations/](10-iterations/)
- [adr/](adr/)
- [reports/](reports/)
- [rules/](rules/)