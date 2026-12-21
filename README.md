# Claude UI Stack

A free, public Claude Code plugin marketplace that makes Claude build UI the way a good designer would: it designs the page first, uses real component libraries instead of making up its own, and cleans up the look and copy that make a page feel "AI-generated".

It installs **six plugins** that cover five tools (Astryx, Hairline UI, 21st.dev, Hallmark and unslop-ui), plus one `ui-stack` skill that tells Claude when to use each tool.

- Works in **Claude Code** (terminal, desktop app, VS Code and JetBrains). The three MCP servers can also be added to **claude.ai and Claude Desktop** as custom connectors.
- Free to install. 21st.dev has a free tier with limits (see [Accounts and limits](#accounts-and-limits)).
- MIT licensed.

---

## Install (2 minutes)

**1. Add the marketplace.** In a terminal:

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
```

Or, inside Claude Code: `/plugin marketplace add xdominator365/claude-ui-stack`

**2. Install the plugins.** You can install all six or only the ones you want:

```sh
for p in ui-stack astryx hairline-ui 21st hallmark unslop-ui; do claude plugin install $p@harshit-ui-kit; done
```

Or open `/plugin` in Claude Code, choose **Browse marketplaces**, then **harshit-ui-kit**, and pick plugins from the list.

**3. Install the Astryx CLI** (used by the `astryx` skill):

```sh
npm i -g @astryxdesign/cli
```

**4. Sign in to 21st.dev** (one time). In a terminal:

```sh
claude mcp login plugin:21st:21st
```

Your browser opens 21st.dev. Sign in or create a free account, approve access, then start a new Claude Code session.

You can also sign in from inside Claude Code: run `claude` in a terminal, type `/mcp` (with a forward slash), choose **plugin:21st:21st**, then **Authenticate**. Use a terminal for this step, because the `/mcp` sign-in menu may not open in the desktop app.

Check that everything is in place with `claude plugin list` and `claude mcp list`. `astryx` and `hairline-ui` should say *connected*. `21st` says *connected* after you sign in.

**Update later.** Refresh the marketplace, then update each plugin you installed:

```sh
claude plugin marketplace update harshit-ui-kit
for p in ui-stack astryx hairline-ui 21st hallmark unslop-ui; do claude plugin update $p@harshit-ui-kit; done
```

The first command only refreshes the list of plugins. To update a single plugin, run `claude plugin update <name>@harshit-ui-kit`. Start a new Claude Code session afterwards to use the new versions.

**Remove:** `claude plugin uninstall <name>@harshit-ui-kit`.

---

## What you get after installing

### Skills (Claude loads these on its own when the task fits, or you can call them with `/`)

| Skill | Plugin | What it does | When Claude uses it |
|---|---|---|---|
| `ui-stack` | ui-stack | Sets the order the other tools are used in. It picks Astryx or shadcn for the project, uses Hallmark for the design, gets components from Hairline UI and then 21st, and ends with an unslop-ui pass. | Any UI or UX task |
| `astryx` | astryx | Builds pages with Meta's Astryx design system through its CLI. Pages start from templates (`astryx build`, `astryx template`), and Claude reads each component's props before using it. | Projects that use `@astryxdesign/*`, or when you ask for Astryx |
| `hairline-ui` | hairline-ui | Finds Hairline UI components and installs them with `npx shadcn add @hairline/<name>`. | shadcn/Tailwind projects |
| `21st` | 21st | Searches 12k+ components, themes, templates and landing page sections on 21st.dev, shows you options to choose from, and checks UI code against 21st's design rules. | Before building or changing a screen |
| `21st-ai` | 21st | Generates UI variants with 21st AI from a prompt, previews them and edits them. | When you ask to generate UI with 21st |
| `21st-design-sync` | 21st | Publishes your project's theme to 21st.dev. | "Publish my theme" |
| `21st-registry` | 21st | Publishes and manages your own components and templates on 21st.dev. | "Publish this component" |
| `21st-video` | 21st | Makes product, launch or demo videos from the project. | "Make a launch video" |
| `hallmark` | hallmark | A design skill for new pages that makes them look designed, not generated. It picks a direction, checks layout and type rules, and lints the result (`sloplint`). | New pages and sites, or `/hallmark:hallmark <prompt>`, `redesign <path>`, `audit <path>` |
| `unslop-ui` | unslop-ui | Removes AI-looking copy and decoration: eyebrow labels, 01/02/03 numbering, decorative badges and dots, filler words and cluttered charts. `--surface` also fixes gradients, spacing and motion, and `--plan` shows the changes before making them. | The final pass on every finished screen, or `/unslop-ui:unslop-ui` |

### MCP servers (tools Claude can call)

| Server | Plugin | URL | Account | Tools |
|---|---|---|---|---|
| `astryx` | astryx | `https://astryx.atmeta.com/mcp` | none | `search`, `build`, `component`, `hook`, `docs`, `template`, `discover`, `theme_list`, `theme_targets` (read-only docs for the latest Astryx release) |
| `hairline-ui` | hairline-ui | `https://hairlineui.com/api/mcp` | none | `search_components`, `search_icons`, `find_for_screen`, `get_component`, `get_component_source`, `get_install_command`, `list_components` |
| `21st` | 21st | `https://21st.dev/api/mcp` | free 21st.dev account (OAuth) | search, show and fetch components, themes and templates, plus 21st AI create tools |

Hallmark and unslop-ui are skills only, so they need no server or account.

### What the plugins don't do

- **They don't change your files when you install them.** Components are only added to a project when Claude runs `npx shadcn add ...` or `astryx template ...` during a task, and you see those commands as they run.
- **They don't install hooks or background processes.**
- **They don't store keys.** 21st uses OAuth, and Claude Code keeps that token in its own credential store.

---

## How Claude builds UI with the stack

1. **It picks the stack.** If `package.json` has `@astryxdesign/core`, Claude uses Astryx. If the project has shadcn or Tailwind, it uses Hairline UI first and 21st.dev second. A brand-new project starts on Next.js with shadcn, unless you ask for Astryx. An app on another UI library keeps that library.
2. **It designs.** New pages and sites go through Hallmark for direction, layout, type and colour.
3. **It adds components** from the chosen library and reads each component's props first.
4. **It cleans up.** Every finished screen gets an unslop-ui pass, then a build to check it renders.

You can always override this, for example "use 21st only" or "skip Hallmark".

---

## claude.ai and Claude Desktop

Plugins are a Claude Code feature. In claude.ai or Claude Desktop you can still add the three servers as connectors: go to **Settings → Connectors → Add custom connector** and paste each URL from the table above.

---

## Accounts and limits

- **21st.dev:** search is free. Free accounts get 2 component-code downloads a day across the web, MCP and CLI. Paid plans have no limit.
- **Hairline UI:** free components need no account. Pro blocks need a paid All-Access token (`HAIRLINE_TOKEN` in `.env.local`).
- **Astryx, Hallmark and unslop-ui:** free and open source.
- **Hallmark:** its optional browser checks need `npm i -g puppeteer-core` and Chrome. An optional `TOGETHER_API_KEY` turns on its comp step.

## Privacy

This repository collects nothing. The MCP servers belong to their owners, and each owner's privacy policy covers what you send it: [Astryx (Meta)](https://www.meta.com/legal/privacy-policy/), [Hairline UI](https://hairlineui.com), [21st.dev](https://21st.dev).

## Troubleshooting

| Problem | Fix |
|---|---|
| `21st` isn't listed in `/mcp` | Start a new Claude Code session. Then run `claude plugin list` and check that `21st@harshit-ui-kit` is enabled. |
| 21st says *needs authentication* | Run `claude mcp login plugin:21st:21st` in a terminal. |
| 21st shows *failed* | If you also added 21st by hand earlier (`claude mcp add 21st ...` or the old `@21st-dev/magic`), remove that copy with `claude mcp remove 21st`. |
| `astryx: command not found` | `npm i -g @astryxdesign/cli` |
| A plugin stays on an old version | Run `claude plugin marketplace update harshit-ui-kit`, then `claude plugin update <name>@harshit-ui-kit`, and start a new session. |
| A skill doesn't trigger | Call it by name, for example `/hallmark:hallmark landing page for a coffee shop`. |

## Where each plugin comes from

| Plugin | Source | Author |
|---|---|---|
| ui-stack | [`plugins/ui-stack`](plugins/ui-stack) | this repo |
| astryx | [`plugins/astryx`](plugins/astryx) (skill copied from [meta/astryx](https://github.com/meta/astryx), MIT) | this repo / Meta |
| hairline-ui | [`plugins/hairline-ui`](plugins/hairline-ui) | this repo (server by Hairline UI) |
| 21st | [21st-dev/claude-code-plugin](https://github.com/21st-dev/claude-code-plugin), pulled at install time | 21st.dev |
| hallmark | [nutlope/hallmark](https://github.com/nutlope/hallmark), pulled at install time | Nutlope |
| unslop-ui | [felipebasurto/unslop-ui](https://github.com/felipebasurto/unslop-ui), pulled at install time | Felipe Basurto |

This project isn't affiliated with Meta, Hairline UI, 21st.dev, Hallmark or unslop-ui. All trademarks belong to their owners.

## License

[MIT](LICENSE)
