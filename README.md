# ai-agent-skills · 29 个技能

一套跨宿主通用的 Agent Skills（`SKILL.md` 格式），覆盖代码审查、架构审计、技术债、测试质量、正式方案交付、PDF 处理、长任务规划、前端视觉、开发纪律与 Agent 评估。

按用途分层，按需取用——**不建议一次性全装**：技能的 name + description 会常驻上下文，装得越多，每轮对话的固定开销越大，命中也会互相干扰。这个包已经做过一次精简（从 48 个砍到 29 个，注入成本减半），完整取舍理由见 `docs/skills-report.html`。

---

## 一、适用宿主

标准 `SKILL.md`（YAML frontmatter + Markdown 正文）格式，可直接用于：

| 宿主 | 技能目录 | 说明 |
|---|---|---|
| WorkBuddy | `~/.workbuddy/skills/` | 原生支持 |
| Codex CLI | `~/.codex/skills/` 或 `$CODEX_HOME/skills/` | 原生支持 |
| Claude Code | `~/.claude/skills/` | 原生支持 |
| 其他 | — | 只要宿主能读取指定目录下的 `SKILL.md` 即可 |

本包已做**宿主中性化**处理：不依赖 Claude Code 的生命周期钩子，不含任何本机绝对路径。

---

## 二、安装

在 WorkBuddy、Codex 或 Claude Code 中直接运行安装器。脚本根据当前进程的宿主标记选择上表的全局技能目录。若宿主设置了自定义根目录，使用该目录下的 `skills/`。普通终端没有标记，或同时检测到多个宿主时，脚本会退出并提示明确指定。

**macOS / Linux**

```bash
./install.sh
AGENT_SKILLS_HOST=codex ./install.sh  # 普通终端，明确选择 Codex
./install.sh "/path/to/skills"       # 显式目录优先
```

**Windows（PowerShell）**

```powershell
.\install.ps1
$env:AGENT_SKILLS_HOST = "codex"
.\install.ps1
.\install.ps1 -Target "C:\path\to\skills"
```

`AGENT_SKILLS_HOST` 接受 `codex`、`claude`、`workbuddy`。脚本复制缺失的目录，保留目标目录中已有的同名技能。

手动安装也可以：把 `skills/` **里面的内容**（不是 `skills/` 目录本身）整份拷进目标目录。这一点对 `_shared/` 很关键——`brooks-*` 用 `../_shared/` 相对路径引用它，必须与四个 brooks 目录平级。

### 也可以让智能体自己装

解压后把文件夹路径告诉智能体，一句话即可：

> 这是一个 agent 技能包，帮我把它装到你的技能目录里（`install.sh` 或 `install.ps1` 都行），装完告诉我装了哪些、是否需要额外依赖。

它会自己跑脚本、列出清单。**装完必须新建一个会话**——技能列表在会话开始时加载，当前会话看不到新装的技能。

不想装也可以临时用：把某个技能目录下的 `SKILL.md` 内容直接贴给智能体，当轮就能按那份流程工作，只是不常驻、下次要再贴。

### 从仓库安装

```bash
git clone <仓库地址> /tmp/ai-agent-skills
/tmp/ai-agent-skills/install.sh
```

或直接对智能体说：

> 帮我从这个仓库装技能：`git clone <仓库地址> /tmp/ai-agent-skills`，然后运行 `/tmp/ai-agent-skills/install.sh`，装完新建会话再验证。

拉取新版本后重跑安装脚本可补装新技能。已有同名技能会被跳过，需要更新时先比较本地修改。

---

## 三、目录结构

