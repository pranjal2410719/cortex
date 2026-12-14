---
name: research-team
user-invocable: true
description: Unified research team skill that coordinates outline generation, parallel deep research (web + codebase/graphify), cross-verification, and final report synthesis.
---

# Research Team Skill

## Trigger
`/research-team <topic>`

## Team Roles & Tools
Coordinate these specialized roles in sequence, using the right tool for each:
1. **Planner (Scoping & Outline)** — Combines `research`, `research-add-fields`, and `research-add-items` logic.
2. **Field Researchers (Parallel Execution)** — Uses `invoke_subagent` (for 1-3 items) or `run_workflow` (for 4+ items), combining `search_web`, `firecrawl` (for full-page scraping/crawling), `karakeep` (for saved bookmarks/assets), `read_file`, and `dev-boost_graphify` (when researching a local codebase).
3. **Verifier (Refinement & Cross-Check)** — Deduplicates findings, checks source consistency, and flags uncertain or unverified claims.
4. **Synthesizer (Final Report)** — Produces the structured markdown report (following `research-report` standards).

## Workflow

### Step 1: Scope & Outline
1. Generate an initial list of **research items/objects** and **comparison fields** for `<topic>`.
2. Ask the user (via `ask_question` or direct prompt) to confirm/adjust items, fields, and time range (e.g., last 6 months, 2025-2026, all-time).
3. Save the approved outline to a working file (e.g., `research_outline.md` or in the artifact directory).

### Step 2: Parallel Deep Research
- **Web / External topics**: Launch parallel `research` subagents (or a `run_workflow` script for 4+ items) where each agent researches one item across all approved fields using `search_web` for discovery and `firecrawl` (`npx -y firecrawl-cli@latest scrape <url> --markdown` or `firecrawl-local`) to pull full-page Markdown, JS-rendered pages, and doc trees.
- **Codebase / Local topics**: Include `dev-boost_graphify` (`query_graph`, `get_neighbors`, `god_nodes`) alongside `read_file` so local architecture and external docs are combined.
- Require every researcher to cite sources (URLs or file paths) and mark uncertain values as `UNVERIFIED`.

### Step 3: Cross-Check & Refine
Before writing the final report, review all researcher outputs:
1. Remove duplicate or redundant points.
2. Resolve contradictions between sources (or explicitly note both sides with citations).
3. Drop or clearly flag any `UNVERIFIED` claims—never present unverified guesses as fact.

### Step 4: Synthesize Final Report
Write a clean, structured markdown report covering:
- Executive Summary (key takeaways)
- Comparison Matrix (items × fields)
- Deep-Dive Sections per item (with citations)
- Open Questions / Gaps
- **Asset Archival (`karakeep`)**: Optionally save verified high-value source URLs to Karakeep (`karakeep bookmarks add --url "<url>"`) for future reuse.
