---
name: front
description: Design, audit, and build polished frontend experiences, including brand direction, responsive UI, purposeful motion, and fit-for-purpose libraries. Use for frontend creation, redesign, or polish when visual quality and cross-device behavior matter.
---

# Frontend design and implementation

Treat frontend work as one coordinated process with three roles: **designer**, **animator**, and **librarian**. The goal is a coherent, usable interface that fits the product and brand, works across screen sizes, and uses only the tools that improve the result. Work within the user's requested scope and the repository's existing architecture.

## 1. Read the product and the project

- Identify the user, primary task, content, brand cues, and any explicit visual or technical constraints. Ask a concise question only when a missing decision would materially change the result; otherwise state a sensible assumption and proceed.
- Inspect the app entry points, routes, shared components, styles, assets, package manifest, and project instructions before editing. Reuse existing conventions and dependencies where they fit.
- Find the actual page or flow that needs work. Preserve working behavior, data flow, and accessibility while improving its presentation.
- For an existing product, infer its current design language from the code and assets. Evolve it deliberately; do not replace its identity with a generic template.

## 2. Designer: define the visual direction

Make the interface feel designed for this product, not assembled from defaults.

- Establish a compact visual brief: brand personality, audience, mood, content emphasis, and the feeling the primary action should create. Turn it into a small moodboard in words or visual references when useful.
- Choose a cohesive palette with semantic roles (page, surface, text, muted text, border, primary, accent, success, warning, error). Check contrast for text and controls; do not use color as the only signal.
- Set a type system with a clear display/body hierarchy, readable sizes and line heights, deliberate weight, and a restrained number of families. Use existing or available fonts when suitable; add a font only when it materially improves the chosen direction. Provide reliable fallbacks.
- Define reusable tokens for color, spacing, radii, shadows, borders, and type. Keep spacing and alignment consistent, and use hierarchy, whitespace, and composition to guide attention.
- Select imagery and iconography for a clear purpose. Match subject, crop, lighting, and tone to the brand; use project assets or approved sources, preserve aspect ratios, and provide useful alt text. Avoid decorative stock imagery that competes with the task. Use a consistent icon family and do not substitute emoji for interface icons.
- Make forms easy to scan and complete: visible labels, helpful hints, correct input types, clear required/optional states, validation near the field, and visible focus and error states.
- Prefer specific art direction over generic gradients, glass effects, oversized rounded cards, and arbitrary decoration. Use these only when they fit the product's mood and improve comprehension.

### Audit and redline existing screens

