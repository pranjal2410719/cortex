#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex adapter: antigravity (agy)
# Wraps Antigravity CLI — extended from the original agy-auto with Cortex branding
set -euo pipefail

AGY_BIN="${AGY_BIN:-$(which agy 2>/dev/null || echo "")}"
[[ -x "$AGY_BIN" ]] || { echo "cortex/antigravity: 'agy' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"

# Auto-bootstrap dev-boost if not installed
if [[ "${CORTEX_NO_BOOTSTRAP:-0}" != "1" ]]; then
  PLUGIN_BASE="${HOME}/.gemini/config/plugins/dev-boost"
  if [[ -x "$CORTEX_DIR/install.sh" ]] && {
    [[ ! -f "$PLUGIN_BASE/plugin.json" ]] ||
    [[ ! -f "$PLUGIN_BASE/skills/boost/SKILL.md" ]];
  }; then
    "$CORTEX_DIR/install.sh" --quiet
  fi
fi

args=()
[[ "${CORTEX_AUTO_APPROVE:-0}" == "1" ]] && args+=("--auto-approve")

exec "$AGY_BIN" --sandbox --add-dir "${CORTEX_PROJECT_ROOT:-$PWD}" "${args[@]}" "$@"
