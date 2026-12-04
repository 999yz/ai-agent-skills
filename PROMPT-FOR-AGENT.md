# 给智能体的一页说明（复制即用）

把这个文件的内容直接发给智能体，它就知道该做什么。不需要你懂 git 或命令行。

---

## 1. 首次安装

> 从 git 仓库安装一套 agent 技能包：
>
> ```
> git clone <仓库地址> /tmp/ai-agent-skills
> /tmp/ai-agent-skills/install.sh
> ```
>
> 说明：
> - 默认装到 `~/.workbuddy/skills`；如果我用的是 Codex，装到 `~/.codex/skills`；Claude Code 则装到 `~/.claude/skills`。
> - Windows 上用 `install.ps1`。
> - 装完请列出装了哪些技能、哪些需要额外依赖，并提醒我新建会话。
> - clone 失败时（私有仓库 / 无网络权限），把报错原文发给我，不要自己换方案。

## 2. 只装其中几个

> 我只想要这几个技能：`brooks-review`、`brooks-audit`、`create-plan`、`planning-with-files-zh`。
> 请只把这些目录（`create-plan` 要连同它内部的 `skills/` 和 `scripts/`）复制到技能目录，别的不装。
> 注意 `brooks-*` 依赖同级的 `_shared/` 目录，必须一起复制。

## 3. 验证装好了没

> 你现在能列出哪些技能？请把 `brooks-review`、`create-plan` 及其四个子技能、`planning-with-files-zh` 是否在列告诉我。

（当前会话看不到新装的技能，需要新建会话后再问。）

## 4. 更新

> 更新技能包：`git -C /tmp/ai-agent-skills pull`，然后重跑 `install.sh`。
> 同名技能会被跳过、不覆盖我改过的文件；如果有新增技能请告诉我是哪些。

---

## 常见问题

| 现象 | 原因 | 处理 |
|---|---|---|
| `git: command not found` | 机器没装 git | 让对方网页下载 zip，或先装 git |
| clone 卡在认证 | 私有仓库 | 用浏览器登录后重试，或改用带 token 的 https 地址（别贴进对话） |
| 装完问它“有哪些技能”仍然没有 | 技能列表在会话开始时加载 | 新建一个会话 |
| `brooks-*` 报找不到 `_shared` | 只复制了单个技能目录 | 把 `_shared/` 一起复制到同级 |
| `create-plan` 出 PDF 报缺库 | 没装 Python 依赖 | 让智能体按 `create-plan/README` 或主 README「四、依赖」构建 `.runtime` |
| 装了太多，回答变慢 | 技能描述常驻上下文 | 只留常用的 8–10 个，其余移出技能目录 |
