---
name: ui-stack
description: Use for ANY UI or UX work in any project - building, designing, restyling or polishing a page, screen, component, dashboard or landing page. Sets the default order for the hallmark, astryx, hairline-ui, 21st and unslop-ui skills and MCP tools.
---

# Default UI/UX stack

These five tools are installed in every project. Use them in this order instead of writing UI from scratch.

## 1. Pick the component stack (once per project)

Read `package.json` first.
- Has `@astryxdesign/core` -> **Astryx**. Follow the `astryx` skill and the project's Astryx block in AGENTS.md/CLAUDE.md. Do not mix in shadcn components.
- Has `components.json` (shadcn/ui) or Tailwind -> **shadcn stack**: Hairline UI first, 21st.dev second.
- New project, no stack yet -> shadcn stack (Next.js + Tailwind + `npx shadcn@latest init`), unless the user asks for Astryx or a full design system with themes, in which case Astryx.
- Existing app on another UI library -> keep it; only use steps 2 and 4.

## 2. Design direction (new pages and sites)

For a new page, site or landing page, use the **hallmark** skill (`/hallmark:hallmark <prompt>`) for layout, typography, palette and motion. Hallmark decides the look; step 3 supplies the parts. Do not use Hallmark on an existing design unless the user names it (`/hallmark:hallmark redesign <path>`).

## 3. Components

- **Astryx stack:** `astryx build "<idea>"` -> `astryx template` -> `astryx component <Name>` (or the `astryx` MCP tools).
- **shadcn stack:**
  1. `hairline-ui` MCP: `find_for_screen` for a whole screen, `search_components` for a part, `get_component` before use, `get_install_command` to install (`@hairline` registry).
  2. If Hairline has nothing that fits, `21st` MCP / skill: search 12k+ components and sections. Free accounts get 2 code retrievals a day, so search first and fetch code only for the pick.
- Read props before using any component. Never invent a component's API.

## 4. Final pass (always)

When a screen is built or restyled, run the **unslop-ui** skill on the changed files to strip AI-tell copy and decorative chrome. Then build the project and check it renders.

## Never

- Never paste API keys or tokens into chat or commit them (21st uses OAuth via `/mcp`; Hairline Pro uses `HAIRLINE_TOKEN` in `.env.local`).
