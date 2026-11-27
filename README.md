<p align="center">
  <img src="./docs/cortex-logo.svg" alt="Cortex" width="180" />
  <br />
  <strong>cortex</strong>
  <br />
  <em>Engineering discipline for every AI coding agent.</em>
</p>

<p align="center">
  <a href="https://github.com/pranjal2410719/cortex/releases"><img src="https://img.shields.io/github/v/release/pranjal2410719/cortex?style=for-the-badge&color=6C63FF&labelColor=0d1117" alt="Version" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge&labelColor=0d1117" alt="MIT License" /></a>
  <img src="https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20WSL-blue?style=for-the-badge&labelColor=0d1117" alt="Platform" />
  <img src="https://img.shields.io/badge/tools-16%20supported-orange?style=for-the-badge&labelColor=0d1117" alt="16 tools" />
</p>

---

> **Cortex wraps any AI coding tool with a structured engineering brain.**
> Stop watching your AI hallucinate completion. Start shipping reliable code.

---

## What is Cortex?

Most AI coding agents share the same flaw: **they write code before they think.**

You ask for a feature → the AI immediately generates code → bugs appear → it patches → more bugs → messy codebase.

**Cortex fixes this.** It sits in front of any AI coding tool and enforces a disciplined engineering process — spec, plan, implement, test, review, verify — before it declares anything done.

It doesn't make your AI smarter. It makes it **work like a senior engineer.**

```
You → cortex → [your AI tool] → disciplined code
```

---

## Supported Tools

Cortex works with **16 AI coding tools** out of the box:

| Tool | Adapter | Auto-detect |
|------|---------|-------------|
| **Claude Code** | `claude` | ✅ |
| **Antigravity** | `agy` | ✅ |
| **Codex App** | `codex` | ✅ |
| **Codex CLI** | `codex` | ✅ |
| **Cursor** | `cursor` | ✅ |
| **Devin CLI** | `devin` | ✅ |
| **Factory Droid** | `droid` | ✅ |
| **Gemini CLI** | `gemini` | ✅ |
| **GitHub Copilot CLI** | `gh copilot` | ✅ |
| **Grok Build CLI** | `grok` | ✅ |
| **Kimi Code** | `kimi` | ✅ |
| **OpenCode** | `opencode` | ✅ |
| **Pi** | `pi` | ✅ |
| **Qwen Code** | `qwen` | ✅ |
| **Hermes Agent** | `hermes` | ✅ |
| **Muse** | `muse` | ✅ |

---

## Quick Start

```bash
# 1. Install (one command)
curl -fsSL https://raw.githubusercontent.com/pranjal2410719/cortex/master/install.sh | bash

# 2. Auto-detect your tool and run
cd /your/project
cortex "build me an auth system"

# 3. Or specify a tool explicitly
cortex --tool claude-code "refactor the payment module"
cortex --tool gemini-cli "add API rate limiting"
cortex --tool cursor "fix the recurring login bug"
```

That's it. Cortex detects which AI tool you have installed and wraps it automatically.

---

## What Cortex Gives Every Tool

Regardless of which AI tool you use, Cortex enforces the same engineering process:

```
1. Understand   → Read the task. Identify every file, caller, test the change touches.
2. Plan         → For non-trivial tasks: write a plan before writing code.
3. Implement    → Smallest complete change. No unasked abstractions.
4. Test         → New logic needs at least one test. Bug fix: fix root cause, not symptom.
5. Review       → Read your own code as a reviewer would.
6. Verify       → Run tests. Confirm it works. Then declare done.
```

This gets injected as:
- `AGENTS.md` — for Claude Code, Antigravity, Devin, Codex
- `CLAUDE.md` — for Claude Code specifically
- `.cursorrules` — for Cursor
- `GEMINI.md` — for Gemini CLI

---

## Why Not Just Use Superpowers?

| Feature | Superpowers | **Cortex** |
|---------|-------------|------------|
| Structured workflow | ✅ | ✅ |
| Multi-tool support | ❌ (Claude only) | ✅ **16 tools** |
| Persistent planning state | ❌ | ✅ `.planning/` survives context resets |
| AST knowledge graph | ❌ | ✅ Graphify (tree-sitter, MCP) |
| Minimal-diff discipline | ❌ | ✅ Ponytail decision ladder |
| Safety guardrails | ❌ | ✅ Project root confinement |
| Auto-detect tool | ❌ | ✅ |
| Companion CLI | ❌ | ✅ `devx` |
| Cross-session memory | ❌ | ✅ GSD threads |
| Spec-first gate | ❌ | ✅ SPEC.md before PLAN.md |
| Open source (MIT) | ✅ | ✅ |

