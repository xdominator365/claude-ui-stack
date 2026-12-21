# astryx

Lets Claude build UI with [Astryx](https://astryx.atmeta.com), Meta's open source design system for React 19: 150+ accessible components, 7 themes, page templates and a CLI. This plugin isn't affiliated with Meta.

## What it adds

- **Skill `astryx`.** This is Meta's official agent skill, copied unchanged from [meta/astryx](https://github.com/meta/astryx) under its MIT licence ([LICENSE-astryx](LICENSE-astryx)). It tells Claude to start every page from a template (`astryx build "<idea>"`, then `astryx template <name> <path>`), to read props with `astryx component <Name>` before using a component, and to use Astryx tokens instead of raw CSS.
- **MCP server `astryx`** at `https://astryx.atmeta.com/mcp`. It is read-only, needs no account, and always covers the latest Astryx release. Its tools are `search`, `build`, `component`, `hook`, `docs`, `template`, `discover`, `theme_list` and `theme_targets`.

## Setup

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
claude plugin install astryx@harshit-ui-kit
npm i -g @astryxdesign/cli
```

In a project that uses Astryx, run `npx astryx init` once. It writes the project's version-matched Astryx guide into `AGENTS.md`/`CLAUDE.md`. For the full CLI as an MCP server, pinned to the project's own Astryx version, run `claude mcp add astryx-local -- npx @astryxdesign/cli mcp`.

## Privacy

The MCP server is run by Meta. See [Meta's privacy policy](https://www.meta.com/legal/privacy-policy/).
