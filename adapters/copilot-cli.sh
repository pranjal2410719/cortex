#!/usr/bin/env bash
# Cortex adapter: GitHub Copilot CLI (gh copilot)
set -euo pipefail

GH_BIN="${GH_BIN:-$(which gh 2>/dev/null || echo "")}"
[[ -x "$GH_BIN" ]] || { echo "cortex/copilot-cli: 'gh' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$GH_BIN" copilot "$@"
