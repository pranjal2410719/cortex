---
name: searxng
description: Global SearXNG web & image search CLI (`searxng-search`) backed by local Docker/Podman SearXNG on http://localhost:8080. Use for researching educational diagrams, SVG/PNG assets, and topic references without API rate limits.
---

# SearXNG Global Search Skill

Local SearXNG instance running on `http://localhost:8080` (container name: `searxng`, config: `/home/dev/.config/searxng/settings.yml`).

## CLI Usage (`searxng-search`)

```bash
# General web search
searxng-search "human cell organelles diagram svg"

# Image / diagram search
searxng-search "trigonometry unit circle labeled svg" -c images -n 10

# JSON output for scripts/agents
searxng-search "chemical bonding lewis structure" --json -n 5
```

## Container Management

```bash
docker ps --filter name=searxng
docker logs searxng --tail 50
docker restart searxng
```
