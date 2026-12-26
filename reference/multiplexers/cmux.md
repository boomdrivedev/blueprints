# cmux

A terminal for coding agents on macOS, by Manaflow, built on Ghostty. Read on 26 December 2026. Newest release: 0.65.2.2, 27 October 2026. Start at <https://cmux.com/llms.txt>, since the page <https://cmux.com/docs> shows only its title to a reader without a browser.

## What another program can show

| What | The words of the page | Page |
|---|---|---|
| A web page in a pane | "opens one tab, which is either a terminal or a browser". Its example loads `http://localhost:6006` | [Custom commands](https://cmux.com/docs/custom-commands) |
| The same, from the command line | "The cmux browser command group provides browser automation against cmux browser surfaces." `cmux browser open <url>` | [Browser automation](https://cmux.com/docs/browser-automation) |
| A page or a program in the right sidebar | "Terminal controls run commands in Ghostty-backed sections, while browser controls embed web pages." | [Dock](https://cmux.com/docs/dock) |
| A split | "Create a new split pane. Directions: left, right, up, down." `cmux new-split` | [CLI](https://cmux.com/docs/api) |
| Status, progress and log | "Set status pills, progress bars, and log entries in the sidebar for any workspace." | [CLI](https://cmux.com/docs/api) |
| The state of an agent | "Programs can report idle, working, blocked, done, or error with OSC 7501, and the workspace sidebar shows it." From 0.65.1 | [Changelog](https://cmux.com/docs/changelog) |
| A notice | "allowing AI agents and scripts to alert you when they need attention". `cmux notify`, OSC 777, OSC 99 | [Notifications](https://cmux.com/docs/notifications) |

**Who may speak to it.** "Only processes spawned inside cmux terminals can connect." A program from outside needs the setting `CMUX_SOCKET_MODE=allowAll` ([CLI](https://cmux.com/docs/api)).

**Not found:** a general plugin API, and a way to register a kind of pane. Sidebars of one's own are in beta (changelog, 0.65.0 and 0.65.1), with no page of documentation.

## Pages not read yet

[Skills](https://cmux.com/docs/skills), [SSH](https://cmux.com/docs/ssh), [Remote tmux](https://cmux.com/docs/remote-tmux), [Configuration](https://cmux.com/docs/configuration), [Session restore](https://cmux.com/docs/session-restore), [Concepts](https://cmux.com/docs/concepts), the pages of each agent, and [cmux-next](https://cmux.com/docs/nightly/next), the next version, with its [CLI and MCP](https://cmux.com/docs/nightly/next/cli).

## Changes that touch us

| Version | Date | What |
|---|---|---|
| 0.65.2 | 14 Oct 2026 | Return reaches forms in browser panes |
| 0.65.1 | 12 Oct 2026 | OSC 7501. Browser panes load pages through `cmux ssh` |
| 0.65.0 | 5 Oct 2026 | Packs, sidebars of one's own in beta, the Dock on by default |
| 0.64.23 | 14 Sep 2026 | Automations. `--command` on `new-split`, `new-pane` and `new-surface` |
