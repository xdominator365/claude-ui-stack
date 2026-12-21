# Default UI/UX stack for Claude (marketplace `harshit-ui-kit`)

Six plugins. Install once per computer and they work in every Claude Code project:

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
for p in ui-stack astryx hairline-ui 21st hallmark unslop-ui; do claude plugin install $p@harshit-ui-kit; done
npm i -g @astryxdesign/cli
```
Then in Claude Code run `/mcp` and **Authenticate** the `21st` server (OAuth, no key stored).

| Plugin | What it gives Claude | Source |
|---|---|---|
| `ui-stack` | The default workflow: which tool to use when (stack pick -> Hallmark -> components -> unslop pass) | this repo |
| `astryx` | Astryx skill + hosted docs MCP `https://astryx.atmeta.com/mcp` | this repo (skill copied from meta/astryx) |
| `hairline-ui` | Hairline UI MCP `https://hairlineui.com/api/mcp` + install skill | this repo |
| `21st` | 21st.dev MCP `https://21st.dev/api/mcp` (OAuth) + 5 skills | upstream `21st-dev/claude-code-plugin` |
| `hallmark` | Hallmark design skill (`/hallmark:hallmark`) | upstream `nutlope/hallmark` |
| `unslop-ui` | unslop-ui final-pass skill | upstream `felipebasurto/unslop-ui` |

Upstream plugins are pulled from GitHub at install time, so `claude plugin marketplace update harshit-ui-kit` picks up their new releases.

## claude.ai / Claude Desktop (connectors)

Settings -> Connectors -> Add custom connector, once per URL. Skills-only tools (Hallmark, unslop-ui) have no connector.
- Astryx: `https://astryx.atmeta.com/mcp`
- Hairline UI: `https://hairlineui.com/api/mcp`
- 21st.dev: `https://21st.dev/api/mcp` (signs in with OAuth)

## Notes
- 21st free plan: search is free, 2 component-code retrievals a day.
- Hallmark's browser checks need `npm i -g puppeteer-core` and Chrome; `TOGETHER_API_KEY` (optional) turns on its comp step.

---

## Astryx

Bundles two things so every Claude project can build UI with [Astryx](https://astryx.atmeta.com), Meta's open source React 19 design system:

1. **Skill** `astryx` — the official agent skill from `meta/astryx` (`plugins/astryx/skills/astryx/SKILL.md`, MIT). It tells Claude when to use Astryx and to drive it through the `astryx` CLI (`astryx build`, `astryx template`, `astryx component`, `astryx search`).
2. **MCP connector** `astryx` — the hosted docs server at `https://astryx.atmeta.com/mcp`. Read-only tools: `search`, `build`, `component`, `hook`, `docs`, `template`, `discover`, `theme_list`, `theme_targets`, always for the latest published release.

## Install in Claude Code (once per computer, works in every project)

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
claude plugin install astryx@harshit-ui-kit
npm i -g @astryxdesign/cli      # so the skill's `astryx` command works everywhere
```

## Use in claude.ai / Claude Desktop / Claude Code on the web

Settings → Connectors → **Add custom connector** → name `Astryx`, URL `https://astryx.atmeta.com/mcp`.
It then shows up as a connector in every chat and project.

## Per-project, version-matched server (optional)

Inside a project that has `@astryxdesign/cli` installed, the full CLI server (all commands, pinned to the project's Astryx version) is:

```sh
claude mcp add astryx-local -- npx @astryxdesign/cli mcp
```

Then run `npx astryx init` once in that project; it writes the Astryx guide into `AGENTS.md`/`CLAUDE.md`.

## Upstream

The official skill-only plugin can also be installed straight from Meta: `claude plugin marketplace add meta/astryx && claude plugin install astryx@astryx`. Refresh the skill here by copying `plugins/astryx/skills/astryx/SKILL.md` from that repo.

---

## Hairline UI (`plugins/hairline-ui`)

[Hairline UI](https://hairlineui.com) is a free shadcn/ui registry: 300+ components, icons and landing blocks for React/Next.js.

- **MCP connector** `hairline-ui` -> `https://hairlineui.com/api/mcp` (Streamable HTTP, no key, read-only). Tools: `search_components`, `search_icons`, `find_for_screen`, `get_component`, `get_component_source`, `get_install_command`, `list_components`.
- **Skill** `hairline-ui` -> how to add the `@hairline` registry to `components.json` and install with `npx shadcn@latest add @hairline/<name>` (plus Pro blocks with `HAIRLINE_TOKEN`).
- **Script** `scripts/install-hairline-skills.sh` -> downloads Hairline's 8 free fix skills (/fix-mobile, /fix-dark-leaks, /fix-ui-lag, /fix-scroll, /fix-buttons, /kill-framer-motion, /fix-ai-tells, /fix-3g) into `~/.claude/skills`.

claude.ai / Desktop: Settings -> Connectors -> Add custom connector -> `https://hairlineui.com/api/mcp`.
Claude Code without the plugin: `claude mcp add --transport http --scope user hairline-ui https://hairlineui.com/api/mcp`.
