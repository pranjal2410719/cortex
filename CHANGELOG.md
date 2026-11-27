# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [2.0.0] - 2026-11-27

### 🚀 Major Release: Cortex — Universal Multi-Tool Wrapper

**Complete rebrand and architectural overhaul from `agy-tools` to `cortex`.**

### Added
- **Universal `cortex` binary** — single entry point for all 16 supported AI coding tools.
- **Multi-tool adapter layer** (`adapters/`) — per-tool scripts for:
  - Claude Code, Antigravity (agy), Codex App, Codex CLI, Cursor, Devin CLI,
    Factory Droid, Gemini CLI, GitHub Copilot CLI, Grok Build CLI, Kimi Code,
    OpenCode, Pi, Qwen Code, Hermes Agent, Muse.
- **Auto-detect** — `cortex` automatically detects which AI tool is installed.
- **Universal rule injection** — `core/RULES.md` injected as AGENTS.md / CLAUDE.md / .cursorrules per tool.
- **`cortex --detect`** — print the auto-detected tool.
- **`cortex --list-tools`** — print all supported tools.
- **Environment variable control**: `CORTEX_TOOL`, `CORTEX_PROJECT_ROOT`, `CORTEX_AUTO_APPROVE`, etc.
- **Backward compatibility**: `agy-auto` still linked and functional.

### Changed
- Installer rewritten to link `cortex` as the primary binary.
- README completely rewritten with production-quality documentation.
- All adapters made executable and registered in the universal tool registry.

---

## [1.1.0] - 2026-11-26

### Added (agy-tools era)
- Bundled Productivity Suite: `dev-boost` plugin with Ponytail, GSD-Core, Graphify AST MCP.
- `/boost` and `/auto-approve` skills.
- Auto-Approve tooling: `auto-approve` CLI, `--auto-approve` flag.
- Companion CLI (`devx` / `agy-ext`): `doctor`, `init`, `graph`, `gsd`.
- Automated installer with first-run bootstrap.
- Interactive Portal Guide (`portal/index.html`).

---

## [1.0.0] - 2024-11-14

### Added
- Initial release: `agy-auto` safety wrapper for Antigravity CLI.
- Project root validation (refuses `/`, `/home`, `$HOME`).
- Directory confinement.
- Automatic sandboxing.
