# ui-stack

The default UI and UX workflow for Claude Code. This plugin is one skill, `ui-stack`, that Claude loads for any UI task: building, designing, restyling or polishing a page, screen, component, dashboard or landing page. It tells Claude which tool to use at each step:

1. **Pick the stack** from `package.json`. Claude uses Astryx when the project has `@astryxdesign/core`, and the shadcn stack when it has shadcn or Tailwind: Hairline UI first, then 21st.dev. A brand-new project starts on Next.js with shadcn. An app on another UI library keeps that library.
2. **Design** new pages with Hallmark.
3. **Add components** from the chosen library, reading each component's props first.
4. **Clean up** every finished screen with unslop-ui, then build the project to check it.

It works best with the other plugins in this marketplace installed: `astryx`, `hairline-ui`, `21st`, `hallmark` and `unslop-ui`. Without them it still applies the order, using whichever of those tools are available.

The plugin has no setup, no MCP server, no hooks and no account. It doesn't change any files when you install it.

```sh
claude plugin marketplace add xdominator365/claude-ui-stack
claude plugin install ui-stack@harshit-ui-kit
```

MIT licensed. See the [marketplace README](../../README.md) for the full stack.
