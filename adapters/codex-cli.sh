#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex adapter: codex-cli (openai codex CLI)
set -euo pipefail

CODEX_BIN="${CODEX_BIN:-$(which codex 2>/dev/null || echo "")}"
[[ -x "$CODEX_BIN" ]] || { echo "cortex/codex-cli: 'codex' not found in PATH" >&2; exit 127; }

args=()
[[ "${CORTEX_AUTO_APPROVE:-0}" == "1" ]] && args+=("--full-auto")

exec "$CODEX_BIN" "${args[@]}" "$@"
