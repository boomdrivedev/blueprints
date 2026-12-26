# Herdr

A terminal multiplexer for coding agents. Read on 26 December 2026. Newest stable release: 0.9.5, 14 October 2026. This file is about the terminal version, [`herdrdev/herdr`](https://github.com/herdrdev/herdr). The same site now offers a native app, "a new, separate program built on herdr-core", which nobody of us has read. Start at <https://herdr.dev/llms.txt>.

## What another program can show

| What | The words of the page | Page |
|---|---|---|
| A program in a pane, an overlay or a popup | "A plugin is a directory with a `herdr-plugin.toml` manifest and commands Herdr can launch." | [Plugins](https://herdr.dev/docs/plugins) |
| Anything but a terminal program | "Runtime action registration and native non-terminal plugin UI are not part of plugin v1." | [Plugins](https://herdr.dev/docs/plugins) |
| Words in the sidebar | "Metadata reporters provide values only; styling stays in the local sidebar configuration." The person adds `$name` to their own settings | [Configuration](https://herdr.dev/tui/docs/configuration/) |
| Words in the tab bar | "Configure an ordered tmux-style status area at the right edge of the tab row" | [Configuration](https://herdr.dev/tui/docs/configuration/) |
| A notice | "`notification show` uses the configured `[ui.toast]` delivery." It is off until the person turns it on | [CLI](https://herdr.dev/tui/docs/cli-reference/) |
| An image | "Applications and plugins should emit the standard Kitty graphics protocol through their pane's terminal output." | [Socket API](https://herdr.dev/tui/docs/socket-api/) |

```toml
# herdr-plugin.toml, as the page on plugins gives it
[[panes]]
id = "board"
title = "Project board"
placement = "overlay"      # or popup, split, tab, zoomed
command = ["herdr-board"]
```

A popup "has no pane ID, does not change plugin focus context, emits no pane lifecycle events".

**Not found:** a panel of a plugin's own in the sidebar, a web page in a pane, an announcement of either.

## Pages

[Concepts](https://herdr.dev/tui/docs/concepts/), [Agents](https://herdr.dev/tui/docs/agents/), [Agent automation](https://herdr.dev/tui/docs/agent-automation/), [Add Herdr support](https://herdr.dev/tui/docs/add-herdr-support/), [Integrations](https://herdr.dev/tui/docs/integrations/), [Marketplace](https://herdr.dev/tui/docs/marketplace/), [Connecting machines](https://herdr.dev/tui/docs/connecting-machines/), [Session state](https://herdr.dev/tui/docs/session-state/), [every setting](https://herdr.dev/tui/docs/config-reference/).

## Changes that touch us

| Version | Date | What |
|---|---|---|
| 0.9.4 | 13 Oct 2026 | `herdr plugin update`. A plugin that handles links gets the first click |
| 0.9.2 | 29 Sep 2026 | Breaking: `pane.graphics.*` is gone. Popups crop images |
| 0.9.0 | 7 Sep 2026 | Images in panes are on. Tokens in the sidebar take a style by their value |
| 0.7.5 | 21 Jul 2026 | Breaking: plugins belong to the user. `agent.view.set` |
| 0.7.4 | 15 Jul 2026 | Popup panes. Rows of the sidebar with tokens of one's own |
