#!/usr/bin/env bash
# Cortex adapter: cursor
set -euo pipefail

CURSOR_BIN="${CURSOR_BIN:-$(which cursor 2>/dev/null || echo "")}"
[[ -x "$CURSOR_BIN" ]] || { echo "cortex/cursor: 'cursor' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"

# Cursor uses .cursorrules
if [[ ! -f ".cursorrules" && ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" .cursorrules
  echo "[cortex] Injected .cursorrules for Cursor"
fi

exec "$CURSOR_BIN" "$@"
