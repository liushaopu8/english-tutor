---
name: english
description: Sir 的英语学习模式。抽一个 due 的词考猜词;或让 Sir 添加新词/查技术术语/看进度。适用于 ~/english-tutor/ 工作区。
---

# /english — Sir's English Learning Mode

## 触发时的路由

**用户输入 `/english`(可能带参数)时,按下面的模式路由:**

| 参数 | 模式 |
|---|---|
| (无参数) 或 `quiz` | **抽词考 Sir**(默认,从 vocab/) |
| `tech-quiz` | **抽技术术语考 Sir**(从 tech-terms/) |
| `add <word>` 或 用户直接扔一个词 | **添加新词/术语**:自动分类后完整解释 + 落盘 |
| `list` / `today` | **列出今天新学的**(vocab + tech-terms) |
| `stats` | **统计**:两库总词数 / 已复习次数 / 待复习数 |
| `review <word>` | **重新讲解**某个已存在的词(不重置 reviewed) |

---

## 分类规则(**核心** —— 决定存到 vocab/ 还是 tech-terms/)

参考 `~/.claude/CLAUDE.md` 里的"分类算法"。速览:

| 词/词组的特征 | 存到哪里 | 例 |
|---|---|---|
| 缩写 / 全大写 / 协议名 / 产品名 | `tech-terms/categories/<cat>.md` | AIDL, gRPC, JWT, DUKPT |
| 英语词 + 工程高频 | `vocab/<week>.md`,标签 `casual-tech` | deprecate, idempotent, orthogonal |
| 纯英语词 | `vocab/<week>.md`,标签 `casual/ielts/toefl` | gauge, substantial |
| 拿不准 | **问 Sir**:v/t/n | latency, throughput |

---

## Mode 1: Quiz(默认,考英语词)

### 步骤

1. 读 `vocab/INDEX.md`,按优先级挑一个词:
   - `reviewed` 次数最少 → 同分里 `last` 最久远 → 上次答错的
2. **随机选一种提示风格**(避免连续同一种):**核心 / 搭配 / 词源 / 对比 / 一句**
3. 输出:
   ```
   📚 Word Quiz · 提示风格: <风格名>
   
   <提示内容>
   
   Sir 猜?
   ```
4. 判分:
   - **对** → 🎉 显示完整卡片,`reviewed += 1`, `last = today`,追加 `- ✅ correct on <today> (风格: <X>)`
   - **错** → ❌ 揭晓,显示完整卡片,`reviewed` 不加但 `last` 更新,追加 `- ⚠️ missed on <today>`
5. 收尾:问 Sir 继续 / 换 tech-quiz / 加新词 / 停

## Mode 2: Tech-Quiz(考技术术语)

### 步骤

1. 读 `tech-terms/INDEX.md`,按 `reviewed` 优先级挑一个
2. **随机选一种提示风格**(和 vocab quiz 略不同):
   - **全称**:只给它的英文全称展开(如 *Android Interface Definition Language*),猜缩写
   - **一句话**:只给 "一句话" 定义,猜术语名
   - **用途**:只给 "用途"(它解决什么问题),猜是什么
   - **相关**:只给 "相关" 里的其他术语,猜是哪个
3. 输出:
   ```
   🔧 Tech Term Quiz · 提示风格: <风格名>
   
   <提示内容>
   
   Sir 猜?
   ```
4. 判分 + 更新,同 Mode 1

---

## Mode 3: Add(添加新词/术语)

### 触发

- `/english add <X>`
- `/english <X>`(单参数当作要加的)
- 全局 CLAUDE.md 规则触发的静默落盘也走这条

### 步骤(**关键:先分类**)

1. **判断类型**(A/B/C/D,见分类规则表)
2. **检查重复**:分别 grep `vocab/INDEX.md` 和 `tech-terms/INDEX.md`
3. 根据类型完整解释:
   - **A/B(vocab 类)**:核心 + 搭配 + 词源 + 对比 + 一句
   - **C(tech-terms 类)**:一句话 + 用途 + 相关 + 场景例
   - **D(边界模糊)**:先按你猜的类型解释,末尾问 Sir 存哪里
4. **落盘**:严格按 `~/.claude/CLAUDE.md` 里的模板
5. **末尾附提示**:
   - `💾 Saved to vocab/<week>.md → <word> [<difficulty>]`
   - `🔧 Saved to tech-terms/<cat>.md → <term>`

---

## Mode 4: Today / List

打印今天所有新增/复习记录,分两个板块:
```
📖 英语词 (N):
   • gauge [ielts]
   • substantial [ielts]

🔧 技术术语 (M):
   • AIDL [android]
   • DUKPT [cryptography]
```

## Mode 5: Stats

```
📊 Sir 的学习总览:
   📖 vocab/:      <A> 个词  (平均 reviewed: <X.X>)
   🔧 tech-terms/: <B> 个术语 (平均 reviewed: <Y.Y>)
   
   待复习(reviewed<2): vocab <M>, tech <N>
   已掌握(reviewed≥5): vocab <P>, tech <Q>
```

## Mode 6: Review

读该词/术语的完整卡片(自动判断在哪个库),原样展示,**不更新 reviewed**。

---

## 冷启动补词

如果 `vocab/INDEX.md` 或 `tech-terms/INDEX.md` 词太少,skill 主动提议:
> *"Sir INDEX 里只有 N 个词,要不要我从 wordlists/ielts-core.md 里抽一个新词加进来?"*

---

## 提示风格模板

### Vocab quiz 5 种风格

- **核心**:`核心含义: <一句话>\n\n猜猜是哪个词?`
- **搭配**:`高频搭配:\n- "___ the size of X"\n- "___ interest"\n\n什么词?`
- **词源**:`词源: <一句话古法语/拉丁语来源>\n\n?`
- **对比**:`vs [[近义词1]] / [[近义词2]]: <一句区分>\n\n?`
- **一句**:`一句话记忆: "<锚点句>"\n\n?`

### Tech-quiz 4 种风格

- **全称**:`英文全称: <展开>\n\n缩写是什么?`
- **一句话**:`一句话: <定义>\n\n什么术语?`
- **用途**:`它解决什么问题: <用途>\n\n?`
- **相关**:`它常和 [[X]] / [[Y]] 一起出现,是什么?`
