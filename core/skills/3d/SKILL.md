---
name: 3d
description: Create, inspect, lint, render, and export watertight 3D polyhedral models and CAD/mesh assemblies using Sculta (sculta-3d CLI, Sculta-Pipe language, and sculta-mcp). Use when the user asks to create 3D models, CAD parts, .glb/.stl/.step/.3mf/.obj meshes, or 3D blueprints.
---

# Sculta 3D Modeling Skill

Sculta (`sculta-3d`) is a pure-Rust headless 3D polyhedral modeling engine for AI agents. It replaces heavy headless Blender (`bpy`) workflows with a compact declarative pipe language (**Sculta-Pipe**), strict-by-default manifold CSG booleans, a built-in zero-GPU studio PNG renderer, and dimensioned SVG blueprints.

## Quick Execution (Zero-Install via npm/WASM)

Run Sculta directly without compiling Rust:

```bash
npx -y sculta-3d eval --strict --out part.glb --render preview.png --draw blueprint.svg <<'EOF'
flange = box(4, 2, 0.4)
  | mat("brushed_steel", color=(0.55, 0.68, 0.85), metallic=0.9, roughness=0.25)
  | cut(cyl(0.5, 1))
  | cut(cyl(0.25, 1), at=[(-1.4,-0.5,0), (-1.4,0.5,0), (1.4,-0.5,0), (1.4,0.5,0)])
section(flange, 0.0)
EOF
```

Or install globally/locally: `npm install -g sculta-3d` (provides `sculta` and `sculta-mcp`).

## Core CLI Commands

- `sculta spec` — Print the ~485-token Sculta-Pipe language reference.
- `sculta eval --strict --critique --out out.glb script.sculta` — Transactional eval + lint critique.
- `sculta inspect part.stl` — Mesh invariants + compiled CAD facts (planes, bores, wall thickness).
- `sculta lint --json script.sculta` — Geometric lint + assembly contact graph (`INTERSECTING`, `CONTACT`, `NEAR_GAP`, `DISJOINT`).
- `sculta render --out preview.png script.sculta` — 4-view studio PNG (~2.8 ms, zero GPU).
- `sculta draw --out blueprint.svg script.sculta` — Dimensioned 1200×900 vector SVG blueprint.

## Sculta-Pipe Essentials

- **Units**: Declare `units("mm")` (or `--unit mm`; default is metres).
- **Primitives**: `box(x, y, z)`, `cyl(r, h)`, `sphere(r)`, `torus(...)`, `loft(...)`, `pipe(...)`, `sweep(...)`, `text3d(...)`.
- **Operations**: `| bevel(...)`, `| shell(...)`, `| cut(...)`, `| union(...)`, `| subsurf(...)`, `| decimate(0.5)`, `| unwrap()`.
- **Placement & Patterns**: `| on(base)`, `| align(axis, min|center|max, val)`, `pattern_linear(...)`, `pattern_radial(...)`.
- **Semantic Selectors**: `vertical`, `top_rim`, `bottom_rim`, `outer_rim`, `top`, `sides`.
- **Export Formats**: `.glb` (glTF 2.0 + PBR), `.step` (ISO 10303-21 AP214 B-Rep), `.3mf`, `.stl`, `.obj`, `.svg`, `.png`.

## MCP Server Integration

Add to MCP config for 4-tool agentic modeling (`eval`, `inspect`, `tx`, `export`):

```json
{
  "mcpServers": {
    "sculta": {
      "command": "npx",
      "args": ["-y", "-p", "sculta-3d", "sculta-mcp"]
    }
  }
}
```
