#!/usr/bin/env bash
# 启动 Claude Code，并把本工作区的提示词注入系统提示词。
#
# 用法：
#   ./start.sh                 # 交互式会话，启动后自动执行 AGENT_GUID §0
#   ./start.sh "帮我看看进度"   # 带初始提问启动
#
# 在任意目录执行均可：脚本自动定位自身所在目录作为工作区根目录。

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BOOTSTRAP="$ROOT/_bootstrap.md"
GUID="$ROOT/AGENT_GUID.md"

for f in "$BOOTSTRAP" "$GUID"; do
    if [ ! -f "$f" ]; then
        echo "缺少提示词文件: $f" >&2
        exit 1
    fi
done

if ! command -v claude >/dev/null 2>&1; then
    echo "找不到 claude 命令，请先安装 Claude Code" >&2
    exit 1
fi

# 切到工作区根目录，Claude Code 才能自动发现 CLAUDE.md -> @AGENT_GUID.md
cd "$ROOT"

# --append-system-prompt-file：把引导语追加进默认系统提示词（保留 Claude Code 自身工具说明）
# 其余参数原样透传，作为会话的初始提问
exec claude --append-system-prompt-file "$BOOTSTRAP" "$@"
