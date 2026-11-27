#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Copyright (c) 2024-2026 pranjal2410719 (https://github.com/pranjal2410719/cortex)
# Cortex test suite — verifies syntax, CLI flags, safety guardrails, and manifests
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
PASS=0
FAIL=0

assert_ok() {
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    printf "  \033[0;32m✔\033[0m %s\n" "$desc"
    PASS=$((PASS + 1))
  else
    printf "  \033[0;31m✘\033[0m %s\n" "$desc"
    FAIL=$((FAIL + 1))
  fi
}

assert_fail() {
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    printf "  \033[0;31m✘\033[0m %s (expected failure, got 0)\n" "$desc"
    FAIL=$((FAIL + 1))
  else
    printf "  \033[0;32m✔\033[0m %s\n" "$desc"
    PASS=$((PASS + 1))
  fi
}

echo "Running Cortex test suite..."

# 1. Syntax checks
assert_ok "bash -n cortex" bash -n "$ROOT_DIR/cortex"
assert_ok "bash -n install.sh" bash -n "$ROOT_DIR/install.sh"
assert_ok "bash -n agy-auto" bash -n "$ROOT_DIR/agy-auto"
for adapter in "$ROOT_DIR"/adapters/*.sh; do
  assert_ok "bash -n adapters/$(basename "$adapter")" bash -n "$adapter"
done

# 2. CLI flags
chmod +x "$ROOT_DIR/cortex" "$ROOT_DIR"/adapters/*.sh
assert_ok "cortex --version" "$ROOT_DIR/cortex" --version
assert_ok "cortex --help" "$ROOT_DIR/cortex" --help
assert_ok "cortex --list-tools" "$ROOT_DIR/cortex" --list-tools
assert_fail "cortex --tool invalid-tool fails" "$ROOT_DIR/cortex" --tool definitely-not-a-tool

# 3. Safety guardrail: refuse $HOME
assert_fail "refuses \$HOME as project root" bash -c "cd \"\$HOME\" && \"$ROOT_DIR/cortex\" --tool claude-code"

# 4. JSON manifest validation
if command -v python3 >/dev/null 2>&1; then
  for json_file in \
    "$ROOT_DIR/package.json" \
    "$ROOT_DIR/gemini-extension.json" \
    "$ROOT_DIR/.claude-plugin/plugin.json" \
    "$ROOT_DIR/.antigravity-plugin/plugin.json" \
    "$ROOT_DIR/.codex-plugin/plugin.json" \
    "$ROOT_DIR/.cursor-plugin/plugin.json" \
    "$ROOT_DIR/.devin-plugin/plugin.json" \
    "$ROOT_DIR/.hermes-plugin/plugin.json" \
    "$ROOT_DIR/.kimi-plugin/plugin.json" \
    "$ROOT_DIR/.muse-plugin/plugin.json"; do
    assert_ok "valid JSON: ${json_file#$ROOT_DIR/}" python3 -m json.tool "$json_file"
  done
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"
[[ "$FAIL" -eq 0 ]]
