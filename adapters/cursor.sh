#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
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