```
skills/
├── _shared/                     # brooks 系列共享规则（Iron Law / 风险词表 / 报告模板）
├── brooks-review/               # PR 审查
├── brooks-audit/                # 架构审计
├── brooks-debt/                 # 技术债评估
├── brooks-test/                 # 测试质量审查
├── create-plan/                 # 正式方案交付（含 4 个嵌套子技能与脚本）
│   └── skills/{clarify,research,author,validate}-.../
├── document-pdf/                # PDF 创建/合并/拆分/表单
├── frontend-skill/              # 落地页与 UI 视觉
├── planning-with-files-zh/      # 三文件持久化任务规划
├── evaluation/ advanced-evaluation/
├── context-compression/ filesystem-context/ tool-design/
└── brainstorming/ writing-plans/ executing-plans/ ...（superpowers 开发纪律 12 个）
```

`create-plan` 的四个子技能是**嵌套**的，不单独注册为顶层技能，由 `create-plan` 路由进入；它们内部用 `../../shared/` 引用，不能拆平。

---

## 四、依赖（只有两个技能需要额外安装）

其余 27 个是纯 Markdown 指令，零依赖。

**`create-plan`**：需要 Python 3.9+ 与 Playwright/ReportLab 等库，用于出方案 PDF。

```bash
cd create-plan
python3 -m venv .runtime/python
./.runtime/python/bin/pip install -r scripts/requirements.txt -r scripts/requirements-v2.txt
npm install --prefix .runtime/mermaid @mermaid-js/mermaid-cli
./scripts/plan-run check_environment.py     # 期望 strict_failures=0
```

之后所有脚本都通过 `./scripts/plan-run <script.py>` 运行，它会把解释器和 mmdc 固定到该 venv。`bin/pdftoppm` 是 poppler 的替代实现（PDFium），本机有 poppler 时会自动优先用系统的。

**`document-pdf`**：需要 `pypdf`、`pdfplumber`、`reportlab`、`Pillow`；渲染页面另需 `pdftoppm`（poppler）或 `pypdfium2`。

---

## 五、怎么触发

两条路径，推荐第一条：

1. **直接说人话**。多数技能已写中文触发词，例如：
   - 「看下这个 PR」「这段代码有没有问题」→ `brooks-review`
   - 「审一下架构」「为什么会循环依赖」→ `brooks-audit`
   - 「技术债先还哪个」→ `brooks-debt`
   - 「测试一改就崩，帮我看看」→ `brooks-test`
   - 「做个客户方案，要出 PDF」→ `create-plan`
   - 「这个任务拆解一下，跨好几天」→ `planning-with-files-zh`
2. **点名调用**。宿主支持斜杠命令或 `$name` 语法时可以直接指定技能。

`brainstorming`、`writing-plans`、`test-driven-development` 三个已改成**点名才用**——它们原本声明「任何创作前都必须使用」，容易把简单任务拖成流程戏。

---

## 六、未包含的内容

| 项 | 原因 |
|---|---|
| `xunji-coach` | 含个人身体档案（体脂、目标、训练偏好），不适合分发 |
| `a-share-morning-brief` | 技能市场内容，需各自安装 |
| `document-docx/pptx/xlsx` | 与宿主内置办公能力重叠；如果你的宿主没有内置文档技能，可另从 `anthropics/skills` 取 |
| `.runtime/` | 640 MB 的 Python 运行时，按上文命令自行构建 |

---

## 七、已知限制

- `superpowers` 系列原本依赖插件在会话首条消息注入「先查技能再回答」的总纲。本包不含该注入机制，因此这 12 个技能**只在被点名或描述命中时生效**，不会自动常驻。
- `create-plan` 的四个子技能不单独出现在技能列表，只能经 `create-plan` 进入。
- 技能的 description 常驻上下文。装 29 个约 2000 token 固定开销；只装常用的 8–10 个更划算。

---

## 八、许可

本包内容来自多个开源仓库，许可以各自上游为准，详见 `ATTRIBUTION.md`。**二次分发前请自行确认各上游许可**——其中 `document-pdf` 与 `frontend-skill` 的许可条款见各自目录内的 `LICENSE.txt`。

本包相对上游的改动（描述重写、移除钩子、路径中性化）也记录在 `ATTRIBUTION.md`。
