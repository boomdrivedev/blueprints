# Rex

A terminal multiplexer whose sessions live in a server, by Superlogical. Read on 26 December 2026. Newest: Rex for Mac 1.0.2 (24 December), server 1.1.0-preview.4 (23 December). Start at <https://www.superlogical.com/rex/changelog>: the documentation is behind it.

## What another program can show

| What | The words of the page | State |
|---|---|---|
| A terminal program as a block | "You can now write 3rd party blocks that can have a terminal UI (other UI types coming later)." [Changelog](https://www.superlogical.com/rex/changelog), server 1.1.0-preview.1, 18 December 2026 | In the test version. "This isn't documented yet." |
| Any other kind of block | The same sentence: "other UI types coming later" | Announced, with no date and no kind named |
| A web page in a block | | Not found |
| A block written in Lua | "We now have an experimental API for writing full custom block types purely in Lua." Changelog, 1.1.0-preview.2, 21 December 2026 | In the test version |
| The state of a program | "A terminal escape sequence that lets a program tell the terminal what it is doing": `idle`, `working`, `done`, `blocked`, `error`. [Program status](https://www.superlogical.com/rex/docs/build/program-status), revision 0.4 | Available |
| A floating layer | `new_layer`: "Create a floating layer in a window." [Lua API](https://www.superlogical.com/rex/docs/reference/lua) | Available |

"Blocks run as an external process and are declared in `init.lua` with `rex.plugin`." The changelog warns that the features of 1.1.0 "may be unstable".

The documentation still says "Today a block is always a terminal" ([What's Rex](https://www.superlogical.com/rex/docs/what-is-rex)).

## Pages

[Installation](https://www.superlogical.com/rex/docs/installation), [the CLI](https://www.superlogical.com/rex/docs/automate/cli), [server API](https://www.superlogical.com/rex/docs/automate/server-api), [its methods](https://www.superlogical.com/rex/docs/reference/api), [Lua API](https://www.superlogical.com/rex/docs/reference/lua), [events](https://www.superlogical.com/rex/docs/reference/events), [settings](https://www.superlogical.com/rex/docs/customize/config), [custom UI](https://www.superlogical.com/rex/docs/customize/custom-ui), [program resume](https://www.superlogical.com/rex/docs/build/program-resume), [session restore](https://www.superlogical.com/rex/docs/features/session-restore), [remote access](https://www.superlogical.com/rex/docs/linux/remote-access), [the agent skill](https://www.superlogical.com/rex/docs/automate/agent-skill). Everything in one file: <https://www.superlogical.com/rex/docs/llms-full.txt>, of which we read the first sixth.

Earlier notes of ours, from 11 November 2026: [`rex-ecosystem.md`](../../design/research/2026-11-11-driving-notes/rex-ecosystem.md) and [Rex as Flume's second terminal](../../design/research/2026-11-11-rex-as-flumes-second-terminal.md).

## Changes that touch us

| Version | Date | What |
|---|---|---|
| Mac 1.0.2 | 24 Dec 2026 | Panes show blocks of plugins that draw a terminal interface |
| server 1.1.0-preview.2 | 21 Dec 2026 | Blocks written in Lua. A block that shows files |
| server 1.1.0-preview.1 | 18 Dec 2026 | Blocks of plugins. Blocks on another computer |
| server 0.1.0-preview.27 | 1 Dec 2026 | API revision 30 |
| server 0.1.0-preview.23 | 23 Nov 2026 | `REX_BLOCK` takes the place of `REX_SESSION` |