---

## Full Feature Set

### 🧠 Core: Engineering Discipline Layer
Injected into every project — works at the prompt/rules level for any tool:
- **Spec before code**: Forces understanding and planning before implementation
- **Ponytail minimal-diff**: Smallest working change wins. Deletion beats addition.
- **Root cause discipline**: Bug fix? Grep every caller, fix once in shared code.
- **Verification gate**: Does not declare completion until tests pass.

### 📊 Graphify: AST Knowledge Graph
Built on tree-sitter. Persistent. MCP-connected.
```bash
devx graph update    # index your codebase
devx graph query "Where is auth handled?"
devx graph stats     # community detection, god nodes, blast radius
```

### 📋 GSD: Spec-Driven Delivery
Durable planning that survives context resets.
```bash
devx gsd status      # phase progress
devx gsd phases      # list all phases
devx init            # scaffold .planning/ for a new project
```

### 🔧 devx: Companion CLI
```bash
devx doctor          # diagnose your whole setup
devx init [path]     # scaffold project with GSD specs + AST index
devx graph update    # rebuild knowledge graph
devx run "prompt"    # run with auto-injected graph + rules
devx auto-approve    # toggle auto-approve mode
```

### 🛡️ Safety Guardrails (antigravity adapter)
- Refuses to run from `/`, `/home`, `$HOME`
- Directory confinement: cwd must be inside project root
- Automatic sandboxing
- Blocks `--dangerously-skip-permissions` unless explicitly allowed

---

## Installation Options

### Curl (recommended)
```bash
curl -fsSL https://raw.githubusercontent.com/pranjal2410719/cortex/master/install.sh | bash
```

### Manual
```bash
git clone https://github.com/pranjal2410719/cortex.git ~/cortex
cd ~/cortex && ./install.sh
```

### Add to PATH (if needed)
```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
```

---

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `CORTEX_TOOL` | auto-detect | Force a specific tool |
| `CORTEX_PROJECT_ROOT` | `$PWD` | Override project root |
| `CORTEX_AUTO_APPROVE` | `0` | Pass auto-approve to tools that support it |
| `CORTEX_NO_SAFETY` | `0` | Disable safety checks (not recommended) |
| `CORTEX_NO_RULES` | `0` | Skip rule injection |
| `CORTEX_NO_BOOTSTRAP` | `0` | Skip first-run bootstrap |

---

## Real Example

```bash
cd ~/projects/qrie
cortex "Implement a reliable answer submission system that saves answers,
        evaluates them, and sends learner events to LAM."
```

What happens:
1. Cortex detects your installed tool (e.g. `claude-code`)
2. Checks you're in a valid project directory (not `$HOME`)
3. Injects `CLAUDE.md` with engineering rules if not present
4. Wraps the prompt with spec+plan discipline
5. The AI: understands → plans → implements → tests → reviews → verifies

**Without Cortex**: AI immediately edits 8 files, forgets retry logic, no tests.  
**With Cortex**: Incremental, tested, root-cause-driven implementation.

---

## Project Structure

```
cortex/
├── cortex              # Universal entry point (auto-detects tool)
├── install.sh          # One-command installer
├── adapters/           # Per-tool adapter scripts (16 tools)
│   ├── claude-code.sh
│   ├── antigravity.sh
│   ├── gemini-cli.sh
│   └── ... (13 more)
├── core/
│   └── RULES.md        # Universal engineering discipline (injected into projects)
├── devx/               # Companion CLI (devx / agy-ext)
├── plugins/dev-boost/  # Ponytail + GSD-Core + Graphify AST MCP
├── bin/                # Utility scripts (auto-approve)
├── docs/               # Documentation
├── portal/             # Offline HTML developer guide
└── AGENTS.md           # Rules for AI agents working on Cortex itself
```

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). PRs welcome for:
- New tool adapters (add to `adapters/` + register in `cortex` binary)
- Improved engineering rules in `core/RULES.md`
- devx CLI improvements

---

## License

MIT © [pranjal2410719](https://github.com/pranjal2410719)

---

<p align="center">
  <em>Cortex doesn't make your AI smarter. It makes it work like a senior engineer.</em>
</p>
