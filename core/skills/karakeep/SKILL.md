---
name: karakeep
user-invocable: true
description: Save, search, and organize research bookmarks, notes, and assets in Karakeep using @karakeep/cli. Use when collecting sources or retrieving saved research assets.
---

# Karakeep Asset & Bookmark Skill

## Trigger
`/karakeep <action-or-url>`

## Setup
Configure your Karakeep server and API key (self-hosted or Karakeep Cloud):
```bash
export KARAKEEP_API_KEY="your-api-key"
export KARAKEEP_SERVER_ADDR="https://your-karakeep-instance" # or http://localhost:3000
```

## Core Commands (`karakeep` CLI v0.36.0)
- **Save a URL / bookmark**:
  ```bash
  karakeep bookmarks add --url "<url>"
  ```
- **Save a note**:
  ```bash
  karakeep bookmarks add --note "<text>"
  ```
- **Search saved assets**:
  ```bash
  karakeep bookmarks search "<query>"
  ```
- **List bookmarks / lists**:
  ```bash
  karakeep bookmarks list
  karakeep lists list
  ```

## Using with `research-team`
1. **Before researching**: Search Karakeep (`karakeep bookmarks search "<topic>"`) for already-collected links and notes.
2. **During/after researching**: Save verified high-value URLs and summaries into Karakeep (`karakeep bookmarks add --url "<url>"`) so they are preserved and searchable for future research.
