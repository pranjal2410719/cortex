#!/usr/bin/env bash
# Cortex adapter: Kimi Code (Moonshot AI)
set -euo pipefail

KIMI_BIN="${KIMI_BIN:-$(which kimi 2>/dev/null || echo "")}"
[[ -x "$KIMI_BIN" ]] || { echo "cortex/kimi-code: 'kimi' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$KIMI_BIN" "$@"
