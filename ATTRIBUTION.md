# 来源与改动说明

本包 29 个技能来自以下上游项目。**分发前请确认各上游许可**，本表只标注已知信息。

| 技能 | 上游仓库 | 许可 |
|---|---|---|
| `brooks-review` `brooks-audit` `brooks-debt` `brooks-test` + `_shared/` | https://github.com/hyhmrright/brooks-lint | MIT（以仓库为准） |
| `create-plan` + 4 子技能 | https://github.com/py-sit/create-plan-skill | MIT（`SKILL.md` frontmatter 声明） |
| `document-pdf` | https://github.com/anthropics/skills（`pdf`） | 见目录内 `LICENSE.txt` |
| `frontend-skill` | https://github.com/openai/skills（`.curated/frontend-skill`） | 见目录内 `LICENSE.txt` |
| `planning-with-files-zh` | https://github.com/othmanadi/planning-with-files | MIT（以仓库为准） |
| `brainstorming` `writing-plans` `executing-plans` `subagent-driven-development` `dispatching-parallel-agents` `test-driven-development` `systematic-debugging` `verification-before-completion` `requesting-code-review` `receiving-code-review` `finishing-a-development-branch` `using-git-worktrees` | https://github.com/obra/superpowers（v5.x） | 以仓库为准 |
| `context-compression` `filesystem-context` `tool-design` `evaluation` `advanced-evaluation` | https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering | MIT（以仓库为准） |

## 相对上游的改动

为在多宿主环境可用，做了以下修改，供审阅：

1. **移除生命周期钩子**：`planning-with-files-zh` 的 `hooks:` 配置（Claude Code 专用，脚本路径指向 `~/.claude/`），改为在正文开头说明「需手动读写规划文件」。正文、脚本、模板保留原版。
2. **路径中性化**：`planning-with-files-zh` 中 4 处本机绝对路径改为 `$HOME/<你的技能目录>/...`；`create-plan` 的 Runtime 一节改写为通用的 venv 构建步骤；`document-pdf` 的依赖提示改为通用说明。
3. **描述重写**（缩短注入成本，并补充中文触发词）：
   - `brooks-review` / `-audit` / `-debt` / `-test`：850 → 389 token，格式改为「能力一句话 + 中文触发词 + 不适用范围」
   - `planning-with-files-zh`：235 → 89 token
   - `brainstorming` / `writing-plans` / `test-driven-development`：去掉「任何创作前必须使用」的强制语气，改为「用户明确要求或范围确实未定义时使用」
4. **清理悬空引用**：删除 74 行指向已被移除技能的「相关技能」条目；`tool-design` 描述与正文中的跨技能路由句；`executing-plans` 对 `using-superpowers` 的引用。
5. **重命名**：Anthropic 的 `pdf` → `document-pdf`（避免与宿主内置能力同名冲突）。内容未改。
6. **新增**：`create-plan` 的 `## Routing` 增加一段 Host note，说明 `$<name>` 即读取 `skills/<name>/SKILL.md`、脚本须从技能根目录执行；新增 `bin/pdftoppm`（PDFium 实现的 poppler 替代）。

未改动正文逻辑的技能均为原样复制。

## 未收录

`xunji-coach`（含个人身体数据）、`a-share-morning-brief`（市场内容）、`document-docx/pptx/xlsx`（与内置办公能力重叠）、`.runtime/`（640 MB 运行时）均未包含在本包内。
