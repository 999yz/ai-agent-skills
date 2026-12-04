#!/usr/bin/env bash
# 把本包的技能复制到某个 agent 宿主的技能目录。
# 用法: ./install.sh [目标目录]   默认 ~/.workbuddy/skills
set -euo pipefail

TARGET="${1:-$HOME/.workbuddy/skills}"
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
