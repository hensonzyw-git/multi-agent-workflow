# Multi-Agent Workflow (v1)

把"一个目标"变成"已验收的代码"的监督式自治流水线。你给目标，Claude Code 或
Codex 作为 **编排中枢（Orchestrator）** 做拆解、调度专职 Agent，并在三个关键节点停下来等你拍板。

> 设计原则：**单一事实源 + 固定人工闸门**。不是"给目标就消失等结果"，而是
> "一个编排者 + 几个 human-in-the-loop checkpoint"。

## 为什么是这个形态

把流程拆到底层，瓶颈不在"能不能生成多个 Agent"，而在三个约束：

1. **上下文在每次交接处丢失** → 用 `spec.md` 做单一事实源，每个子 Agent 冷启动时注入它。
2. **判断/品味无法外包** → PRD 是否抓对需求、设计审美、真机手感，这些设成人工闸门。
3. **误差在自主链条里累积** → 闸门把误差挡在上游，避免下游白做。

## 流水线

```
你给目标
   ↓
[Orchestrator]  ← Claude Code / Codex，维护 spec.md，拆解 + 调度 + 注入上下文
   ↓ spawn 专职子 Agent
[prd-writer]  → 【GATE 1｜你确认 PRD】← 投入产出比最高的闸门
[designer]    → 【GATE 2｜你扫一眼设计】
[coder] ‖ [reviewer] ‖ [tester]   ← 编码/审查/测试迭代循环
   ↓
【GATE 3｜真机验收】← 仍是你
```

`‖` = 可并行/交替迭代。

## 目录结构

```
Multi-agent-workflow/
├── README.md                  # 本文件
├── CLAUDE.md                  # Orchestrator 的行为定义（核心）
├── .claude/agents/            # 五个专职子 Agent 的提示词
│   ├── prd-writer.md
│   ├── designer.md
│   ├── coder.md
│   ├── reviewer.md
│   └── tester.md
├── templates/
│   ├── spec.template.md       # 单一事实源模板
│   └── decision-log.template.md
└── projects/                  # 每个目标一个文件夹，spec 活在这里
    └── <slug>/spec.md
```

## 怎么用（Model C：在项目里跑，定义从固定路径取）

一次性安装（已完成）：五个 Agent 软链接到全局 `~/.claude/agents/`，全局命令
`~/.claude/commands/workflow.md`。源文件仍在本仓库，改一处全局生效。

日常用法：

1. **在你的真实项目仓库里**打开 `claude`（当前目录就是要改的代码）。
2. 运行 `/workflow 目标：给 show trace tool 加一个按 tag 过滤的视图`。
3. Orchestrator 会读固定路径的 playbook，把 `spec.md` 写进
   `/Users/zhuyawei/Henson's Project/multi-agent-workflow/projects/<slug>/`（同步到 GitHub），
   代码工作留在你当前项目目录，逐阶段推进并在每个 GATE 停下问你。
4. GATE 处确认 / 打回。打回时说清"哪里不对"，它带着反馈重跑该阶段。

**两个位置：** 代码 = 你的项目仓库（当前目录）；spec/定义 = 固定的本仓库。
想把某个目标的 spec 改存到目标仓库里，在 spec 里改 **Target repo / path** 即可。

### 在 Codex 中使用

从目标项目目录开始，让 Codex 读取：

`/Users/zhuyawei/Henson's Project/multi-agent-workflow/CLAUDE.md`

Codex 按同一套 `spec.md` / `decision-log.md` 协议执行；需要专职 Agent 时，把
`.claude/agents/<role>.md` 的角色提示词注入 Codex 子 Agent。

### 安装到一台新机器

```bash
git clone https://github.com/hensonzyw-git/multi-agent-workflow.git
cd multi-agent-workflow && bash install.sh
```

## Model diversity gate（v1 手动）

在 GATE 1（PRD）和编码完成后，你可以把 `spec.md` / diff 丢给另一种模型表面挑毛病，
不同模型互相 catch bug——这是你同时用两家的真正价值。

## 路线图

- **v1（当前）**：Claude Code / Codex 共用同一套 spec 协议和 Agent 提示词。
- **v2**：把跨模型 review/测试节点接成自动并行节点。
- **v3**：如需无人值守/定时触发，迁到 API（订阅的速率限制会成为瓶颈）。
