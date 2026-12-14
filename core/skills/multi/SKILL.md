---
name: multi
description: Toggle Multi-Mode on or off, or execute multiple slash commands/skills in a single prompt. Always displays a `[MULTI-MODE: ON]` or `[MULTI-MODE: OFF]` indicator.
---

# Multi-Mode (`/multi`)

`/multi` works as a **toggle** for the current conversation:

- **When `/multi` is invoked:**
  - If Multi-Mode is currently **OFF** (default), turn it **ON** and start your reply with:
    `[MULTI-MODE: ON]`
  - If Multi-Mode is currently **ON** and the user sends `/multi` alone (or `/multi off`), turn it **OFF** and start your reply with:
    `[MULTI-MODE: OFF]`
- **While `[MULTI-MODE: ON]` is active:**
  - Start **every** response with `[MULTI-MODE: ON]`.
  - Parse any `/<command>` tokens in the user's prompt in order, read each matching `SKILL.md` (in `~/.gemini/skills/<command>/SKILL.md` or `~/.gemini/config/plugins/dev-boost/skills/<command>/SKILL.md`), execute them in sequence, and combine the results.
