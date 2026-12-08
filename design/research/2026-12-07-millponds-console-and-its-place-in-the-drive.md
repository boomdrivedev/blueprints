# millpond's console, and its place in the drive

A research talk, 2026-12-07, held with the person by the design
agent's researcher. It follows the talk on timber's deploys of the same
day, which gave timber a console of its own and drew its records into a
drive's Operation column.

## What this designs

Where millpond shows in Boomdrive Cloud. Whether millpond has pages of
its own for someone who uses it without the rest of Boomdrive. Where
each part of millpond sits on a drive's page: what came in, what
millpond launched by itself, and what waits for you. And where a
drive's millpond settings live and show once its inbox moves into the
cloud.

## Where things stand

Read on main of each repository and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| millpond takes each event once, keeps its raw files on the machine that took it, runs its sources on a timer, and launches what an automatic setting matches | built: `land`, `run`, `tick`, `status` and `items` | millpond `crates/millpond/src/main.rs`, `openspec/specs/` |
| Claude reads and sorts what came in through millpond's tools, millpond sends work to flume, and a herdr panel shows what waits | decided, not built | blueprints `design/millpond/requirements.md`, parts A.6 to A.9 and section 9; millpond's site roadmap, steps P4 to P6 |
| millpond's README says no code exists | out of date: the code above is on main | millpond `README.md` |
| The inbox is a shared git branch, with its settings in `.config/millpond.toml` at that branch's root | built | millpond `crates/millpond/src/settings.rs` |
| millpond keeps a store for each drive, synced through the cloud, in place of the branch | decided, not built | boomdrive-cloud `design/roadmap.md`, change 3.1; Boom `each-tool-keeps-its-own-store-for-each-drive`, `a-drive-copies-one-inbox-whole` |
| The page shows the drive's inbox under Inception, and your answers go into millpond's store | decided, not built | boomdrive-cloud `design/roadmap.md`, changes 3.6 and 3.7; `design/from-crew-to-boomdrive.html`, the update path |
| The Inception column is on the board, with nothing in it | built | boomdrive-cloud `packages/ui/src/components/board.tsx` |
| What millpond launches by itself shows in Operation's updates panel and asks you nothing | decided, accepted | Boom `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder`; the panel is section 08 of `design/research/2026-11-11-update-ladder.html` |
| Words typed in the palette or a channel that answer nothing go into the drive's inbox | decided, accepted | Boom `words-the-control-plane-takes-are-offered-to-the-inbox` |
| Something no machine can read raises a line on the rail naming the machine | decided, accepted | Boom `an-unreadable-capture-is-an-attention-line` |
| A version timber refuses, or a deploy that fails, reaches the inbox | decided, accepted | Boom `a-version-timbers-gate-refuses-is-a-signal-to-millpond`, `operation-draws-each-repositorys-channels-from-timbers-store` |
| The account's console has Overview, People, Machines, Repositories and Plan, and answers no question: a change that needs a machine raises a line on the rail | decided, accepted; the console page is built | Boom `an-accounts-page-is-its-console`, `the-console-answers-no-decision`; boomdrive-cloud `packages/ui/src/views/console.tsx` |
| timber alone is a console in the same cloud, at timber.dev | decided, accepted today | Boom `timber-dev-is-a-way-into-the-same-cloud` |
| Without the cloud, each tool lists what waits on you, and no one list holds them all | decided, accepted | Boom `a-store-syncs-only-through-boomdrive-cloud` |
| Two hosted products, timber.dev and Boomdrive Cloud; millpond is one of the open tools you run yourself | proposed, in a brand spike | strategy `commercial/river-driver/brand-spikes/index.html` |

## 1. millpond on its own: a console, or none

```mermaid
flowchart LR
  subgraph machine["one machine, no cloud"]
    src["releases, meetings,<br/>a dropped file"] --> mp["millpond"]
    mp -->|"launch"| fl["flume"]
    fl --> sl["sluice"]
  end
  you["you"] -.->|"herdr panel,<br/>a Claude session"| mp
```

timber earned a console of its own because its records stand alone: a
version, where it runs, and your yes to move it. Someone who uses timber
and nothing else still has all of that.

millpond is different. What comes in becomes work only when flume runs
it on a machine and sluice merges it. So millpond alone is millpond,
flume and sluice together on one machine, and the page that shows the
work between "sent" and "merged" is the drive's page.

