# cmux, Herdr and Rex: what each can show, and where that is written

One place for every tool of the family, and for no tool alone. It holds facts about three terminals that run coding agents, each with its official page and the date it was read. What a tool of ours shows in them is that tool's own design, in its chapter of the design book.

| | cmux | Herdr | Rex |
|---|---|---|---|
| A terminal program of ours | Yes, in a pane | Yes: a pane, an overlay or a popup, declared by a plugin | Yes: a block, declared by a plugin, in the test version 1.1.0 |
| A web page of ours | Yes, in a browser pane or the Dock | No. The plugins' first version leaves it out | Not yet. The changelog says "other UI types coming later" |
| Status beside the workspace | Status pills, a progress bar and a log | Tokens that the person puts in their own sidebar settings | A state, by OSC 7501 |
| The state of an agent, by OSC 7501 | Yes, from 0.65.1 | Not found for the terminal version | Yes, it is Rex's own protocol |
| Notices | Yes | Yes, off until the person turns them on | Not read |
| Images | Not read | Yes, by the Kitty protocol | Not read |

Read on 26 December 2026: cmux 0.65.2.2, Herdr 0.9.5, Rex server 1.1.0-preview.4 and Rex for Mac 1.0.2.

## What this means for a view of ours

- A terminal screen reaches all three today.
- A page on the person's own computer reaches cmux today, and Rex once it takes other kinds of blocks.
- So a view takes its data from outside, knows nothing of the page around it, and works in a small space.

## Rules of this folder

1. Official pages alone are the source of a fact. A community page is marked as one.
2. Each fact names its page. "Not found" says where we looked, and "announced" is never written as "available".
3. An update changes the date, the version and the facts, and adds one line to the list of changes in the file.
4. Nothing here says what a tool of ours will do.
