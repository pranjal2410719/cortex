# Contributing to Cortex

Thank you for considering a contribution to Cortex!

## Adding a New Tool Adapter

The fastest way to contribute: add support for a new AI coding tool.

### Steps

1. **Create the adapter** in `adapters/<tool-name>.sh`:

```bash
#!/usr/bin/env bash
# Cortex adapter: <tool-name>
set -euo pipefail

TOOL_BIN="${TOOL_BIN:-$(which <binary> 2>/dev/null || echo "")}"
[[ -x "$TOOL_BIN" ]] || { echo "cortex/<tool-name>: '<binary>' not found in PATH" >&2; exit 127; }

CORTEX_DIR="$(cd "$(dirname "$(realpath "$0")")/.." && pwd)"
if [[ ! -f "AGENTS.md" ]]; then
  [[ -f "$CORTEX_DIR/core/RULES.md" ]] && cp "$CORTEX_DIR/core/RULES.md" AGENTS.md
fi

exec "$TOOL_BIN" "$@"
```

2. **Register it** in the `cortex` binary's `TOOL_REGISTRY`:

```bash
["<tool-name>"]="<binary-to-detect>:<adapter-file>.sh"
```

3. **Make it executable**: `chmod +x adapters/<tool-name>.sh`

4. **Test it**: `bash -n adapters/<tool-name>.sh`

5. **Update README.md** supported tools table.

6. **Open a PR** with the tool name in the title: `feat: add <tool-name> adapter`

## Improving Engineering Rules

Edit `core/RULES.md`. Keep it:
- **Actionable**: every rule should change agent behavior
- **Concise**: no philosophy, only practice
- **Universal**: must work for all 16 tools

## Code Style

- Bash: `set -euo pipefail` in every script
- Variables: quoted, `"${VAR:-default}"` pattern
- Errors to stderr: `echo "... " >&2; exit N`
- No external dependencies beyond standard POSIX tools

## Commit Messages

```
feat: add <tool> adapter
fix: <tool> adapter binary detection
docs: update supported tools table
chore: bump version to X.Y.Z
```

## License

By contributing, you agree your contribution is licensed under the GNU Affero General Public License v3.0 (`AGPL-3.0-or-later`).
