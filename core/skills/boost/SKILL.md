---
name: boost
description: Activate Cortex Boost Mode — combines AST blast-radius mapping (Graphify or native search), GSD spec-driven planning, and Ponytail minimal-diff discipline for non-trivial features, multi-file refactors, or cross-module bugs. Use /boost.
---

# Boost Mode (`/boost`)

Use `/boost` when tackling non-trivial features, multi-file refactors, or cross-module bugs with unclear blast radius. Skip it for typos or one-liners (use `/gsd-fast` or a standard prompt instead).

## When to use

- A feature spans more than one file.
- A bug crosses module boundaries.
- The change may affect callers you have not read yet.
- You are not sure of the smallest safe edit.

## Execution Pipeline

### 1. Map Before Coding (AST / Search Blast-Radius)

- If Graphify is available (`graphify-out/` or `dev-boost_graphify`), query `god_nodes`, `query_graph`, `get_neighbors`, and `shortest_path` to identify core hubs, callers, and blast radius before reading raw files. If `graphify-out/` is missing, build/update it via `devx graph update` or `/graphify`.
- Otherwise, use your host's search and file-reading tools (`code_search`, `grep`, `glob`, `list_directory`, `read_file`) to locate the target symbol and all its callers.
- Write down which files and functions are in scope before editing.

### 2. Lock Scope & Spec (GSD-Core)

- Check `.planning/STATE.md` (or run `/gsd-progress`) if `.planning/` exists.
- Restate the goal and boundaries in one short paragraph.
- For ambiguous or multi-step work, clarify boundaries (`/gsd-discuss-phase` or ask the user) and write a discrete checklist/plan (`/gsd-plan-phase`) before editing.

### 3. Minimal Complete Diff (Ponytail Ladder)

- Apply the Ponytail Decision Ladder: does it need to exist -> already in codebase -> stdlib/native -> installed dependency -> shortest clean diff.
- Keep edits focused; avoid unasked abstractions, wrappers, or unrelated refactors.
- Add at least one focused test or self-check for any new non-trivial logic.

### 4. Verify Before Shipping

- Run the relevant test suite and typechecker/linter.
- Run `/ponytail-review` on changed files and `/gsd-verify-work` against acceptance criteria when available.
- End with what was skipped or not checked, and any user-facing risk.
