# Agent 协作入口

开始工作前阅读 `README.md`、`PROJECT_MASTER.md`、`STATUS.md`、`docs/rules/project-rules.md`、`docs/rules/storage-rules.md`、`docs/rules/collaboration-policy.md`，并检查 `tasks/tasks.json`；已启用 Git 时检查 Git 状态。

## 入口约束：路径与环境适配

本节只作入口约束，完整规则见 [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md) 的「路径与环境适配」节，不在此重复维护正文。

- 不硬编码任何设备、操作系统、用户目录或外部服务的绝对文件路径；项目内部引用一律使用相对于项目根目录的路径。
- 项目根目录以用户指定的项目目录与项目身份文件为准，**不得假定当前工作目录就是项目根目录**。
- 执行文件操作时动态解析实际路径，并验证操作范围未超出项目边界。
- 外部资源与设备专属路径由使用者按其实际环境配置，不写入通用模板。
- 迁移、更换设备或更换 Agent 时，通用规则与内部路径引用不需要修改。

## 入口约束：目录与防误删

每个 1-3 级目录都有 `README.md` 说明自身职责。**目录为空不代表无用**，`src/`、`data/`、`run/`、`archive/`、`ref/` 等在项目初期为空属正常，不要据此判断目录多余或删除。判断依据是该 README 是否声明职责，详见 [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md) 的「目录自述与防误删」节。

## 工作区约定

- 正式项目唯一根目录为本文件所在目录。所有 Agent 轮流共享该目录，不创建按 Agent 命名的项目副本。
- 运行态根目录为项目根目录下的 `run/`。任务路径为 `run/<agent>/<task-id>/`。
- 运行区名称由使用者按自身实际使用的 Agent 确定，本模板不预置具体名称、不限数量；约定与边界见 [`run/README.md`](run/README.md)。
- 任务开始时创建自己的任务目录，并将缓存、日志、下载暂存、中间产物、临时数据库和运行状态显式指向该目录；不得假设工具会自动采用它。
- `run/` 只存临时运行态，不存正式项目内容副本。它不提供权限隔离，也不替代 Git worktree。
- 正式源代码和文档在项目根目录维护。已启用 Git 时，并行修改代码使用 Git worktree；轮流工作先检查未提交改动和交接状态。未启用 Git 时先建立适合当前项目的协作与恢复机制。

## 任务和交付

- 修改前阅读当前任务台账；重大任务先登记，再追加原始需求到 `docs/01-requirements/intake/00-user-original-requirements.md`。
- 不覆盖其他 Agent 未提交的改动。每项任务限定责任文件；归属不明时先交接确认。
- 完成时说明变更文件、验证证据、未完成项和运行产物位置。最终成果经检查后才从运行区整理到正式项目目录。
- 只清理自己的运行目录，确认无待交接材料后再清理；不清理其他 Agent 的运行区。
