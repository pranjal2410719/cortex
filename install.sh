#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex — Universal AI Coding Agent Wrapper
# One-command installer
# Usage: ./install.sh [--quiet] [--no-devx] [--no-boost]
set -euo pipefail

QUIET=0
NO_DEVX=0
NO_BOOST=0
for arg in "$@"; do
  case "$arg" in
    --quiet)   QUIET=1 ;;
    --no-devx) NO_DEVX=1 ;;
    --no-boost) NO_BOOST=1 ;;
  esac
done

log() { [[ "$QUIET" -eq 0 ]] && printf '  %s\n' "$*" || true; }
ok()  { [[ "$QUIET" -eq 0 ]] && printf '\033[0;32m✔\033[0m %s\n' "$*" || true; }
hdr() { [[ "$QUIET" -eq 0 ]] && printf '\n\033[1m%s\033[0m\n' "$*" || true; }

SCRIPT_DIR="$(cd "$(dirname "$(realpath "$0")")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
PLUGIN_DIR="${HOME}/.gemini/config/plugins/dev-boost"
VENV_DIR="${PLUGIN_DIR}/venv"

mkdir -p "$BIN_DIR" "$PLUGIN_DIR"

hdr "Cortex v2.0.0 — Installer"

# ── 1. cortex universal binary ────────────────────────────────────────────────
chmod +x "$SCRIPT_DIR/cortex"
ln -sf "$SCRIPT_DIR/cortex" "$BIN_DIR/cortex"
ok "Linked cortex → $BIN_DIR/cortex"

# ── 2. Make all adapters executable ──────────────────────────────────────────
chmod +x "$SCRIPT_DIR/adapters/"*.sh
ok "Made all adapters executable"

# ── 3. agy-auto (backward compat) ────────────────────────────────────────────
if [[ -f "$SCRIPT_DIR/agy-auto" ]]; then
  chmod +x "$SCRIPT_DIR/agy-auto"
  ln -sf "$SCRIPT_DIR/agy-auto" "$BIN_DIR/agy-auto"
  ok "Linked agy-auto (backward compat)"
fi

# ── 4. auto-approve shortcut ─────────────────────────────────────────────────
if [[ -f "$SCRIPT_DIR/bin/auto-approve" ]]; then
  chmod +x "$SCRIPT_DIR/bin/auto-approve"
  ln -sf "$SCRIPT_DIR/bin/auto-approve" "$BIN_DIR/auto-approve"
  ok "Linked auto-approve"
fi

# ── 5. devx CLI ──────────────────────────────────────────────────────────────
if [[ "$NO_DEVX" -eq 0 && -f "$SCRIPT_DIR/devx/bin/devx" ]]; then
  chmod +x "$SCRIPT_DIR/devx/bin/devx"
  ln -sf "$SCRIPT_DIR/devx/bin/devx" "$BIN_DIR/devx"
  ln -sf "$SCRIPT_DIR/devx/bin/devx" "$BIN_DIR/agy-ext"
  ok "Linked devx and agy-ext"
fi

# ── 6. dev-boost plugin (Ponytail + GSD + Graphify + /boost) ─────────────────
if [[ "$NO_BOOST" -eq 0 && -d "$SCRIPT_DIR/plugins/dev-boost" ]]; then
  for item in assets bin plugin.json rules skills; do
    if [[ -e "$SCRIPT_DIR/plugins/dev-boost/$item" ]]; then
      rm -rf "${PLUGIN_DIR:?}/$item"
      cp -a "$SCRIPT_DIR/plugins/dev-boost/$item" "$PLUGIN_DIR/$item"
    fi
  done
  ok "Installed dev-boost plugin (Ponytail + GSD + /boost)"
fi

# ── 7. Graphify Python venv ──────────────────────────────────────────────────
if [[ ! -x "$VENV_DIR/bin/graphify" ]] && command -v python3 &>/dev/null; then
  log "Creating Graphify venv in $VENV_DIR..."
  python3 -m venv "$VENV_DIR"
  "$VENV_DIR/bin/pip" install --quiet --upgrade pip
  "$VENV_DIR/bin/pip" install --quiet graphifyy
  ok "Installed Graphify AST knowledge graph"
fi
if [[ -x "$VENV_DIR/bin/graphify" ]]; then
  ln -sf "$VENV_DIR/bin/graphify" "$BIN_DIR/graphify"
fi

# ── 8. MCP config ────────────────────────────────────────────────────────────
if [[ -d "$PLUGIN_DIR" ]]; then
cat > "$PLUGIN_DIR/mcp_config.json" <<EOF
{
  "mcpServers": {
    "dev-boost_graphify": {
      "command": "${HOME}/.gemini/config/plugins/dev-boost/venv/bin/graphify",
      "args": ["mcp", "--graph-dir", "{project_root}/graphify-out"],
      "env": {}
    }
  }
}
EOF
  ok "Generated mcp_config.json"
fi

# ── 9. PATH check ────────────────────────────────────────────────────────────
if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
  log ""
  log "⚠  Add ~/.local/bin to PATH:"
  log "   echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc && source ~/.bashrc"
fi

hdr "Done! Cortex is installed."
[[ "$QUIET" -eq 0 ]] && cat <<EOF

  Quick start:
    cortex --detect          # auto-detect your AI tool
    cortex --list-tools      # see all supported tools
    cortex "build me X"      # run with auto-detected tool
    cortex --tool claude-code "build me X"
    devx doctor              # run system diagnostics

  Docs: https://github.com/pranjal2410719/cortex
EOF
