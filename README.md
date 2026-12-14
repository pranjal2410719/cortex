<p align="center">
  <img src="./docs/cortex-logo.svg" alt="Cortex" width="180" />
  <br />
  <strong>Cortex</strong>
  <br />
  <em>A complete software engineering discipline &amp; skills framework for AI coding agents.</em>
</p>

<p align="center">
  <a href="https://cortex-seven-zeta.vercel.app/"><img src="https://img.shields.io/badge/Website-Live%20Docs-6C63FF?style=for-the-badge&logo=vercel&logoColor=white&labelColor=0d1117" alt="Live Website" /></a>
  <a href="https://github.com/pranjal2410719/cortex/releases"><img src="https://img.shields.io/github/v/release/pranjal2410719/cortex?style=for-the-badge&color=6C63FF&labelColor=0d1117" alt="Release" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-blue?style=for-the-badge&labelColor=0d1117" alt="AGPL-3.0 License" /></a>
  <img src="https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20WSL-blue?style=for-the-badge&labelColor=0d1117" alt="Platform" />
  <img src="https://img.shields.io/badge/agents-16%20supported-orange?style=for-the-badge&labelColor=0d1117" alt="16 Agents Supported" />
  <img src="https://img.shields.io/badge/skills-147%20unified-6C63FF?style=for-the-badge&labelColor=0d1117" alt="147 Unified Skills" />
</p>

---

**Cortex** is a complete software development methodology for your coding agents, built on top of a universal CLI wrapper, native harness plugins, persistent `.planning/` state, an AST knowledge graph, and minimal-diff engineering rules.

## Table of Contents

