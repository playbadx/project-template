# 标准项目样板（project-00）

本目录是标准项目样板，供实例化新项目时复制使用；实例化后须将本标题与身份文件改为实际项目名，样板自身不是业务项目。

实例化后的项目根目录中，项目代码、文档、正式数据和已启用的 Git 仓库由所有 Agent 共享；不为每个 Agent 复制项目。

## 快速入口

- 项目身份与目标：[PROJECT_MASTER.md](PROJECT_MASTER.md)
- 需求与技术概述：[PRD.md](PRD.md)、[SPEC.md](SPEC.md)
- 标准生命周期文档：[docs/](docs/)
- 活动任务台账：[tasks/tasks.json](tasks/tasks.json)
- Agent 共享规范：[AGENTS.md](AGENTS.md)
- Claude 专用补充：[CLAUDE.md](CLAUDE.md)

## 项目与运行区

Agent 运行区位于项目根目录内部的 `run/`，任务路径为 `run/<agent>/<task-id>/`：

```text
<项目根目录>/
├── src/                         # 项目源代码
├── docs/                        # 项目文档
├── data/                        # 正式业务数据
├── run/                         # 临时运行态
│   └── <agent>/                 # 各 Agent 自建，按实际使用的 Agent 命名
│       └── <task-id>/
├── .git/                        # 已启用 Git 时的共享版本历史
├── AGENTS.md                    # Agent 共享规则
└── CLAUDE.md                    # Claude 专用补充
```

运行区按 Agent 划分，名称由使用者决定，本模板不预置具体名称、不限数量，详见 [run/README.md](run/README.md)。

下载暂存、缓存、日志、中间文件、临时数据库及运行状态应放入对应任务目录。不要重复嵌套项目名。`run/` 不存项目源代码副本，也不自动提供权限隔离。

## 协作原则

- Agent 轮流使用同一项目工作树；开始前检查任务台账；已启用 Git 时检查状态，并按项目授权流程处理变更。
- 多 Agent 同时修改代码时，使用 Git worktree；运行区不能替代代码工作树隔离。
- 正式成果经检查后写入项目唯一正式位置；临时运行数据不得直接覆盖正式数据。
- `run/` 内容默认不纳入 Git（仅 `run/README.md` 入库）；整理后的正式数据和文档进入 `data/` 或对应文档目录。
- 不在运行区存放密钥、凭据或不应落盘的敏感信息。
- 标准文档治理结构见 `docs/01-requirements/` 至 `docs/10-iterations/`。按实际需求创建业务模块，不为填满目录编造内容。
