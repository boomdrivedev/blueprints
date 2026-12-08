# millpond in the console, and its place in the drive

A research talk, 2026-12-07, held with the person by the design
agent's researcher. The mockup is
[millpond in the console](2026-12-07-millpond-in-the-console.html):
open it in a browser and switch between its views.

## What this designs

The rail and the board stay the daily view of a drive: what waits for
you, and the work under way. The account's console gains an Inbox
section, where you read a drive's inbox in detail: everything that came
in and what became of it, each source with its runs, and the settings
that launch work by themselves. millpond has no hosted product and no
service of its own; the section reads millpond's store for the drive,
as the board does.

## Where things stand

Read on main of each repository and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| millpond takes each event once, keeps its raw files on the machine that took it, runs its sources on a timer, and launches what an automatic setting matches | built: `land`, `run`, `tick`, `status` and `items` | millpond `crates/millpond/src/main.rs`, `openspec/specs/` |
| Claude reads and sorts what came in through millpond's tools, millpond sends work to flume, and a herdr panel shows what waits | decided, not built | blueprints `design/millpond/requirements.md`, parts A.6 to A.9 and section 9; millpond's site roadmap, steps P4 to P6 |
| millpond's README says no code exists | out of date: the code above is on main | millpond `README.md` |
| The inbox is a shared git branch, with its settings in `.config/millpond.toml` at that branch's root | built | millpond `crates/millpond/src/settings.rs` |
| Each source's last run, and only its last, is kept in a file on the machine that ran it, and `millpond status` reports it there | built | millpond `crates/millpond/src/state.rs` |
| millpond keeps a store for each drive, synced through the cloud, in place of the branch: what came in, what Claude read from it, the work it became and where that work went | decided, not built | boomdrive-cloud `design/roadmap.md`, change 3.1; Boom `each-tool-keeps-its-own-store-for-each-drive`, `a-drive-copies-one-inbox-whole` |
| The page shows the drive's inbox under Inception, and your answers go into millpond's store | decided, not built | boomdrive-cloud `design/roadmap.md`, changes 3.6 and 3.7; `design/from-crew-to-boomdrive.html`, the update path |
| The Inception column is on the board, with nothing in it | built | boomdrive-cloud `packages/ui/src/components/board.tsx` |
| What millpond launches by itself shows in Operation's updates panel and asks you nothing | decided, accepted | Boom `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder`; the panel is section 08 of `design/research/2026-11-11-update-ladder.html` |
| Words typed in the palette or a channel that answer nothing go into the drive's inbox | decided, accepted | Boom `words-the-control-plane-takes-are-offered-to-the-inbox` |
| Something no machine can read raises a line on the rail naming the machine | decided, accepted | Boom `an-unreadable-capture-is-an-attention-line` |
| A version timber refuses, or a deploy that fails, reaches the inbox | decided, accepted | Boom `a-version-timbers-gate-refuses-is-a-signal-to-millpond`, `operation-draws-each-repositorys-channels-from-timbers-store` |
| The console's sections are Overview, People, Machines, Repositories, Releases and Plan | built | boomdrive-cloud `packages/ui/src/views/console.tsx` |
| The console answers no question: a change that needs a machine raises a line on the rail | decided, accepted | Boom `the-console-answers-no-decision`, `an-accounts-page-is-its-console` |

## 1. Two views of one inbox

```mermaid
flowchart LR
  S[("millpond's store<br/>for the drive")]
  S --> D["the drive's page<br/>daily"]
  S --> C["the console's Inbox<br/>in detail"]
  D --> R["rail: what waits for you"]
  D --> B["board: work being shaped,<br/>updates that ran"]
  C --> W["What came in"]
  C --> SO["Sources"]
  C --> A["Automatic updates"]
```

Both views read the same store. The drive's page shows only what needs
you or is moving. The console shows all of it, including what was
handled, dropped or never arrived.

| What came in | On the drive's page | In the console's Inbox |
|---|---|---|
| A release an automatic setting matches | Operation's updates panel, as decided | Its row, marked "launched", with the place it started and whether that merged |
| Something Claude sorts into proposed work | A card on the rail: "Start work on this?" Your yes puts it in Inception. | Its row, marked "waiting on you", with the quote Claude took |
| Something that adds to work already under way | A quote on that work's card in the drawer | Its row, naming the work it joined |
| Something still to be sorted | The count at the head of Inception | Its row, marked "new" |
| Something dropped | Nothing | Its row, with why it was dropped |
| Something no machine can read | A line on the rail that names the machine | Its row, marked "unread", naming the machine that holds the file |
| A source whose run failed | A line on the rail | The source's row on Sources, red, with what the run printed |

The head of the Inception column shows the inbox's count, "Inbox · 6
new", and opens the console's What came in for this drive.

