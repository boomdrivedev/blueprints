# millpond in the console, and its place in the drive

A research talk, 2026-12-07, held with the person by the design
agent's researcher. The mockup is
[millpond in the console](2026-12-07-millpond-in-the-console.html):
open it in a browser and switch between its views.

## What this designs

The rail and the board stay the daily view of a drive: what waits for
you, and the work under way. The account's console gains an Inbox
section, where you read a drive's inbox in detail: each capture and
its signals with their moves, each source with its runs, and the rules
that launch work by themselves. millpond has no hosted product and no
service of its own; the section reads millpond's store for the drive,
as the board does. A proposed intent's card on the rail answers what
the signals become and how to work them, in one answer: an elaboration
of a kind, or a chore.

## Where things stand

Read on main of each repository and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| millpond takes each event once, keeps its raw files on the machine that took it, runs its sources on a timer, and launches what a rule matches | built: `land`, `run`, `tick`, `status` and `items` | millpond `crates/millpond/src/main.rs`, `openspec/specs/` |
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
  C --> W["Captures"]
  C --> SO["Sources"]
  C --> A["Rules"]
```

Both views read the same store. The drive's page shows only what needs
you or is moving. The console shows all of it, including what was
handled, dropped or never arrived. The pages use the domain's words,
as the lineage names them: capture, signal, intent, elaboration, rule
and source.

| What came in | On the drive's page | In the console's Inbox |
|---|---|---|
| A release a rule matches | Operation's updates panel, as decided | Its capture, its signal marked with the rule, the place it launched and whether that landed |
| Signals curation joins into a proposed intent | A card on the rail that names the intent and how to work it (section 5). Your yes puts the intent in Inception. | Its capture, each signal marked "proposed", with the intent |
| A signal attached to an open intent | A quote on that intent in the drawer | Its capture, the signal marked "attached", with the intent |
| Signals still unmoved | The count at the head of Inception | Its capture, each signal marked "unmoved" |
| A signal dropped | Nothing | Its capture, the signal marked "dropped", with why |
| A capture no host can read | A line on the rail that names the host | Its capture, marked "unread", naming the host that holds its raw material |
| A source whose run failed | A line on the rail | The source's row on Sources, red, with what the run printed |

The Inception column draws each open intent as a thread with its
elaborations as beads, the form the accepted rule gives it. Its head
shows the inbox's count, "Inbox · 6 unmoved", and opens the console's
Captures for this drive. No capture or signal is a card on the board.

## 2. The console's Inbox section

A section between Repositories and Releases, with a drive picker at its
head, since each drive has one inbox. Its three pages read; none of
them changes anything. Each row has "Open on the drive", which opens it
in the drive's drawer, where the rail's answers are given.

| Page | What it shows |
|---|---|
| **Captures** | Each capture, newest first: its event's time, its source, its title, and its signals with the move each took. Filters by source and by move: unmoved, proposed, rule, attached, dropped and unread. A capture opens to its signals with their quotes, the facts read from it such as a version or a meeting's attendees, the host and path of its raw material, and its lineage. |
| **Sources** | Each source: what it listens to, its host, its schedule, its last run and whether it failed, its captures this week, and its last runs. The cloud's own words, from the palette and channels, show as a source with no host. |
| **Rules** | Each rule of the drive's policy: what it matches, the kind it launches and in which repository, its window, and this week's count of launches, those that landed with no agent, those an agent stepped into, and those that wait on a person. It links to the file that holds the policy, and "Change" raises a chore on the rail. |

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
checked like any other change, and the Rules page links to it. The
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


## 5. A proposed intent's card: what the signals become, and how to work them

```mermaid
flowchart LR
  sig["signals, unmoved"] --> cur["curation"]
  cur --> card["a card on the rail:<br/>intent proposed,<br/>with how to work it"]
  card -->|"yes: an elaboration kind"| el["elaboration<br/>mockup, research, explore"]
  card -->|"yes: a chore kind"| ch["chore<br/>lands, no plan"]
  card -->|"route: an open intent"| at["signals attached there"]
  card -->|"split"| two["two proposed intents"]
  card -->|"drop"| dr["signals dropped"]
  el --> cl["claims proposed to Boom"]
