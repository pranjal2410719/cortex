#!/usr/bin/env bash
# Cortex adapter: factory-droid (Factory Droid CLI)
set -euo pipefail

DROID_BIN="${DROID_BIN:-$(which droid 2>/dev/null || echo "")}"
[[ -x "$DROID_BIN" ]] || { echo "cortex/factory-droid: 'droid' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$DROID_BIN" "$@"