## 2. The console's Inbox section

A section between Repositories and Releases, with a drive picker at its
head, since each drive has one inbox. Its three pages read; none of
them changes anything. Each row has "Open on the drive", which opens it
in the drive's drawer, where the rail's answers are given.

| Page | What it shows |
|---|---|
| **What came in** | Every event, newest first: when it happened, its source, its title, and what became of it. Filters by source and by what became of it: new, waiting on you, launched, joined, dropped and unread. A row opens to the quotes Claude took, the facts read from it such as a version or the people in a meeting, the machine and folder that hold its raw file, and each step since it came in. |
| **Sources** | Each source: what it listens to, the machine it runs on, how often, its last run and whether it failed, how many new events it brought this week, and its last ten runs. The cloud's own words, from the palette and channels, show as a source with no machine. |
| **Automatic updates** | Each setting that launches work by itself: what it matches, in plain words, the work it launches and on which repository, how long it gathers before it launches, and this week's count of launched, merged with no agent, needed an agent and waiting on you. It links to the file that holds it, and "Change" raises a chore on the rail. |

| Option | What it costs |
|---|---|
| **A. One Inbox section in the console, three pages, a drive picker** | One section to build. Reading the inbox means leaving the drive's page, which is the point: the drive's page stays the daily view. |
| B. An Inbox tab on each drive's page beside the board | The accepted shape of the drive's page is a header, the gauge, the rail, the board and one drawer, and a tab adds a second page to it. |
| C. Sources in the console, and the drive's drawer listing what came in | Two places to look for one inbox. |

**Recommendation: A.** It sits where the account's other setup sits,
beside Machines and Repositories, and leaves the drive's page as it is.

## 3. The runs the Sources page shows

The Sources page needs each source's runs, and the cloud holds none of
them: millpond keeps only the last run, in a file on the machine that
ran it.

| Option | What it costs |
|---|---|
| **A. The end of each run is a record in millpond's store for the drive**: when it ran, on which machine, how many events it offered, how many were new, and, for a failure, its last lines with every secret taken out | A source that runs every 30 minutes adds 48 records a day. The machine's own file stays, for `millpond status` without the cloud. |
| B. flume's link from each machine to the cloud carries millpond's last run | One tool carrying another's records, which the accepted rule of a store for each tool forbids. |
| C. Sources shows only what each source brought in, and no runs | A source that has stopped shows only as silence. |

**Recommendation: A.** It joins change 3.1, which builds the store.

## 4. Where the settings live once the inbox is a store

Today the settings file sits at the root of the inbox's branch. Once
millpond keeps a store for each drive in place of the branch, that file
has no branch to sit on.

| Option | What it costs |
|---|---|
| **A. A file in one repository the drive names for it**, changed by a chore that sluice merges | Each drive names that repository once. A change waits for its checks. |
| B. Records in millpond's store, changed from the console | A change runs with no review and no checks, and a fleet that writes settings by Nix gets a second writer beside it. |
| C. The policy machine's own settings | One drive's settings live on one machine, and move when that machine changes. |

**Recommendation: A.** A setting that launches agents is reviewed and
checked like any other change, and Automatic updates links to it. The
file keeps the shape millpond reads today:

```toml
# .config/millpond.toml, in the repository the drive names for its inbox
[adapters.releases]           # headwater's releases of what the drive's repositories pin
host = "deneb"
schedule = "*/30 * * * *"     # every 30 minutes

[policy]
host = "deneb"                # the one machine whose timer closes each launch's window

[priorities]
normal = 20

[[rules]]                     # an automatic update: the family's own releases update at once
name = "family"
when = { fact = "identity", contains = "pkg:github/boomdrivedev/" }
kind = "update"
repository = "boomdrivedev/blueprints"
priority = "normal"
window = "*/10 * * * *"       # gathers what matched in 10 minutes into one launch
```

## What it takes

Each is proposed, for the design agent to turn into records and units
once the person decides:

- **boomdrive-cloud:** the console's Inbox section, with What came in,
  Sources and Automatic updates, and the count at the head of
  Inception that opens it.
- **boomdrive-cloud:** the rail's "Start work on this?" and its line
  for a source whose run failed, inside the roadmap's change 3.7.
- **millpond:** the end of each run as a record in its store for the
  drive, inside the roadmap's change 3.1.
- **millpond:** its settings read from a file in the repository a drive
  names, inside the roadmap's change 3.1.
- **millpond:** its README brought up to what main holds.

## What was decided

Each decision below is the person's, made in this talk on 2026-12-07.
The design agent records each afterwards where it belongs.

1. **The account's console holds a section for a drive's inbox and its
   sources, read in detail; the rail and the board stay the daily
   view.** millpond has no hosted product and no service of its own:
   the section reads millpond's store for the drive.
