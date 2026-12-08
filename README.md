# <项目名>

<一句话简介>

> 模板说明见 `TEMPLATE-GUIDE.md`，实例化后删除本行与 `TEMPLATE-GUIDE.md`。

## 快速入口

| 文件 | 定位 |
|---|---|
| [PROJECT_MASTER.md](PROJECT_MASTER.md) | 项目身份、目标、范围及模块总纲 |
| [AGENTS.md](AGENTS.md) | 多 Agent 协作入口 |
| [STATUS.md](STATUS.md) | 当前状态、风险与恢复入口 |
| [PRD.md](PRD.md) / [SPEC.md](SPEC.md) | 项目级概述与详细文档索引 |
| [docs/rules/storage-rules.md](docs/rules/storage-rules.md) | 目录定位的唯一权威正文 |

## 目录结构

```text
<项目根目录>/
├── docs/                        # 项目正式文档与权威知识
├── src/                         # 正式源码与业务执行逻辑
├── data/                        # 正式业务数据
├── tasks/                       # 任务管理与任务状态台账
├── memory/                      # 项目记忆与跨会话恢复
├── planning/                    # 候选方案、探索研究与短期安排
├── run/                         # 各 Agent 独立的临时任务空间
│   └── <agent>/<task-id>/       # 按需自建，不预置具体名称
├── ref/                         # 作为输入、参考或证据的原始资料
├── archive/                     # 已退出活跃管理、仍有保留价值的退役材料
├── AGENTS.md                    # 多 Agent 协作入口
├── PROJECT_MASTER.md            # 项目身份与范围
├── STATUS.md                    # 当前状态
├── PRD.md / SPEC.md             # 项目级概述与索引
└── .standard-project.json       # 来源模板版本
```

每个目录下有 `README.md` 说明自身职责。**目录为空不代表无用**：未用到的目录留空即可，不要删除。判断依据见 [docs/rules/storage-rules.md](docs/rules/storage-rules.md)。

## 协作原则

- 所有 Agent 共享**同一个项目和同一份权威事实源**，不为每个 Agent 复制项目，也不按 Agent 建立独立事实源。
- 使用 Git 的项目：并行修改代码时各 Agent **必须**使用独立的 Git worktree。未使用 Git 的项目：在任务台账用 `claimed_files` 声明每个任务占用的文件，同一文件同一时间只允许一个 Agent 修改；未声明占用的修改只能串行进行。运行区不能替代代码隔离。
- 开始工作前检查任务台账；已启用 Git 时检查状态，并按项目授权流程处理变更。
- 正式成果经检查后写入唯一正式位置；临时运行数据不得直接覆盖正式数据。
- 不为填满目录编造内容，项目初期目录为空属正常。
- 不在任何目录存放密钥、凭据或不应落盘的敏感信息。
