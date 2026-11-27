# Cortex — Engineering Discipline for Every AI Coding Agent

## About This Project

Cortex is a production-quality, universal wrapper that gives any AI coding tool
a structured engineering backbone: spec → plan → implement → test → review → verify.

It supports 16 tools out of the box and is designed to be the most complete
alternative to tool-specific wrappers like Superpowers (Claude-only).

## What AI Agents Working on Cortex Must Follow

You are working on **cortex** itself. The same engineering discipline applies:

1. **Understand the adapter model**: Each tool in `adapters/` is a thin bash script
   that (a) finds the tool binary, (b) optionally injects rules, (c) execs the tool.
   Keep adapters thin. Business logic belongs in `cortex` (the universal binary) or `core/`.

2. **Universal binary (`cortex`)**: The tool registry (`TOOL_REGISTRY`) maps tool names
   to `binary:adapter_script`. Adding a new tool = add one entry + one adapter script.

3. **core/RULES.md**: This is the universal engineering discipline injected into user
   projects. Changes here affect every user of every tool. Keep it concise and practical.

4. **devx CLI**: Python-based, in `devx/src/`. Follows the same module structure.
   New commands go in `devx/src/cli.py` with submodules in `devx/src/`.

5. **Safety**: The safety checks in `cortex` (project root validation, directory
   confinement) are non-negotiable. Do not weaken them.

6. **Tests**: Changes to `cortex` (the binary), `install.sh`, or any adapter
   should be tested with `bash -n <file>` (syntax check) at minimum.

## Structure Quick Reference

| Path | Purpose |
|------|---------|
| `cortex` | Universal entry point — tool detection, safety, dispatch |
| `adapters/*.sh` | Thin per-tool wrappers |
| `core/RULES.md` | Engineering rules injected into user projects |
| `install.sh` | Installer — links binaries, copies plugin, creates venv |
| `devx/` | Companion CLI (devx / agy-ext) |
| `plugins/dev-boost/` | Ponytail + GSD-Core + Graphify plugin for Antigravity |
| `bin/auto-approve` | Standalone auto-approve shortcut |
| `portal/` | Offline HTML guide |
