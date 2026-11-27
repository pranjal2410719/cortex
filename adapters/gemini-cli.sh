#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex adapter: gemini-cli (Google Gemini CLI)
set -euo pipefail

GEMINI_BIN="${GEMINI_BIN:-$(which gemini 2>/dev/null || echo "")}"
[[ -x "$GEMINI_BIN" ]] || { echo "cortex/gemini-cli: 'gemini' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "GEMINI.md" && ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" GEMINI.md
fi

args=()
[[ "${CORTEX_AUTO_APPROVE:-0}" == "1" ]] && args+=("-y")

exec "$GEMINI_BIN" "${args[@]}" "$@"
