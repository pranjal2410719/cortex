#!/usr/bin/env bash
# Cortex adapter: codex-cli (openai codex CLI)
set -euo pipefail

CODEX_BIN="${CODEX_BIN:-$(which codex 2>/dev/null || echo "")}"
[[ -x "$CODEX_BIN" ]] || { echo "cortex/codex-cli: 'codex' not found in PATH" >&2; exit 127; }

args=()
[[ "${CORTEX_AUTO_APPROVE:-0}" == "1" ]] && args+=("--full-auto")

exec "$CODEX_BIN" "${args[@]}" "$@"
