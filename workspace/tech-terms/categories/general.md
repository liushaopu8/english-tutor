# General CS 技术术语

通用计算机科学概念、软件架构、设计模式相关的术语。DTO、ORM、CRUD、MVC、DI、AOP、DSL、CI/CD 等。

---

## Claude Code Agent Teams  ([Multi-Agent Orchestration])
- added: 2026-07-02
- 一句话: Claude Code 里让**一个主 Claude 同时召唤多个子智能体**,每个子智能体有独立上下文、专属系统提示、有限工具集,可并行/串行协作完成大任务。
- 用途: 突破单 agent 的三个限制 —— (1) 上下文窗口大小,(2) 顺序处理速度,(3) 一个"人格"要样样精通。**分工 + 并行 + 隔离**。
- 组成机制:
  - `Agent` tool → 调子智能体
  - `SendMessage` tool → 子智能体之间通信
  - `.claude/agents/*.md` → 定义自定义子智能体人格
  - `Workflow` tool → 用 JS 脚本确定性编排多个 agent(并行/管道/循环)
  - FleetView → 管理面板
  - `run_in_background: true` → 后台运行不阻塞主对话
- 相关: [[subagent]], [[Workflow]], [[FleetView]], [[SendMessage]], [[fan-out]]
- 场景例:审查 SunyardSdkService 里 6 个 NFC 卡实现,一个主 agent 拆任务 → 6 个子 agent 各审一个目录 → 主 agent 汇总共性漏洞。比单 agent 快 6 倍且上下文不炸。
- ⚠️ 术语提醒: "Agent Teams" 是**社区通用叫法**,不是 Anthropic 官方定名的功能。官方分别叫 Subagents / Workflow / Multi-agent orchestration。

## 卡片模板

```markdown
## <TERM>  ([<全称>])
- added: YYYY-MM-DD
- 一句话: <这东西是什么>
- 用途: <解决什么问题>
- 相关: [[其他术语]]
- 场景例:<在你实际项目里的例子,如 SunyardSdkService 里怎么用>
```
