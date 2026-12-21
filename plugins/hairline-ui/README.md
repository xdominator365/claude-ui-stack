# hairline-ui

Lets Claude find and install components from [Hairline UI](https://hairlineui.com), a free registry of 300+ shadcn/ui components, icons and landing page blocks for React and Next.js. This plugin isn't affiliated with Hairline UI.

## What it adds

- **MCP server `hairline-ui`** at `https://hairlineui.com/api/mcp`. It is read-only and needs no account. Its tools are `search_components`, `search_icons`, `find_for_screen`, `get_component` (props and usage), `get_component_source`, `get_install_command` and `list_components`.
- **Skill `hairline-ui`.** It tells Claude to use those tools, to add the `@hairline` registry (`https://hairlineui.com/r/{name}.json`) to `components.json`, and to install components with `npx shadcn@latest add @hairline/<name>`. Pro blocks are covered too, and they need your own `HAIRLINE_TOKEN` in `.env.local`.
- **Script `scripts/install-hairline-skills.sh`** (optional). It downloads Hairline's eight free fix skills (fix-mobile, fix-dark-leaks, fix-ui-lag, fix-scroll, fix-buttons, kill-framer-motion, fix-ai-tells and fix-3g) into `~/.claude/skills`, or into `.claude/skills` with `--project`.

## Setup

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
claude plugin install hairline-ui@harshit-ui-kit
```

The project needs shadcn/ui. If it doesn't have it yet, Claude runs `npx shadcn@latest init`.

## Privacy

The MCP server is run by Hairline UI ([hairlineui.com](https://hairlineui.com)). This plugin sends it only the searches and component names that Claude asks for.
