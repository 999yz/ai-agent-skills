# 全局技能清单（精简后）

生成时间：2026-12-04 11:12  
覆盖：WorkBuddy 与 Codex 两个宿主  
数据来源：各技能 `SKILL.md` frontmatter + 目录结构

## 概览

| 指标 | WorkBuddy | Codex |
|---|---|---|
| 技能数 | 30 | 33 |
| 固定注入开销（token） | 1924 | 1957 |
| 导入初期 | 50 个 / 5219 token | 48 个 / 4175 token |
| 变化 | −40% 数量，−63% 开销 | −31% 数量，−53% 开销 |

> token 为估算：中文 1.05/字、英文 3.6 字符/token，仅含 name + description。

## 双端一致性

- 完全一致：**12** 个
- 同名不同内容：**18** 个
  - 其中纯宿主适配（≤3 行）：xunji-coach、author-formal-plan、validate-plan-package
  - 其余 15 个为上游版本不同（superpowers 5.1.0 vs 2026-05 旧版；document-pdf 两套实现）
- 仅 Codex 存在：**3** 个（document-docx / -pptx / -xlsx，Codex 无内置替代）

## WorkBuddy 清单

### 代码质量（4 个 · 379 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `brooks-review` | — | hyhmrright/brooks-lint | 109 | 2 文件 | 一致 |
| `brooks-audit` | — | hyhmrright/brooks-lint | 95 | 3 文件 | 一致 |
| `brooks-test` | — | hyhmrright/brooks-lint | 92 | 2 文件 | 一致 |
| `brooks-debt` | — | hyhmrright/brooks-lint | 83 | 2 文件 | 一致 |

### 开发纪律（12 个 · 561 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `brainstorming` | — | obra/superpowers | 72 | 8 文件 / 3 脚本 | 分叉 |
| `receiving-code-review` | — | obra/superpowers | 65 | 1 文件 | 分叉 |
| `writing-plans` | — | obra/superpowers | 63 | 1 文件 | 分叉 |
| `test-driven-development` | — | obra/superpowers | 62 | 2 文件 | 分叉 |
| `verification-before-completion` | — | obra/superpowers | 62 | 1 文件 | 分叉 |
| `using-git-worktrees` | — | obra/superpowers | 54 | 1 文件 | 分叉 |
| `executing-plans` | — | obra/superpowers | 47 | 3 文件 | 分叉 |
| `requesting-code-review` | — | obra/superpowers | 30 | 2 文件 | 分叉 |
| `dispatching-parallel-agents` | — | obra/superpowers | 29 | 1 文件 | 分叉 |
| `finishing-a-development-branch` | — | obra/superpowers | 28 | 1 文件 | 分叉 |
| `systematic-debugging` | — | obra/superpowers | 25 | 6 文件 / 1 脚本 | 分叉 |
| `subagent-driven-development` | — | obra/superpowers | 24 | 15 文件 | 分叉 |

### 交付物（6 个 · 293 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `frontend-skill` | — | openai/skills | 76 | 3 文件 | 一致 |
| `create-plan` | 2.0.0 | py-sit/create-plan-skill | 48 | 51 文件 / 20 脚本 | 分叉 |
| `research-plan-options` | 2.0.0 | py-sit/create-plan-skill | 44 | 2 文件 | 一致 |
| `validate-plan-package` | 2.0.0 | py-sit/create-plan-skill | 43 | 2 文件 | 分叉 |
| `author-formal-plan` | 2.0.0 | py-sit/create-plan-skill | 41 | 2 文件 | 分叉 |
| `clarify-plan-requirements` | 2.0.0 | py-sit/create-plan-skill | 41 | 2 文件 | 一致 |

### 文档（1 个 · 121 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `document-pdf` | — | anthropics/skills | 121 | 12 文件 / 8 脚本 | 分叉 |

### 规划（1 个 · 89 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `planning-with-files-zh` | 3.29.4 | othmanadi/planning-with-files | 89 | 27 文件 / 22 脚本 | 分叉 |

### 上下文工程（2 个 · 133 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `filesystem-context` | — | muratcankoylan/…context-engineering | 67 | 3 文件 / 1 脚本 | 一致 |
| `context-compression` | — | muratcankoylan/…context-engineering | 66 | 4 文件 / 2 脚本 | 一致 |

### Agent 评估（2 个 · 125 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `evaluation` | — | muratcankoylan/…context-engineering | 66 | 3 文件 / 1 脚本 | 一致 |
| `advanced-evaluation` | — | muratcankoylan/…context-engineering | 59 | 6 文件 / 1 脚本 | 一致 |

### Agent 工程（1 个 · 111 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `tool-design` | — | muratcankoylan/…context-engineering | 111 | 4 文件 / 1 脚本 | 一致 |

### 自建（1 个 · 112 token）

| 技能 | 版本 | 来源 | token | 体量 | Codex |
|---|---|---|---|---|---|
| `xunji-coach` | — | 自建/本机 | 112 | 1 文件 | 分叉 |

## 仅 Codex 存在

| 技能 | 版本 | token | 说明 |
|---|---|---|---|
| `document-docx` | 1.1 | 48 | Codex 无内置文档能力，此为其唯一实现 |
| `document-pptx` | 1.1 | 38 | Codex 无内置文档能力，此为其唯一实现 |
| `document-xlsx` | 1.1 | 50 | Codex 无内置文档能力，此为其唯一实现 |

## 四项风险现状

| 风险 | 状态 | 说明 |
|---|---|---|
| 持续占用上下文 | 已解决 | 5219 → 1924 token（−63%），中位数 59 |
| 路由歧义 | 已解决 | 删除四组同名重复后，最高描述相似度 0.26，低于 0.3 冲突阈值 |
| 擦边命中 | 已缓解 | 3 个纪律技能加“仅在明确要求时使用”门槛；verification-before-completion 保留自动触发 |
| 维护与安全面 | 需决策 | 第三方 27/30；脚本 50+；外联仅 1 处（Kroki，需显式开启）；版本分叉与 640MB runtime 单点未收敛 |

## 本次改动

- 导入 48 个技能，来源见上表
- 移除 16 个：brooks-health / sweep、hosted-agents、harness-engineering、multi-agent-patterns、project-development、self-improvement-loops、bdi-mental-states、context-fundamentals / optimization / degradation、latent-briefing、memory-systems、long-horizon-prompting、writing-skills、using-superpowers
- 仅 WorkBuddy 移除 document-docx / -pptx / -xlsx（保留 document-pdf，因其能创建/合并/填表）
- create-plan 运行时打通，环境自检 strict_failures 4 → 0；补齐 pdftoppm 替代实现
- 描述重写：brooks 四件套 850 → 389 token；planning-with-files-zh 235 → 89
- 清理 74 行悬空引用、开发用测试集、被误扫的 SKILL.md

## 建议的下一步

1. **收敛版本**：决定 Codex 的 12 个 superpowers 是否升级到 5.1.0；决定 document-* 用哪套实现。
2. **建立单一来源**：`skills-canonical/` + 同步脚本，宿主差异仅 3 处（xunji 宿主行、planning 路径、排错提示），用占位符渲染。不建议整目录符号链接。
3. **补仓库外备份**：已发生一次技能目录丢失（a-share-morning-brief），自建技能没有第二份。