- [How It Works](#how-it-works)
- [Getting Started](#getting-started)
  - [Universal CLI (All 16 Tools)](#universal-cli-all-16-tools)
  - [Supported Agents](#supported-agents)
- [The Basic Workflow](#the-basic-workflow)
- [What's Inside](#whats-inside)
- [Environment Variables](#environment-variables)
- [Philosophy](#philosophy)
- [Contributing](#contributing)
- [Updating](#updating)
- [License](#license)

---

## How It Works

It starts from the moment you launch your coding agent. Instead of jumping straight into generating code, Cortex establishes clear engineering guardrails and context:

1. **Understand & Spec** — Clarifies intent, identifies every file, caller, and test affected, and captures a persistent spec in `.planning/`.
2. **Map Blast Radius** — Uses the Graphify Tree-Sitter AST knowledge graph (`devx graph`) so the agent knows real callers and dependencies instead of guessing.
3. **Plan Before Coding** — Breaks non-trivial work into small, verifiable steps that survive context resets.
4. **Minimal-Diff Implementation** — Applies the Ponytail decision ladder: reuse existing helpers, use stdlib/platform features, avoid speculative abstractions, and write the shortest working diff.
5. **Test & Root-Cause Fix** — Requires tests for non-trivial logic and root-cause fixes across all callers for bugs.
6. **Review & Verify** — Reviews against the spec and runs verification checks before declaring completion.

---

## Getting Started

### Universal CLI (All 16 Tools)

Install Cortex once and use it with any supported AI coding agent:

```bash
curl -fsSL https://raw.githubusercontent.com/pranjal2410719/cortex/master/install.sh | bash
```

Ensure `~/.local/bin` is in your `PATH`:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
```

Run Cortex from any project directory:

```bash
cd /path/to/your/project

# Auto-detect your installed AI coding tool
cortex "build me an auth system"

# Or target a specific tool explicitly
cortex --tool claude-code "refactor the payment module"
cortex --tool gemini-cli "add API rate limiting"
cortex --tool cursor "fix the recurring login bug"
```

### Supported Agents

Cortex works both as a universal CLI wrapper (`cortex --tool <name>`) and via native plugin/extension manifests included in this repository:

| Agent | CLI Usage | Native Manifest / Integration |
|---|---|---|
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

See [INSTALL.md](INSTALL.md) for manual installation and per-tool configuration details.

---

## The Basic Workflow

1. **Initialize** — Run `devx init` (optional) to scaffold `.planning/` specs and build the initial AST knowledge graph.
2. **Launch** — Run `cortex "<task>"` inside your project. Cortex validates your project root, injects `AGENTS.md` / `CLAUDE.md` / `.cursorrules` / `GEMINI.md` if absent, and launches your agent.
3. **Spec & Plan** — For non-trivial changes, the agent defines scope, checks callers/impact, and outlines a plan before editing files.
4. **Implement & Test** — Changes are kept minimal and focused, paired with targeted tests or self-checks.
5. **Review & Verify** — The agent reviews its own diff and verifies checks pass before reporting completion.

---

## What's Inside

### Core Engineering Rules (`core/RULES.md`)
Universal rules automatically injected into projects when no rules file exists:
- **Understand First** — Read requirements, trace callers, and verify scope before coding.
- **Smallest Complete Change** — Reuse existing code and stdlib; skip unasked abstractions.
- **Hard Boundaries** — Never compromise trust-boundary validation, data-loss error handling, security, or accessibility.
- **Verification Gate** — Confirm tests and checks pass before declaring completion.

### Companion CLI (`devx`)
```bash
devx doctor               # Run diagnostics across all Cortex components
devx init [path]          # Scaffold .planning/ specs and AST index
devx graph update         # Rebuild Tree-Sitter AST knowledge graph
devx graph query "..."    # Query codebase symbols and relationships
devx graph stats          # Inspect graph communities and god nodes
devx gsd status           # Check persistent phase progress
devx run "prompt"         # Refresh AST graph and launch Cortex
```

### Bundled Productivity Suite (`plugins/dev-boost/`)
- **GSD-Core** — Spec-driven phase planning, execution, and verification stored durably in `.planning/`.
- **Graphify MCP** — Persistent Tree-Sitter AST knowledge graph server.
- **Ponytail Discipline** — Minimal-diff coding rules and review workflows.
- **Safety Guardrails** — Refuses broad roots (`/`, `/home`, `$HOME`), enforces project-root confinement, and supports sandboxed execution.

### Repository Layout

```
cortex/
├── cortex                  # Universal entry point (auto-detection, safety, dispatch)
├── install.sh              # One-command installer
├── adapters/               # Thin per-tool adapters (16 agents)
├── core/RULES.md           # Universal engineering discipline rules
├── devx/                   # Companion CLI (devx / agy-ext)
├── plugins/dev-boost/      # GSD-Core, Ponytail, Graphify MCP & skills
├── bin/                    # Utility scripts (auto-approve)
├── portal/                 # Offline interactive developer guide
├── tests/                  # Automated test suite
└── docs/                   # Assets & documentation
```

---

## Environment Variables

| Variable | Default | Description |
|---|---|---|
| `CORTEX_TOOL` | auto-detect | Pin a specific agent (`claude-code`, `cursor`, etc.) |
| `CORTEX_PROJECT_ROOT` | `$PWD` | Override project root boundary |
| `CORTEX_AUTO_APPROVE` | `0` | Pass auto-approve flags to tools that support them |
| `CORTEX_NO_RULES` | `0` | Skip automatic rule injection |
| `CORTEX_NO_SAFETY` | `0` | Disable project-root safety checks (not recommended) |
| `CORTEX_NO_BOOTSTRAP` | `0` | Skip first-run plugin bootstrap |

---

## Philosophy

- **Spec over guesswork** — Understand scope and callers before writing code.
- **Minimal diff** — The best code is code never written; deletion beats addition.
- **Persistent state** — Plans and decisions belong on disk (`.planning/`), not lost in context resets.
- **Evidence over claims** — Verify tests and behavior before declaring completion.

---

## Contributing

Contributions are welcome — especially new tool adapters, rule improvements, and test coverage. See [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

Run the test suite before submitting a PR:

```bash
bash tests/run-tests.sh
```

---

## Updating

Update Cortex to the latest version by pulling and re-running the installer:

```bash
cd ~/.cortex && git pull && ./install.sh
```

---

## License

GNU Affero General Public License v3.0 (`AGPL-3.0-or-later`) — Copyright © 2024–2026 [pranjal2410719](https://github.com/pranjal2410719).  
See [LICENSE](LICENSE) and [NOTICE](NOTICE) for full attribution and source-disclosure requirements.

