---
name: freellm
description: Query the local FreeLLMAPI router (http://localhost:3001/v1) using the external `freellm` CLI utility. Use when the user asks to run a prompt through FreeLLMAPI, free LLMs, or `/freellm`.
---

# FreeLLMAPI External Utility

Run prompts against the local FreeLLMAPI router (`http://localhost:3001/v1`) using `/home/dev/.local/bin/freellm`:

```bash
/home/dev/.local/bin/freellm "your prompt"
```

Or pipe file contents:

```bash
cat path/to/file | /home/dev/.local/bin/freellm "review or explain this"
```

Optionally specify a model with `-m <model-id>` (defaults to `auto`).
