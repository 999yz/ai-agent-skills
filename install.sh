#!/usr/bin/env bash
# 把本包的技能复制到某个 agent 宿主的技能目录。
# 用法: ./install.sh [目标目录]
set -euo pipefail

if [ "$#" -gt 1 ]; then
  echo "用法: ./install.sh [目标目录]" >&2
  exit 2
fi

TARGET="${1:-}"
if [ -z "$TARGET" ]; then
  host="${AGENT_SKILLS_HOST:-}"
  if [ -z "$host" ]; then
    codex="${CODEX_THREAD_ID:-}${CODEX_SESSION_ID:-}${CODEX_HOME:-}"
    claude="${CLAUDECODE:-}${CLAUDE_CODE_ENTRYPOINT:-}"
    workbuddy="${WORKBUDDY_SESSION_ID:-}${WORKBUDDY_HOME:-}"
    case ":${PATH:-}:" in
      */.workbuddy/binaries/*) workbuddy=1 ;;
    esac
    case "${codex:+1}${claude:+2}${workbuddy:+3}" in
      1) host=codex ;;
      2) host=claude ;;
      3) host=workbuddy ;;
      *)
        echo "无法唯一识别当前宿主。请传入目标目录，或设置 AGENT_SKILLS_HOST=codex、claude 或 workbuddy。" >&2
        exit 2
        ;;
    esac
  fi
  case "$host" in
    codex) TARGET="${CODEX_HOME:-$HOME/.codex}/skills" ;;
    claude) TARGET="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ;;
    workbuddy) TARGET="${WORKBUDDY_HOME:-$HOME/.workbuddy}/skills" ;;
    *)
      echo "不支持的 AGENT_SKILLS_HOST: $host。请使用 codex、claude、workbuddy 或传入目标目录。" >&2
      exit 2
      ;;
  esac
fi
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [ ! -d "$SRC" ]; then
  echo "找不到 skills/ 目录，请在解压后的包根目录运行本脚本" >&2
  exit 1
fi

mkdir -p "$TARGET"
echo "从: $SRC"
echo "到: $TARGET"
echo

installed=0
skipped=0
for dir in "$SRC"/*/; do
  name="$(basename "$dir")"
  if [ -e "$TARGET/$name" ]; then
    echo "  跳过 $name（目标已存在，未覆盖）"
    skipped=$((skipped + 1))
    continue
  fi
  cp -R "$dir" "$TARGET/$name"
  installed=$((installed + 1))
done

echo
echo "已安装 $installed 个，跳过 $skipped 个。"
echo

if [ ! -d "$TARGET/_shared" ] && [ ! -e "$SRC/_shared" ]; then
  echo "警告: 缺少 _shared/，brooks 系列会引用断链" >&2
fi

cat <<'TIP'

后续步骤
1. 重启或新建会话，让宿主重新扫描技能目录。
2. create-plan 若要出 PDF，先进该目录按 README「四、依赖」构建 .runtime。
3. 不要一次全装：技能的 description 会常驻上下文，只保留常用的 8-10 个更划算。
TIP
