# Agent 协作入口

本文件是**轻量入口**，只放启动必须知道的内容与规则导航，不重复详细规则正文。按需加载，不要求每次对话读取全部 `docs/rules/`。

## 启动加载（最小集）

开始工作前读取：

1. [`README.md`](README.md) —— 项目导航与完整目录结构
2. [`PROJECT_MASTER.md`](PROJECT_MASTER.md) —— 项目身份、目标、范围
3. [`STATUS.md`](STATUS.md) —— 当前状态、风险与恢复入口
4. [`docs/rules/project-rules.md`](docs/rules/project-rules.md) —— 规则总入口（内部再按操作导航）
5. [`tasks/tasks.json`](tasks/tasks.json) —— 活动任务台账

已启用 Git 时检查 Git 状态。其余规则按当前操作按需读取，见下方「规则导航」。

## 规则层级

冲突时按此优先级，从高到低：

1. **用户当前明确授权与要求** —— 最高
2. **已生效的通用 Agent 行为规范**（如 GitHub 上的通用规范）
3. **正式项目专属规则与权威业务文档**（本仓库 `docs/rules/` 与 `docs/` 各生命周期目录）
4. **工具专属适配规则**（如 `CLAUDE.md`）

外部规则更新**不能未经核验直接覆盖项目业务规则**。通用 Agent 行为优先引用权威规范，项目专属规则由项目自身维护。

## 规则导航（按操作加载）

| 当前要做的事 | 读哪个 |
|---|---|
| 判断该把文件放哪 | [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md)（目录定位唯一权威正文） |
| 判断任务要不要登记 | [`docs/rules/project-flow-policy.md`](docs/rules/project-flow-policy.md)（三类工作分档） |
| 留存用户原始需求 | [`docs/rules/original-requirements-truth-policy.md`](docs/rules/original-requirements-truth-policy.md) |
| 命名文件与模块 | [`docs/rules/naming-policy.md`](docs/rules/naming-policy.md) |
| 验证与收口 | [`docs/rules/validation-rules.md`](docs/rules/validation-rules.md)、[`completion-checklist.md`](docs/rules/completion-checklist.md) |
| 多 Agent 同时改同一处 | [`docs/rules/collaboration-policy.md`](docs/rules/collaboration-policy.md) |
| 跨项目边界操作 | [`docs/rules/project-boundary-policy.md`](docs/rules/project-boundary-policy.md) |
| 工具能力与限制 | [`docs/rules/agent-compatibility-policy.md`](docs/rules/agent-compatibility-policy.md) |

其他专门规则见 [`docs/rules/README.md`](docs/rules/README.md) 索引。

## 入口约束：任务分档

按 [`docs/rules/project-flow-policy.md`](docs/rules/project-flow-policy.md) 执行，摘要：

- **轻量任务**（咨询、只读查询、简单解释、单文件小改）：不登记台账、不追需求。
- **常规任务**（有明确目标与实际变更）：按需登记，更新受影响文档。
- **重大任务**（新需求、架构调整、重要部署、数据迁移）：必须登记台账、追加原始需求、制定方案并验证。

判断依据是是否改变项目的持久契约或产生可复用成果，不是任务耗时。

## 入口约束：路径与环境适配

完整规则见 [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md) 的「路径与环境适配」节。

- 通用模板与通用规范**不硬编码**真实设备地址、用户目录、机器专属路径；项目内部引用一律相对项目根目录。
- 项目业务与部署配置**允许**按实际环境维护必要真实路径，但须与通用规范分离，敏感信息不得公开。
- 历史记录与原始资料**允许**保留真实来源信息，不因路径检查破坏原件。
- 项目根目录以用户指定的项目目录与项目身份文件为准，**不假定当前工作目录就是项目根目录**。
- 执行文件操作时动态解析实际路径，验证操作范围未超出项目边界。

## 入口约束：目录与防误删

每个 1-3 级目录都有 `README.md` 说明自身职责。**目录为空不代表无用**，`src/`、`data/`、`run/`、`archive/`、`ref/` 等在项目初期为空属正常，不要据此判断目录多余或删除。详见 [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md) 的「目录自述与防误删」节。

## 工作区约定

- 正式项目唯一根目录为本文件所在目录。所有 Agent 轮流共享该目录，**不创建按 Agent 命名的项目副本，也不按 Agent 建立独立事实源**。
- 运行态根目录为项目根目录下的 `run/`。任务路径为 `run/<agent>/<task-id>/`；简单任务不强制创建空的运行目录。
- 运行区名称由使用者按自身实际使用的 Agent 确定，本模板不预置具体名称、不限数量；约定与边界见 [`run/README.md`](run/README.md)。
- 任务需要临时落盘时，将缓存、日志、下载暂存、中间产物显式指向自己的任务目录；不得假设工具会自动采用它。
- `run/` 只存临时执行态，不存正式项目内容副本。它不提供权限隔离，也不替代 Git worktree。
- 持久运行服务的日志、数据库和恢复状态按实际部署架构管理，不一律放入 Agent 临时运行区。
- 正式源代码和文档在项目根目录维护。已启用 Git 时，并行修改代码使用 Git worktree；轮流工作先检查未提交改动和交接状态。

## 交付

- 不覆盖其他 Agent 未提交的改动。每项任务限定责任文件；归属不明时先交接确认。
- 完成时说明变更文件、验证证据、未完成项和运行产物位置。最终成果经检查后才从运行区整理到正式目录。
- 只清理自己的运行目录，确认无待交接材料后再清理；不清理其他 Agent 的运行区。
- 未执行的验证必须明确写「未验证」或「未覆盖」，不得把推测写成已验证事实。