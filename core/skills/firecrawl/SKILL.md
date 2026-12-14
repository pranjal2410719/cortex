---
name: firecrawl
user-invocable: true
description: Web scraping, crawling, mapping, and search using Firecrawl (CLI, Local, or Cloud). Use when extracting clean Markdown/JSON from websites, crawling docs, or feeding web data to research-team.
---

# Firecrawl Web Scraping & Crawling Skill

## Trigger
`/firecrawl <url-or-query>`

## Quick Setup & Detection
1. Prefer `firecrawl-local` if installed (`which firecrawl-local`), or use `npx -y firecrawl-cli@latest` (works keyless with 1,000 free credits/month, or with `FIRECRAWL_API_KEY` if set).
2. For local-only scraping without Cloud fallback, set `FIRECRAWL_CLOUD=off`.

## Core Commands

### 1. Scrape a single page (clean Markdown)
```bash
firecrawl scrape <url>
# or with firecrawl-local:
firecrawl-local scrape <url> --markdown
```

### 2. Crawl a site (multiple pages)
```bash
firecrawl-local crawl <url> --limit 50 --out ./pages
```

### 3. Map all URLs on a site
```bash
firecrawl-local map <url>
```

### 4. Search & scrape (Cloud / Keyless)
Use the Python/Node SDK or MCP (`firecrawl-mcp`) when you need `search`, `batch_scrape`, `interact`, or `agent` structured extraction.

## Using with `research-team`
When `research-team` needs full page content, documentation trees, or JS-rendered pages that `search_web` summaries miss:
1. Run `firecrawl` (`scrape` or `crawl`) to pull clean Markdown.
2. Pass the extracted Markdown and source URLs to the **Verifier** and **Synthesizer** stages.
