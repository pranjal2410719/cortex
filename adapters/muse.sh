#!/usr/bin/env bash
# Cortex adapter: Muse (AI coding agent)
set -euo pipefail

MUSE_BIN="${MUSE_BIN:-$(which muse 2>/dev/null || echo "")}"
[[ -x "$MUSE_BIN" ]] || { echo "cortex/muse: 'muse' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$MUSE_BIN" "$@"