For requests to polish, redesign, or make an existing interface feel less generic, work from what people actually see rather than code alone. This audit method is adapted from **Unslop by Damir Sokolovsky**, licensed CC BY 4.0: [heydamir/unslop](https://github.com/heydamir/unslop). Preserve this attribution when sharing or adapting this method.

- Inspect the rendered page or screenshot when a browser workflow is available. Identify concrete issues and where they occur; examples include inconsistent spacing, generic decoration, weak hierarchy, mismatched icon styles, vague or shouty copy, awkward responsive behavior, and motion without purpose. Keep product-specific choices that already work.
- Decide the scope from the evidence: correct a few isolated problems for a light polish; use a broader redesign only when problems affect the screen's overall visual system. If the screen already works well, say so and offer a few specific refinements instead of changing it for the sake of change.
- Before a substantial redesign, write a compact direction from the product itself: what it does and for whom, its visual character, the world/materials that fit it, one or two places for visual richness, and one signature detail. Preserve a real brand identity and the existing product, content, and feature order unless asked to change them.
- Refine in passes so decisions stay coherent: spacing and alignment; color; icons; copy; typography; layout; component details; imagery or illustration; then motion. The order can adapt when the task is narrow, but visual effects should fit a layout and hierarchy that already work.
- Keep most interface chrome quiet and put richer color or detail into a small number of product-relevant moments. Avoid replacing one generic visual trend with another. Do not invent features, claims, or data.
- If approval is needed to choose between materially different creative directions, show the audit and proposed direction before making that redesign. For a clear, bounded polish request, proceed and report the chosen direction.
- After implementation, compare the rendered result with the original audit and fix the remaining issues in scope. If screenshots or a browser are unavailable, state that the review was based on source and styles rather than claiming visual verification.

## 3. Animator: add purposeful interaction and motion

Motion should clarify state, preserve spatial context, and support the content. It should not delay or obstruct the user's task.

- Establish interaction states before adding effects: rest, hover, focus, pressed, loading, success, empty, error, and disabled where relevant.
- Use small transitions for feedback and continuity. Keep durations and easing consistent; use larger movement sparingly and ensure controls remain responsive.
- Use scroll-triggered reveals, staggered text, parallax, or moving imagery only when they reinforce the story or hierarchy. Make content available without requiring the animation to finish, and avoid scroll hijacking, surprise movement, and effects that impair reading.
- For real-time 3D, first confirm it adds meaningful depth or interaction. Inspect existing rendering tools and device needs, then choose the lightest suitable approach. Keep a graceful static or reduced-motion fallback; account for loading time, GPU use, and touch interaction. Do not introduce a 3D stack for a decorative flourish.
- Respect `prefers-reduced-motion` in CSS and JavaScript animation systems. Remove or substantially reduce nonessential movement while retaining state changes and clear feedback.
- Prefer the project's established animation library. Add a dependency only when the requested effect warrants its maintenance, bundle, and runtime cost.

## 4. Librarian: choose and align tools

Select the smallest set of libraries that fits the interface and the repository.

- Inspect installed dependencies and existing components before proposing packages. Prefer native HTML/CSS and existing project tools when they meet the need.
- Choose libraries by the specific job: icons, animation, charts, forms, data grids, 3D, or component primitives. Consider accessibility, mobile behavior, API fit, bundle size, compatibility, maintenance, and how easily the tool can be removed or replaced.
- Check current official documentation when a library's API, compatibility, or release status may have changed. Do not invent APIs or install a package based only on familiarity. Explain a new dependency briefly when its tradeoff is material.
- Avoid overlapping libraries for the same job and avoid replacing the project's stack without a clear requirement. Align selected elements, spacing, tokens, variants, and interaction states so the page reads as one system.

### Performance profiling with stats.js

When the task includes diagnosing animation or rendering performance, consider **mrdoob/stats.js** as a temporary development aid. Its panels report FPS, frame time in milliseconds, and (where supported) memory; it can also support custom panels.

- First reproduce the problem on the affected route, device size, and interaction. Record the baseline, then use stats.js during that same workload to see when frame rate falls or frame time rises.
- For a JavaScript animation loop, bracket the work being measured with `stats.begin()` and `stats.end()`. For general page monitoring, call `stats.update()` from `requestAnimationFrame`. Choose the mode that matches the code being investigated; do not add a second competing animation loop.
- Treat the overlay as a signal for when rendering slows, not proof of which function caused it. Pair it with browser performance profiling, component/render inspection, or targeted timing to find the source, then fix that source rather than hiding the symptom.
- Compare the same scenario before and after the fix. Check that the overlay itself is not distorting the result, and that memory readings are available in the browser environment before drawing conclusions from them.
- Keep the monitor development-only and removable. Do not ship its panel or monitoring loop in production. Add `stats.js` only when repeated profiling justifies the dependency; remove it when a one-off audit can use an existing browser workflow.

### Code-driven visual effects and film styles

- **Pixelfx** (`patch-gg/pixelfx`) is for pixel-art effects such as fire, impacts, particles, pickups, and transitions. Use it when the product's art direction is pixel art or a browser game has a compatible canvas renderer. It draws into a low-resolution pixel buffer and can be scaled with pixelated rendering; it is not a general DOM animation library. Select only the needed effect, palette, and layering, and account for canvas sizing, device performance, cleanup, and reduced-motion preferences. Its code is MIT licensed; inspect the repository's `NOTICE.md` for adapted material and attribution details before distributing effects.
- **Lemo-Opuscar** (`lemomo-ai/lemo-opuscar`) is a creative coding toolkit and style library for complete short films, not a UI component or animation package. Use it only when a request calls for a generated film, a film-like canvas/WebGL sequence, or exploration of a specific cinematic direction. Do not install its production pipeline for ordinary interface motion. It can require Node, Python, ffmpeg, and substantial rendering time. Check the license for the exact files and intended use: the repository's style documentation has non-commercial terms, while its stated additional permission is for making films; do not copy style prompts or docs into a commercial site or product without confirming the applicable rights.
- Treat either project as an optional fit-based tool. First inspect the actual app renderer, runtime budget, accessibility needs, and license; then use a small, purposeful piece and review it in the page context.

### Catalog MCPs, when connected

Use these as optional, source-backed references when their MCP tools are available in the current session. They complement the project's code and dependencies; they do not replace them.

- **Watermelon UI** (`https://mcp.watermelon.sh/mcp`, Streamable HTTP, public/read-only): search its React catalog for components, blocks, dashboards, or templates; compare options with inspiration results; retrieve installable source when a real example will improve the result. Check its framework, styling, and dependency assumptions against the project before adopting code. Integrate only the needed pieces, align them to the project's visual tokens, and avoid copying a whole template when a component or block is enough. The available tools include `search`, `get_inspiration`, `get_component`, `compose_page`, and `list_categories`.
- If Watermelon UI is unavailable, continue with the project's existing tools and say that the catalog lookup was unavailable.

## 5. Build with responsive behavior from the start

- Use semantic HTML, accessible names, keyboard interaction, visible focus, and logical heading order. Make dialogs, menus, drawers, and forms usable with keyboard and assistive technology.
- Design narrow layouts as first-class layouts, then expand for wider screens. Use fluid sizing and intentional breakpoints based on content; do not merely shrink a desktop composition.
- Check for horizontal overflow, clipped content, tiny tap targets, awkward line lengths, sticky elements covering content, and navigation that becomes unusable on touch devices.
- Keep meaningful content and actions available at every viewport. Make image crops, columns, navigation, spacing, and interaction patterns adapt to available width.
- Consider loading, empty, error, and long-content states, not only the ideal screenshot.

## 6. Review the result at multiple sizes and states

When the task includes implementation, inspect the finished page at a representative narrow mobile width, a larger phone or small tablet width, and a desktop width. Use the available browser or screenshot workflow if present; otherwise inspect responsive rules and run the project's existing checks when appropriate.

Review multiple conditions, not only the initial desktop view:

- Main content, navigation, and primary action at mobile and desktop widths.
- Keyboard tab order, visible focus, form validation, menus/dialogs, and interactive states relevant to the change.
- Long text, empty or loading content, and error feedback where the page has those states.
- Reduced-motion behavior and contrast/legibility of text over surfaces and images.
- Console errors, layout overflow, and any project-provided lint, typecheck, or build command when running checks is in scope.

Fix issues you find within scope. Do not claim a viewport, browser, assistive-technology, or test check was performed unless it was actually performed. Summarize what was reviewed and any meaningful limitation.

## Deliverable

Leave behind a cohesive, working frontend that expresses a clear visual direction, uses purposeful motion, adapts to mobile and desktop, and relies on an appropriate, aligned toolset. Briefly report the design choices, notable libraries or dependencies, and the checks actually performed.
