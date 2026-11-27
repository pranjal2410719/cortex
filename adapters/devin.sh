#!/usr/bin/env bash
# Cortex adapter: devin CLI
set -euo pipefail

DEVIN_BIN="${DEVIN_BIN:-$(which devin 2>/dev/null || echo "")}"
[[ -x "$DEVIN_BIN" ]] || { echo "cortex/devin: 'devin' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$DEVIN_BIN" "$@"
