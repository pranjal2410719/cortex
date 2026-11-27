#!/usr/bin/env bash
# Cortex adapter: Hermes Agent
set -euo pipefail

HERMES_BIN="${HERMES_BIN:-$(which hermes 2>/dev/null || echo "")}"
[[ -x "$HERMES_BIN" ]] || { echo "cortex/hermes-agent: 'hermes' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$HERMES_BIN" "$@"
