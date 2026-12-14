# Installing & Setting Up Cortex

Cortex is a universal engineering discipline wrapper, 147-skill super-pack, and persistent `.planning/` + AST knowledge graph (`devx`) suite for **16+ AI coding agents**.

It supports two installation modes:
1. **Universal CLI Wrapper (`cortex`)** — wraps all 16 tools with a single command, safety guardrails, and automatic rule injection.
2. **Native Plugin / Extension** — install directly inside your favorite AI coding harness.

---

## 1. Quick Install (Recommended)

Run the one-line installer on Linux, macOS, or WSL:

```bash
curl -fsSL https://raw.githubusercontent.com/pranjal2410719/cortex/master/install.sh | bash
```

Ensure `~/.local/bin` is in your `PATH`:

```bash
# Bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc

# Zsh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc
```

---

## 2. Manual Clone & Install

```bash
git clone https://github.com/pranjal2410719/cortex.git ~/.cortex
cd ~/.cortex
./install.sh
```

---

## 3. Verify Installation

```bash
cortex --version
cortex --list-tools
cortex --detect
devx doctor
```

---

## 4. First-Time Project Setup

Inside any repository you want to work on:

```bash
cd /path/to/your/project

# Optional: initialize .planning/ specs and build the Tree-Sitter AST graph
devx init

# Auto-detect your installed AI coding agent and launch with Cortex rules
cortex "build me an auth system"

# Or target a specific tool explicitly
cortex --tool claude-code "refactor the payment module"
```

---

## 5. Per-Tool Native & Wrapper Usage

| Tool | Wrapper Command | Native Manifest Included |
|------|----------------|--------------------------|
| **Claude Code** | `cortex --tool claude-code` | `.claude-plugin/plugin.json` |
| **Antigravity** | `cortex --tool antigravity` | `.antigravity-plugin/plugin.json` |
| **Codex App** | `cortex --tool codex-app` | `.codex-plugin/plugin.json` |
| **Codex CLI** | `cortex --tool codex-cli` | `.codex-plugin/plugin.json` |
| **Cursor** | `cortex --tool cursor` | `.cursor-plugin/plugin.json` |
| **Devin CLI** | `cortex --tool devin` | `.devin-plugin/plugin.json` |
| **Factory Droid** | `cortex --tool factory-droid` | `adapters/factory-droid.sh` |
| **Gemini CLI** | `cortex --tool gemini-cli` | `gemini-extension.json` |
| **GitHub Copilot CLI** | `cortex --tool copilot-cli` | `adapters/copilot-cli.sh` |
| **Grok Build CLI** | `cortex --tool grok-build` | `adapters/grok-build.sh` |
| **Kimi Code** | `cortex --tool kimi-code` | `.kimi-plugin/plugin.json` |
| **OpenCode** | `cortex --tool opencode` | `.opencode/INSTALL.md` |
| **Pi** | `cortex --tool pi` | `.pi/extensions/cortex.js` |
| **Qwen Code** | `cortex --tool qwen-code` | `adapters/qwen-code.sh` |
| **Hermes Agent** | `cortex --tool hermes-agent` | `.hermes-plugin/plugin.json` |
| **Muse** | `cortex --tool muse` | `.muse-plugin/plugin.json` |

---

## 6. Flags & Environment Variables

- `CORTEX_TOOL=<name>`: Pin a default tool (e.g., `claude-code`, `cursor`, `gemini-cli`)
- `CORTEX_PROJECT_ROOT=<path>`: Override project root boundary
- `CORTEX_AUTO_APPROVE=1`: Enable auto-approve mode for supported tools
- `CORTEX_NO_RULES=1`: Skip auto-injecting `AGENTS.md` / `CLAUDE.md` / `.cursorrules`
- `CORTEX_NO_SAFETY=1`: Skip directory confinement checks (not recommended)
- `CORTEX_NO_BOOTSTRAP=1`: Skip first-run plugin bootstrap

---

## 7. Updating

```bash
cd ~/.cortex && git pull && ./install.sh
```

---

## 8. Troubleshooting

- **`cortex: command not found`**: Add `export PATH="$HOME/.local/bin:$PATH"` to `~/.bashrc` or `~/.zshrc` and reload your shell.
- **No agent detected**: Run `cortex --list-tools` and install at least one supported AI coding CLI, or pass `--tool <name>`.
- **Diagnostics**: Run `devx doctor` to check symlinks, skills, and plugin paths.
