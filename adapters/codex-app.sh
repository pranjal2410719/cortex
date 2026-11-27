#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex adapter: codex-app (OpenAI Codex App)
set -euo pipefail
# Codex App runs as a GUI; cortex injects rules into the project root
CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
  echo "[cortex] Injected AGENTS.md for Codex App"
fi
echo "[cortex] Codex App: open this directory in the Codex App to use Cortex rules."
exec "${CODEX_APP_BIN:-codex}" "$@" 2>/dev/null || echo "Open Codex App manually and point it to: $PWD"
