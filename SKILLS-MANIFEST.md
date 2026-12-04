# Agent 技能清单（29 个）

标准 `SKILL.md` 格式，WorkBuddy / Codex / Claude Code 通用。
安装：把技能目录拷进宿主技能目录即可（`~/.workbuddy/skills/`、`~/.codex/skills/`、`~/.claude/skills/`）。

> 建议按需安装。29 个全装约 2000 token 常驻开销，只留常用的 8–10 个更划算。

---

## 一、代码质量（Brooks 系列，4 个）

四个技能共享一套诊断框架与风险词表（`_shared/`，必须与它们平级），每条发现按「症状 → 来源 → 后果 → 补救」输出。

| 技能 ID | 说明 |
|---|---|
| `brooks-review` | PR/代码审查：腐化风险、设计异味、可维护性问题，逐条给出补救建议 |
| `brooks-audit` | 架构审计：模块依赖图、分层与边界完整性、循环依赖、结构腐化；含新人导览模式 |
| `brooks-debt` | 技术债评估：分类、按「痛苦 × 扩散」排序，产出重构优先级路线图 |
| `brooks-test` | 测试质量审查：脆弱性、Mock 滥用、覆盖率假象、执行缓慢、可读性 |

## 二、正式方案交付（create-plan 全家桶，5 个）

`create-plan` 是路由，本身不写正文；四个子技能按顺序协作，用 `plan-manifest` + `source-register` 跨阶段传递证据与决策编号。

| 技能 ID | 说明 |
|---|---|
| `create-plan` | 路由与总控：把不完整的方案需求分派到下列子技能，维持一条可追溯链路 |
| `clarify-plan-requirements` | 澄清业务目标、目标用户、范围、权限边界、风险与验收标准 |
| `research-plan-options` | 一手资料调研、GitHub 项目对比、架构方案取舍与证据化推荐 |
| `author-formal-plan` | 撰写正式方案正文、生成 Mermaid 图、出 PDF 交付包 |
| `validate-plan-package` | 独立校验已有方案包：结构、图表、每页 PDF、来源登记，只报缺陷不改稿 |

## 三、文档处理（1 个）

| 技能 ID | 说明 |
|---|---|
| `document-pdf` | PDF 全流程：文本表格提取、合并拆分、旋转、水印、创建、表单填写、加解密、扫描件 OCR |

## 四、规划与前端（2 个）

| 技能 ID | 说明 |
|---|---|
| `planning-with-files-zh` | 三文件持久化规划：`task_plan.md` / `findings.md` / `progress.md`，跨会话与上下文压缩后恢复 |
| `frontend-skill` | 高视觉质量落地页与 UI：构图优先、图像主导层次、克制文案、少量记忆点动效 |

## 五、开发纪律（superpowers，12 个）

一条主线 + 三处横切。前三个已改为「点名才用」，避免自动接管简单任务。

| 技能 ID | 说明 |
|---|---|
| `brainstorming` | 动手前先探清意图、需求与设计边界（点名才用） |
| `writing-plans` | 多步任务的实施计划，动代码前先成文（点名或跨模块时用） |
| `executing-plans` | 在当前会话按计划执行，带评审检查点 |
| `subagent-driven-development` | 用子代理执行计划中彼此独立的任务 |
| `dispatching-parallel-agents` | 面对 2 个以上无共享状态的独立任务时并行派发 |
| `test-driven-development` | 先写失败测试再实现，不事后补测试当证明（点名才用） |
| `systematic-debugging` | 遇 bug、测试失败、异常行为，先系统定位再提修复 |
| `verification-before-completion` | 声称完成前必须跑验证命令并给出真实输出（证据先于断言） |
| `requesting-code-review` | 完成任务、实现大功能或合并前请求评审 |
| `receiving-code-review` | 收到评审意见先核实再改，不盲从 |
| `finishing-a-development-branch` | 实现完成、测试通过后，决定合并 / PR / 清理 |
| `using-git-worktrees` | 需要隔离工作区时用 git worktree |

## 六、Agent 工程与评测（5 个）

偏「造 Agent 系统」时用，日常任务用不上。

| 技能 ID | 说明 |
|---|---|
| `evaluation` | 评测体系：确定性检查、回归套件、多维评分、质量门、生产监控 |
| `advanced-evaluation` | 进阶评测：LLM-as-judge、成对比较、评分标准校准、偏差缓解 |
| `context-compression` | 长会话压缩与结构化交接摘要，按「每任务总 token」而非「每请求最少 token」优化 |
| `filesystem-context` | 把上下文卸载到文件：草稿纸、工具输出落盘、按需发现、清理策略 |
| `tool-design` | 工具接口层：描述撰写、Schema 设计、命名、错误恢复、工具集精简 |

---

## 七个类别之外的说明

- **未包含**：与宿主内置办公能力重叠的 docx/pptx/xlsx 技能、含个人数据的自建技能、640 MB 的 PDF 运行时。
- **依赖**：只有 `create-plan` 需要额外装 Python 依赖（Playwright / ReportLab / Pillow / mmdc）才能出 PDF；`document-pdf` 需要 `pypdf`、`pdfplumber`、`reportlab`、`Pillow`。其余 27 个是纯 Markdown 指令，零依赖。
- **局限**：superpowers 系列原本依赖插件注入「先查技能再回答」的总纲，本套不含该机制，所以它们只在被点名或描述命中时生效，不会自动常驻。