| Option | What it costs |
|---|---|
| **A. No console of its own.** Alone, millpond is its command line, its herdr panel and a Claude session on one machine. In the cloud it is part of Boomdrive. | Someone who wants their inbox on a web page signs up for Boomdrive's Free plan. Nothing more to build. |
| B. A console of its own in the same cloud, as timber.dev is: Inbox, Waiting on you, Sources, Automatic updates and History | A third way in: a site, a sign-up and a plan on the ladder. Its pages show "sent to flume" and "merged" with nothing between, since that plan syncs no store of flume's. |
| C. One "updates" product: headwater, millpond, flume, sluice and timber's channels, for keeping repositories up to date | Boomdrive without planning, priced as a second product that overlaps the first. |

**Recommendation: A.** millpond's job is to turn what happens outside a
repository into work, and the work happens in flume and sluice. A page
that shows millpond without them shows half the path. The pages built
for Boomdrive can serve B later by a plan's entitlement, as timber's do,
so A closes no door.

## 2. millpond on the drive's page

```mermaid
flowchart LR
  in(["something comes in"]) --> mp["the drive's inbox"]
  mp -->|"an automatic setting<br/>matches"| op["Operation:<br/>the updates panel"]
  mp -->|"Claude sorts it<br/>into proposed work"| rail["the rail:<br/>Start work on this?"]
  rail -->|"your yes"| inc["Inception:<br/>a card"]
  inc --> bp["Bolt plan"]
  mp -->|"no machine<br/>can read it"| att["the rail:<br/>a line naming the machine"]
  mp -->|"dropped,<br/>with why"| list["the inbox list"]
```

The question is where the inbox itself shows: every release, note and
failed deploy, before and after anything is done with it.

| Option | What it costs |
|---|---|
| A. Each new thing as a card in Inception | The column fills with releases. The update ladder's sample week had 20 updates, 17 of them merged with no agent. |
| **B. Inception holds work being shaped; the inbox is a list in the drawer** | A count at the head of Inception, "Inbox · 6 new", opens the list. One more view in the drawer. |
| C. The inbox as a page of its own under the drive | A second page for each drive. The accepted shape of the drive's page is a header, the gauge, the rail, the board and one drawer. |

**Recommendation: B.** The board stays a picture of work, and the
updates that ran by themselves already have their place in Operation.

What you see, and where:

| What came in | Where you see it |
|---|---|
| A release an automatic setting matches | Operation's updates panel, as decided. The inbox list marks it "launched". |
| Something Claude sorts into proposed work | A card on the rail: "Start work on this?" Your yes puts it in Inception. |
| Something that adds to work already under way | On that work's card in the drawer, as a quote from where it came. |
| Something dropped | The inbox list, with why. You can bring it back from there. |
| Something no machine can read | A line on the rail that names the machine. |
| A refused version or a failed deploy | The inbox list, and from there the rail. |

The inbox list in the drawer: newest first, each row with its source,
when it happened and what became of it. Four filters: new, sorted,
launched and dropped. A row opens what came in, with the quote Claude
took from it and a way to the raw file on the machine that holds it.

## 3. millpond in the account's pages

A drive's millpond settings say which sources it listens to, on which
machine and how often, and which automatic settings launch work by
themselves.

| Option | What it costs |
|---|---|
| **A. A Sources page in the account's console**, beside Machines and Repositories. For each drive: its sources, each with its machine, how often it runs, its last run and whether that run failed; and its automatic settings, each with what it launched this week. | One more console page. It changes nothing itself: a change raises a chore on the rail, since the console answers no question. |
| B. The same, in the drawer, from the head of the inbox list | Setup and the day's work share one drawer. |
| C. Not in the cloud: you read the settings file in its repository | You learn a source has stopped only when nothing comes in. |

**Recommendation: A.** Sources are setup, like machines and
repositories, and the console is where setup lives. A source whose run
fails also raises a line on the rail, so you hear of it without opening
the console.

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
checked like any other change, and the console shows it as merged. The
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

[[rules]]                     # an automatic setting: the family's own releases update at once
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

- **boomdrive-cloud:** the inbox list in the drawer, the count at the
  head of Inception, and "Start work on this?" on the rail, inside the
  roadmap's changes 3.6 and 3.7.
- **boomdrive-cloud:** a Sources page in the account's console, and a
  rail line when a source's run fails.
- **millpond:** its settings read from a file in the repository a drive
  names, inside the roadmap's change 3.1.
- **millpond:** its README brought up to what main holds.

## What was decided

Nothing yet.
