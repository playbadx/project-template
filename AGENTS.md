# Agent 协作入口

本文件是**轻量入口**，只放启动必须知道的内容与规则导航。详细规则在 `docs/rules/` 按需读取，不要求每次对话全部加载。

## 启动

1. 以用户指定的项目目录为准，不假定当前工作目录就是项目根目录。
2. 读取 [`README.md`](README.md)、[`PROJECT_MASTER.md`](PROJECT_MASTER.md)、[`STATUS.md`](STATUS.md)，了解项目身份、目录结构与当前状态。**标准路径的默认位置如下；`PROJECT_MASTER.md`「目录采用情况」里登记了其他位置的，以登记的为准**，不因默认位置不存在就另建一套。
3. 检查 [`tasks/tasks.json`](tasks/tasks.json) 的活动任务；已启用 Git 时检查版本状态。
4. **接管已有项目或恢复未完成任务时**，按 `STATUS.md` 的恢复入口读取 [`memory/handoff.md`](memory/handoff.md)；需要决策背景时查 [`memory/project-memory.md`](memory/project-memory.md)。
   **全新项目的判据**：`STATUS.md` 顶部状态仍为「未启动」，且 `tasks/tasks.json` 的 `tasks` 数组为空。两个条件同时满足才视为全新项目，跳过本步。顶部状态由**首次执行项目任务**的会话改为实际阶段（实例化与只读查看不算启动）；任务全部结案后台账会再次为空，但状态已非「未启动」，不满足判据，仍按有历史处理。
   **例外——接入模板的已有项目一律按接管处理**：这些文件是接入时从模板带入的空白状态，不代表项目没有历史。此时读项目原有的交接与背景材料，它们的位置见 `PROJECT_MASTER.md`「目录采用情况」。
5. 其余规则按当前操作查阅下表。

## 规则导航

| 当前要做的事 | 读哪个 |
|---|---|
| 判断该把文件放哪、目录能不能删、路径怎么写 | [`docs/rules/storage-rules.md`](docs/rules/storage-rules.md) |
| 判断任务要不要登记 | [`docs/rules/project-flow-policy.md`](docs/rules/project-flow-policy.md) |
| 留存用户原始需求 | [`docs/rules/original-requirements-truth-policy.md`](docs/rules/original-requirements-truth-policy.md) |
| 命名文件与模块 | [`docs/rules/naming-policy.md`](docs/rules/naming-policy.md) |
| 验证到什么程度、结果怎么记 | [`docs/rules/validation-rules.md`](docs/rules/validation-rules.md) |
| 收口前自检 | [`completion-checklist.md`](docs/rules/completion-checklist.md) |
| 多 Agent同时改同一处 | [`docs/rules/collaboration-policy.md`](docs/rules/collaboration-policy.md) |
| 跨项目边界操作 | [`docs/rules/project-boundary-policy.md`](docs/rules/project-boundary-policy.md) |
| 工具能力不足时如何处理 | [`docs/rules/agent-compatibility-policy.md`](docs/rules/agent-compatibility-policy.md) |

其他规则见 [`docs/rules/README.md`](docs/rules/README.md)。

## 规则层级

冲突时按此优先级，从高到低：

1. 所在工具或平台自带的系统级安全规则——**只限制安全边界**，不能被项目规则或用户授权绕过；它也不承担项目业务规则
2. 用户当前明确授权与要求
3. 已接入的跨项目通用 Agent 行为规范（如使用者所在组织的通用准则）。**可选层**：项目没有接入就不存在这一层。它管跨项目的行为习惯，**不覆盖项目的业务事实与专属规则**
4. 本项目专属规则与权威业务文档（`docs/rules/` 与 `docs/` 各目录）
5. 工具专属适配文件（如 `CLAUDE.md`）

通用规范与项目规则冲突时，涉及业务事实的以项目为准；涉及安全边界的以安全规则为准。外部规则的更新不能未经核验直接覆盖项目业务规则。

## 工作区约定

- 所有 Agent 共享同一个项目与同一份权威事实源，不创建按 Agent 命名的项目副本。
- **使用 Git 的项目**：并行修改代码时各 Agent 必须使用独立的 Git worktree。**未使用 Git 的项目**：在任务台账用 `claimed_files` 声明每个任务占用的文件，同一文件同一时间只允许一个 Agent 修改；没有声明的修改只能串行进行。
- 任务不产生任何临时文件时，不创建 `run/<agent>/<task-id>/`；**一旦产生临时文件，必须创建该目录并放入其中**。能控制存放位置的临时产物必须放入运行区；工具自带的缓存位置除外，不必改造。约定见 [`run/README.md`](run/README.md)。
- 持久运行服务的日志、数据库与恢复状态按实际部署架构管理，不属于 Agent 临时运行区。

## 交付

- 不覆盖其他 Agent 未提交的改动；归属不明时先交接确认。
- 完成时说明变更文件、验证证据、未完成项和运行产物位置。正式成果经检查后才从运行区整理到正式目录。
- 未执行的验证明确写「未验证」，不得把推测写成已验证事实。
- 只清理自己的运行目录，且清理前确认无正式成果与待交接材料；须遵守项目授权与数据保护要求。
