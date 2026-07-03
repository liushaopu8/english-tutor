# Tech Terms Index

Sir 的**技术术语库**。和 `vocab/`(英语词库)物理隔离,专门存**缩写、协议名、CS 概念**等**不是英语词**但需要理解的技术词汇。

## 与 vocab/ 的区别

| 特征 | `vocab/` | `tech-terms/`(本目录) |
|---|---|---|
| 存什么 | 英语单词 | 技术术语、缩写、协议名 |
| 例子 | gauge, substantial, deprecate | AIDL, gRPC, mutex, RCE |
| 目的 | 提高英语水平(雅思/托福) | 快速查阅技术概念 |
| 组织方式 | 按周(时间序) | 按领域(语义序) |
| Quiz? | 是,`/english` | 可选,`/english tech-quiz` |

## 判断规则(自动分流)

见 `~/english-tutor/CLAUDE.md` 里的分类算法。简单版:
- 全大写缩写 / 产品名 → 这里
- 英语词(哪怕工程高频) → vocab/ 里,打 `casual-tech` 标签

## 分类目录

| 分类 | 文件 | 说明 |
|---|---|---|
| Android | [android.md](categories/android.md) | AIDL, Binder, IPC, Context, ... |
| Networking | [networking.md](categories/networking.md) | gRPC, HTTP, WebSocket, DNS, ... |
| Security | [security.md](categories/security.md) | RCE, JWT, CSRF, XSS, DUKPT, ... |
| Concurrency | [concurrency.md](categories/concurrency.md) | mutex, semaphore, race condition, ... |
| General CS | [general.md](categories/general.md) | DTO, ORM, CRUD, MVC, ... |
| Cryptography | [cryptography.md](categories/cryptography.md) | AES, RSA, HMAC, ECDH, LRP, SDM, ... |

**新增分类**:如果一个新术语不属于任何现有分类,可以放到 `general.md`,或者让 agent 建一个新分类文件。

## 全局索引表(所有术语字母序)

| term | category | added | reviewed |
|---|---|---|---|
| Claude Code Agent Teams | general | 2026-07-02 | 0 |

*(以后加入术语时同步更新这里)*
