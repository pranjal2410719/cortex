#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex adapter: Qwen Code (Alibaba Qwen)
set -euo pipefail

QWEN_BIN="${QWEN_BIN:-$(which qwen 2>/dev/null || echo "")}"
[[ -x "$QWEN_BIN" ]] || { echo "cortex/qwen-code: 'qwen' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$QWEN_BIN" "$@"
