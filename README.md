# english-tutor — Claude Code Agent

Sir Mr_Sh 的英语私教 agent。跨项目为 Sir 提供:
- 显式请求解释英文单词/短语时,分类落盘(vocab/tech-terms)
- 抽词考猜词(spaced repetition)
- 查看学习进度、统计、重讲

## 结构

```
english-tutor/
├── agent.md              # Agent 行为契约(触发条件在 frontmatter description)
├── workspace/            # Agent 操作的数据(词库、术语、词表、旧 skill)
│   ├── vocab/
│   ├── tech-terms/
│   ├── wordlists/
│   ├── scripts/recap.sh
│   └── .claude/skills/english/   # 旧 /english skill,仍可在 workspace 里 cd 使用
├── scripts/
│   └── install.ps1       # 新电脑一键建 symlink
├── README.md
├── .gitignore
└── .gitattributes
```

## 在本机(源电脑)如何被 Claude Code 使用

- `~/.claude/agents/english-tutor.md` → symlink → `agent.md`
- `~/english-tutor` → junction → `workspace/`

Claude Code 读老路径,内容实际来自这个 repo。

## 新电脑迁移

1. 装好 Claude Code 和 git,配好 SSH key(见外部文档)
2. clone 到 D 盘:
   ```powershell
   New-Item -ItemType Directory -Force -Path D:\ai-agent
   cd D:\ai-agent
   git clone git@github.com:liushaopu8/english-tutor.git
   ```
3. **临时打开** Windows 开发者模式(Settings > Privacy & security > For developers > Developer Mode)
4. 跑安装脚本:
   ```powershell
   cd D:\ai-agent\english-tutor
   powershell -ExecutionPolicy Bypass -File scripts\install.ps1
   ```
5. 关掉开发者模式(可选)
6. 开一个 Claude Code 会话,扔一个英文词验证 agent 会被自动 spawn

## 日常同步

Workspace 是 live 目录 —— agent 每次落盘直接写进 `workspace/`。想推到 GitHub 时:

```bash
cd /d/ai-agent/english-tutor
git add -A
git commit -m "learn: xxx"
git push
```

## Agent 触发规则

触发条件写在 `agent.md` 的 frontmatter `description:` 字段里,主 Claude 读它自行判断该不该 spawn。**全局 `~/.claude/CLAUDE.md` 不负责 agent 触发。**

支持的场景:

- Sir 显式请求解释一个英文单词/短语 —— *"XX 什么意思 / 解释 XX"*
- Sir 显式要求保存一个词 —— *"存一下 / 记住这个词"*
- Sir 想抽词考猜词 / 看今天学了啥 / 看统计 / 重讲某词