```

The accepted lineage gives the person two acts on new work: the
intent's yes, drop or split, and how to work it, which millpond records
as `intent-answered` and `routed`. Curation already knows enough to
propose both. So the card that proposes an intent also names the route:
an elaboration kind, such as a mockup or a research talk, or a chore
kind on one repository. A yes answers both, and millpond records both.
"route" opens the drawer to pick another kind, a chore on another
repository, or an open intent to add the signals to. The mockup's "a
proposed intent" view draws it.

| Option | What it costs |
|---|---|
| **A. One card answers the intent and its route; a chore is an intent whose route is a chore kind** | Two accepted cloud invariants let curation raise a chore with no intent. Each takes a new version, and the chore keeps an intent behind it, so its history reads from its signals. |
| B. Two cards in turn: the intent's yes, then its route | Every new piece of work waits on two answers, the second asked only after the first. |
| C. Curation routes a signal straight to a chore with no intent, and an intent's card names only elaborations | The accepted lineage puts every chore after an intent's route, and changes. A chore's history skips from its signal to its landing. |

**Recommendation: A.** It keeps the lineage as accepted, and asks you
once. Chores that curation proposes for one repository still fold into
one card, one row each.

The kinds the card offers are those that take an intent, as each kind
declares its input, and that a host of the drive holds. A kind that no
host holds is never offered, as the accepted rule on kinds gives it.

## 6. What the earlier designs hold for Inception

Read in Flywheel Next's `definitions/` (agentplot/flywheel-next at
f2ce8e3, kept for reference) and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| An intent is a thread of design work about one subject, with many elaborations over its life; its card answers yes, drop or split | decided, accepted | Boom `the-lineage`, `a-split-intent-reads-split`; Flywheel Next `intent.yaml` |
| An intent has at most one elaboration waiting for approval; while the intent is proposed, its elaboration's decision folds into the intent's card | decided, accepted | Boom `an-intent-has-at-most-one-elaboration-awaiting-approval` |
| One elaboration can cover several intents, with one decision | decided, accepted | Boom `an-elaboration-over-several-intents-is-one-item` |
| An elaboration is a flume kind whose last stage proposes claims to Boom | decided, accepted | Boom `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom` |
| Flywheel Next's elaboration types each carried a label and one line for the picker: prototype, conversation, research | built in Flywheel Next | Flywheel Next `elaboration-types/standing@3.yaml`, `with-operator@4.yaml`, `self-closing@3.yaml` |
| An intent draws as a thread with no box, its elaborations as beads | decided, accepted | Boom `each-sorts-form-is-fixed` |
| A larger feature is an intent with several bolts; a plan takes one intent, and a bolt can hold units of several plans | decided, accepted; the plan's part waits on you | Boom `a-bolt-ships-alone-and-holds-no-bolts-and-a-larger-feature-is-an-intent-with-several-bolts`, `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans` |
| Curation routes a signal to a chore with no intent | decided, accepted, and at odds with the lineage | Boom `a-curation-run-opens-no-intent-and-starts-no-work`, `a-chore-with-no-bolt-is-proposed-on-its-repository` |
| The page shows captures and signals in Inception | in the cloud's roadmap, change 3.6 | boomdrive-cloud `design/roadmap.md` |

Three things are not designed anywhere yet:

1. **Where a kind's one line on the card comes from.** Flywheel Next
   kept a label and a line on each type. A flume kind has no such field
   in any claim.
2. **How an intent draws once its work moves on.** Boom fixes the
   thread and its beads in Inception, and that a larger feature is an
   intent with several bolts. Nothing says whether the thread runs on
   into Bolt plan and Construction, or how its bolts show it.
3. **The roadmap's change 3.6** puts captures and signals in Inception,
   where this design puts them in the console.

The second needs a talk of its own, on the Inception column and how an
intent nests its elaborations, plans and bolts.

## What it takes

Each is proposed, for the design agent to turn into units once you
accept the claims:

- **boomdrive-cloud:** the console's Inbox section, with Captures,
  Sources and Rules, and the count at the head of Inception that opens
  it.
- **boomdrive-cloud:** a proposed intent's card that names its route,
  the drawer to change it, and the rail's line for a source whose run
  failed.
- **millpond:** the end of each run as a record in its store for the
  drive, and its policy read from a file in the repository a drive
  names, inside the roadmap's change 3.1.
- **millpond:** its README brought up to what main holds.
- **the planner:** change 3.6 of the cloud's roadmap says the console's
  Captures, not Inception, shows captures and signals.
- **the design agent:** a research talk on the Inception column, and
  how an intent nests its elaborations, plans and bolts.

## In Boom

Two narratives hold the claims, each one batch for one accept:

- `the-drives-inbox-on-its-page-and-in-the-console`, for
  boomdrive-cloud. It proposes
  `the-console-reads-each-drives-inbox-in-detail`,
  `inception-draws-intents-and-heads-with-the-inboxs-count`,
  `a-proposed-intents-card-names-how-to-work-it` and
  `a-sources-failed-run-is-an-attention-line`, and new versions of
  `a-curation-run-opens-no-intent-and-starts-no-work` and
  `a-chore-with-no-bolt-is-proposed-on-its-repository`.
- `millponds-runs-and-settings-for-a-drive`, for millpond. It proposes
  `millpond-records-the-end-of-each-run-in-its-store` and
  `a-drives-millpond-settings-live-in-a-repository-the-drive-names`.

## What was decided

Each decision below is the person's, made in this talk on 2026-12-07
and 2026-12-08. The claims that hold them wait in Boom for the person's
accept.

1. **The account's console holds a section for a drive's inbox and its
   sources, read in detail; the rail and the board stay the daily
   view.** millpond has no hosted product and no service of its own:
   the section reads millpond's store for the drive.
2. **A card about new signals decides what they become: an intent with
   an elaboration, such as a mockup, or a chore.** Section 5 gives the
   design, and its recommendation is in Boom as a proposed decision.
3. **The mockup is the design of the console's Inbox section and of the
   proposed intent's card.** Its sections 3 and 4, the runs and where
   the policy lives, are in Boom as proposed decisions.
