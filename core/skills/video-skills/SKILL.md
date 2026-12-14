---
name: video-skills
description: Browse, search, and install 652+ open-source video, motion-graphics, explainer, editing, and avatar skills from awesome-claude-video-skills. Use when creating videos, promos, explainers, shorts, or installing a specialized video skill.
---

# Awesome Video Skills

Local catalog of 652+ open-source video & motion-graphics skills (`~/.local/share/awesome-claude-video-skills`), accessible from `agy`, `agy-auto`, and `codex` via the `video-skills` CLI.

## Quick Picks (Benchmark-Tested)
- **Fastest finished film with sound (2.0 min):** `vincentsch/explainroo` (local Kokoro TTS + Whisper + Canvas)
- **Single-take continuous camera (no cuts):** `feitangyuan/onetake`
- **Remotion-based custom design:** `remotion-dev/skills`
- **HTML-to-MP4 / GSAP motion graphics:** `heygen-com/hyperframes`
- **3Blue1Brown math/code explainers:** `adithya-s-k/manim_skill`
- **Short-form / Reels / TikTok:** `kaomei/stickman-video-director` or `0xS4N4TG/papercut-explainer`

## CLI Usage (`video-skills`)
Run `video-skills` from any directory:

```bash
# List top SAFE skills by category
video-skills list --kind promo --safe --limit 10

# Search by keyword
video-skills search "remotion" --safe

# Inspect a skill's metadata and GitHub URL
video-skills info vincentsch/explainroo

# Clone and auto-link a skill for agy, agy-auto, and codex
video-skills install vincentsch/explainroo

# Refresh the catalog
video-skills update
```

### Categories (`--kind`)
`general` | `promo` | `explainer` | `editing` | `shorts` | `avatar` | `story` | `motion` | `craft` | `music`
