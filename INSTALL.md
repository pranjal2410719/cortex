# Installing Cortex

Cortex supports two installation modes:
1. **Universal CLI Wrapper (`cortex`)** — wraps all 16 tools with a single command + safety guardrails + rule injection.
2. **Native Plugin / Extension** — install directly inside your favorite AI coding harness.

---

## 1. Universal CLI Installation (Recommended)

```bash
git clone https://github.com/pranjal2410719/cortex.git ~/.cortex
cd ~/.cortex
./install.sh
```

Add `~/.local/bin` to your `PATH` if not already present:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
```

Verify installation:

```bash
cortex --version
cortex --list-tools
cortex --detect
devx doctor
```

---

## 2. Per-Tool Native & Wrapper Usage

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

## 3. Flags & Environment Variables

- `CORTEX_TOOL=<name>`: Pin a default tool
- `CORTEX_PROJECT_ROOT=<path>`: Override project root
- `CORTEX_AUTO_APPROVE=1`: Enable auto-approve mode for supported tools
- `CORTEX_NO_RULES=1`: Skip auto-injecting `AGENTS.md` / `CLAUDE.md` / `.cursorrules`
- `CORTEX_NO_SAFETY=1`: Skip directory confinement checks (not recommended)
