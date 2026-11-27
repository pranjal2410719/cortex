#!/usr/bin/env bash
# Cortex adapter: claude-code (claude)
# Wraps Claude Code CLI with Cortex engineering discipline
set -euo pipefail

CLAUDE_BIN="${CLAUDE_BIN:-$(which claude 2>/dev/null || echo "")}"
[[ -x "$CLAUDE_BIN" ]] || { echo "cortex/claude-code: 'claude' not found in PATH" >&2; exit 127; }

# Build args
args=()
[[ "${CORTEX_AUTO_APPROVE:-0}" == "1" ]] && args+=("--dangerously-skip-permissions")

# Inject Cortex rules as CLAUDE.md if not already present
if [[ ! -f "CLAUDE.md" && ! -f "AGENTS.md" ]]; then
  CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" CLAUDE.md
fi

exec "$CLAUDE_BIN" "${args[@]}" "$@"
