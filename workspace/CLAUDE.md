# English Tutor Workspace

Sir 的英语学习专属工作区。词库、词表、脚本都在这里。

## Workspace Layout

```
~/english-tutor/
├── CLAUDE.md                   # 本文件(工作区速查)
├── vocab/                      # 📖 英语词库(按 ISO 周组织)
│   ├── INDEX.md                # 全部词字母序索引
│   └── YYYY-Www.md             # 每 ISO 周一个文件
├── tech-terms/                 # 🔧 技术术语库(按分类组织)
│   ├── INDEX.md                # 全部术语索引
│   └── categories/
│       ├── android.md
│       ├── networking.md
│       ├── security.md
│       ├── concurrency.md
│       ├── cryptography.md
│       └── general.md
├── wordlists/
│   ├── ielts-core.md           # 雅思冷启动词表
│   └── toefl-core.md           # 托福冷启动词表
├── scripts/
│   └── recap.sh                # SessionEnd 双库 recap
└── .claude/
    ├── skills/english/SKILL.md # (旧) /english skill,仍可在本目录会话里用
    └── settings.json           # SessionEnd hook
```

## 行为契约在哪里

**所有分类算法、落盘模板、抽词逻辑、禁止行为** —— 都在:

> `~/.claude/agents/english-tutor.md`

主 Claude 在任何项目遇到 Sir 问英文词 / 让存词 / 让抽词时,会通过 `Agent(subagent_type: "english-tutor", ...)` 唤起该 agent,agent 独立完成解释和落盘。

跨项目触发钩子:`~/.claude/CLAUDE.md` 的 "English Vocab Trigger" 段。

## ISO 周计算

当前是 2026-07-03,ISO 周为 `2026-W27`。落盘前用 `date +%G-W%V` 得当前周,周文件不存在则创建。

## 与旧 skill 的关系

`.claude/skills/english/SKILL.md` 是老的 `/english` 命令入口,仅在本工作区会话里可用。新架构下 agent 完全覆盖它的功能;skill 保留作为**手动命令行入口**,便于你在 `cd ~/english-tutor && claude` 后直接打 `/english quiz`。
