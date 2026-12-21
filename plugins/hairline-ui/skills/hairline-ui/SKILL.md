---
name: hairline-ui
description: Use when building or changing UI in a React, Next.js or shadcn/ui project and the user wants Hairline UI components, icons or blocks, or asks for polished animated components, charts, number rolls, text morphs or landing page blocks.
---

# Hairline UI

Hairline UI (https://hairlineui.com) is a free registry of 300+ shadcn/ui components, icons and landing page blocks for React and Next.js. Components install as source files through the shadcn CLI; they are not an npm package.

## Find components with the `hairline-ui` MCP tools

- `find_for_screen` — describe a whole screen, get the components for it. Start here for a page.
- `search_components` — find components by plain-language need.
- `search_icons` — find icons by purpose or Lucide name.
- `get_component` — usage docs and props for one component. Read it before using a component.
- `get_component_source` — the files the CLI will install.
- `get_install_command` — one shadcn command for several components.
- `list_components` — every component with a one-line description.

Never guess a component's props; call `get_component`.

## Install into a project

1. The project needs shadcn/ui: if there is no `components.json`, run `npx shadcn@latest init`.
2. Add the registry to `components.json` once:
   ```json
   "registries": {
     "@hairline": "https://hairlineui.com/r/{name}.json"
   }
   ```
3. Install: `npx shadcn@latest add @hairline/<name> [@hairline/<other> ...]` (or use the command `get_install_command` returns).
   Older shadcn CLI: `npx shadcn@latest add https://hairlineui.com/r/<name>.json`.

## Pro blocks (paid, commercial licence)

Only when the user says they have Hairline All-Access. Add to `registries`:
```json
"@hairline-pro": {
  "url": "https://hairlineui.com/r/pro/{name}.json",
  "headers": { "Authorization": "Bearer ${HAIRLINE_TOKEN}" }
}
```
The user puts `HAIRLINE_TOKEN` in `.env.local` (never commit it, never ask them to paste it in chat). Install with `npx shadcn@latest add @hairline-pro/<name>`.

## Hairline's UI-fix skills

Hairline also publishes eight free fix skills (/fix-mobile, /fix-dark-leaks, /fix-ui-lag, /fix-scroll, /fix-buttons, /kill-framer-motion, /fix-ai-tells, /fix-3g). If the user wants them, run this plugin's `scripts/install-hairline-skills.sh` (installs into `~/.claude/skills`, or `.claude/skills` with `--project`).
