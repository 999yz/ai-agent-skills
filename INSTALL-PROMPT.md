# 帮我安装一套 agent 技能（ai-agent-skills）

你是我的 AI 助手。请按下面步骤把这套技能装到你的技能目录。**遇到失败先把报错原文告诉我，不要自行换方案或改下载地址。**

仓库：`https://github.com/999yz/ai-agent-skills`

---

## 一、安装步骤

```bash
# 1) 克隆（SSH 优先；报 HTTP2 错误就用第二条）
git clone git@github.com:999yz/ai-agent-skills.git /tmp/ai-agent-skills
git -c http.version=HTTP/1.1 clone https://github.com/999yz/ai-agent-skills.git /tmp/ai-agent-skills

# 2) 安装
cd /tmp/ai-agent-skills && ./install.sh
```

- macOS / Linux 用 `install.sh`，Windows 用 `install.ps1`
- 不带参数时，安装器识别当前智能体。WorkBuddy 安装到 `~/.workbuddy/skills`，Codex 安装到 `~/.codex/skills`，Claude Code 安装到 `~/.claude/skills`。如果宿主设置了自定义根目录，则使用该目录下的 `skills/`。
- 如果你知道自己运行在哪个智能体里，但 shell 没有传递宿主标记，请在第一次执行前指定宿主。例如 Codex 用 `AGENT_SKILLS_HOST=codex ./install.sh`，PowerShell 用 `$env:AGENT_SKILLS_HOST = "codex"; .\install.ps1`，其他受支持的值为 `workbuddy` 和 `claude`。
- 直接指定路径优先级最高。其他宿主使用 `./install.sh "<技能目录>"` 或 `.\install.ps1 -Target "<技能目录>"`。普通终端或无法唯一识别宿主时，安装器会退出并提示选择。
- 脚本只复制、遇到同名目录会跳过，不会覆盖我已有的技能
- 装完请告诉我：装了哪些、哪些还需要额外依赖，并提醒我**新建会话**（技能列表在会话开始时加载）

## 二、包里有什么（29 个）

### 代码质量（Brooks 系列）

| 技能 ID | 说明 |
|---|---|
| `brooks-review` | PR 代码审查：腐化风险、设计异味，按「症状 → 来源 → 后果 → 补救」输出 |
| `brooks-audit` | 架构审计：模块依赖图、分层与边界、循环依赖；含新人导览模式 |
| `brooks-debt` | 技术债评估：分类、按「痛苦 × 扩散」排序，出重构路线图 |
| `brooks-test` | 测试质量审查：脆弱性、Mock 滥用、覆盖率假象、执行缓慢 |

### 正式方案交付（create-plan 全家桶）

| 技能 ID | 说明 |
|---|---|
| `create-plan` | 路由与总控，把方案需求分派到下列子技能，维护一条可追溯链路 |
| `clarify-plan-requirements` | 澄清业务目标、用户、范围、权限边界、风险、验收标准 |
| `research-plan-options` | 一手资料调研、项目对比、方案取舍与证据化推荐 |
| `author-formal-plan` | 撰写正式方案、Mermaid 图、PDF 交付包 |
| `validate-plan-package` | 独立校验方案包：结构、图表、每页 PDF、来源登记，不改稿 |

### 文档与规划

| 技能 ID | 说明 |
|---|---|
| `document-pdf` | PDF 提取、合并拆分、旋转、水印、创建、表单填写、OCR |
| `planning-with-files-zh` | 三文件持久化规划：`task_plan.md` / `findings.md` / `progress.md` |
| `frontend-skill` | 高视觉质量落地页与 UI：构图优先、图像主导层次、克制文案 |

### 开发纪律（superpowers）

| 技能 ID | 说明 |
|---|---|
| `brainstorming` | 动手前先探清意图与设计边界（点名才用） |
| `writing-plans` | 多步任务先成文再动代码（点名或跨模块时用） |
| `executing-plans` | 在当前会话按计划执行，带检查点 |
| `subagent-driven-development` | 用子代理执行计划中彼此独立的任务 |
| `dispatching-parallel-agents` | 2 个以上无共享状态的独立任务并行派发 |
| `test-driven-development` | 先写失败测试再实现（点名才用） |
| `systematic-debugging` | 遇 bug 先系统定位再提修复 |
| `verification-before-completion` | 声称完成前跑验证命令，证据先于断言 |
| `requesting-code-review` | 完成任务或合并前请求评审 |
| `receiving-code-review` | 收到评审意见先核实再改 |
| `finishing-a-development-branch` | 完成后决定合并 / PR / 清理 |
| `using-git-worktrees` | 需要隔离工作区时用 worktree |

### Agent 工程与评测

| 技能 ID | 说明 |
|---|---|
| `evaluation` | 评测体系：确定性检查、回归套件、多维评分、质量门 |
| `advanced-evaluation` | LLM-as-judge、成对比较、标准校准、偏差缓解 |
| `context-compression` | 长会话压缩与结构化交接摘要 |
| `filesystem-context` | 上下文卸载到文件：草稿纸、工具输出落盘、清理策略 |
| `tool-design` | 工具接口层：描述、Schema、命名、错误恢复、工具集精简 |

## 三、装完怎么用

不用记技能名，直接说人话：

- 「看下这个 PR 有没有问题」→ `brooks-review`
- 「测试一改就崩，帮我审一下」→ `brooks-test`
- 「做个客户方案，要有架构图，出 PDF」→ `create-plan`
- 「这任务要拆好几天」→ `planning-with-files-zh`

## 四、两个例外

1. **`create-plan` 出 PDF 要先装依赖**：让它按仓库 README 的「四、依赖」建 venv、装库，跑到 `strict_failures=0`。
2. **只装其中几个**：告诉它「只装 `brooks-review`、`brooks-audit`、`create-plan`、`planning-with-files-zh`」，注意 `brooks-*` 依赖同级的 `_shared/`，要一起复制。

## 五、排错

| 现象 | 处理 |
|---|---|
| `git: command not found` | 换 zip 包，或先装 git |
| clone 卡在认证 | 私有仓库需先登录；或改用带 token 的 https 地址（别贴进对话） |
| 装完问它「有哪些技能」还是没有 | 技能列表在会话开始时加载，新建会话再看 |
| `brooks-*` 找不到 `_shared` | 只复制了单个目录，把 `_shared/` 一起复制到同级 |
| 装了太多、回答变慢 | 技能描述常驻上下文，只留常用的 8–10 个 |

## 六、验证

装完新建会话后问我一句：**「你现在有哪些技能？」** 能报出 `brooks-review`、`create-plan` 及其四个子技能、`planning-with-files-zh`，就说明加载成功。
