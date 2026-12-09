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

## 7. Meetings: who said it, and which project

Asked on 2026-12-09: rules on meeting captures, projects to track
meetings by, and the weight of who said something. The mockup's
"acme: Captures", "acme: Rules" and "acme: People and projects" views
draw it, in an example drive that works for clients.

Read on main of weir and in Boom on 2026-12-09.

| What | State | Where it was read |
|---|---|---|
| The people list: `[[person]]` with name, addresses, names, role and teams; `[[org]]` with name, domains and client; `[about]` with the teams and repositories a reader picks from | built, accepted | weir `crates/weir-policy/tests/c9.toml`; Boom `weir-policy-holds-the-facts-and-the-policy-and-a-rules-move-is-formed-at-the-tip-its-write-lands-on` |
| A reader's facts, from closed lists: says (decision, request, action, risk, question), speaker, about, owner and due | built, accepted | weir `crates/weir-policy/src/fact.rs`; blueprints `design/millpond/requirements.md`, clause 126 |
| Each attendee's and speaker's name, role, teams, org and client, joined from the people list each time a rule reads, and written in no record | built, accepted | Boom `a-fact-is-a-name-with-values-of-one-of-three-sorts` |
| A rule's tests: all, any, not, older, is, in, exists and contains | built | weir `crates/weir-policy/src/policy.rs` |
| A rule that names no read fact runs as its capture lands, before any reader | built, accepted | weir `crates/weir-policy/src/reading.rs`; millpond's statement, clause 127 |
| A rule reads facts alone; its outcome, priority and window are its keeper's | built, accepted | Boom `a-rule-reads-facts-and-age-alone-and-its-keeper-sets-its-outcome` |
| An intent's weight is a count of its signals, their sources and their span | decided, accepted | Boom `an-items-signals-and-weight-are-read-from-standing-moves` |
| A project | not designed | |

So who said something already counts. A speaker's role joins from the
people list, and a rule keys on `speaker.role`, such as a manager's or
an executive's decision raised to elevated. The rule's keeper sets that
priority. Weight stays a count.

```mermaid
flowchart LR
  m(["a meeting lands"]) --> j1["join: attendees,<br/>orgs, project"]
  j1 --> r1{"a rule on stated<br/>or joined facts"}
  r1 -->|"stand-ups"| drop["dropped, never read"]
  r1 -->|"none"| rd["a reader:<br/>says, speaker, owner, due"]
  rd --> j2["join: speaker's<br/>role, org"]
  j2 --> r2{"a rule on<br/>read facts"}
  r2 -->|"a client's ask"| urg["a person's turn, urgent"]
  r2 -->|"a project decision"| ele["a person's turn, elevated"]
  r2 -->|"an owned action"| dig["digest, each morning"]
  r2 -->|"none"| cur["curation"]
```

### A project

| Option | What it costs |
|---|---|
| **A. A project is an entry of the people list.** A meeting joins it from its title, its attendees' orgs or the projects its attendees name, as it lands | One more table in the settings for the keeper to keep. A meeting that two projects could claim joins neither. |
| B. A reader picks the project from the drive's projects, as it picks `about` | Every project rule waits for a reading, and a model guesses what the settings could look up. |
| C. A project is a repository or a team, which `about` already names | A client's project across two repositories, or one with no repository yet, has no name. |

**Recommendation: A**, with the reader's `about` also picking from the
projects' names, for a signal about a project that its meeting did not
join. The settings, as the mockup's "acme: People and projects" shows them:

```toml
[[project]]
name = "Globex portal"
orgs = ["Globex"]                    # the orgs it is for; client where the org says so
teams = ["web"]
repositories = ["acme/web-app"]
titles = ["Globex", "portal sync"]   # a meeting whose title holds one of these is about it

[[person]]
name = "Dana Reyes"
addresses = ["dana@acme.com"]
role = "executive"
projects = ["Globex portal"]         # the projects a person names, the last way a meeting joins one
```

A meeting joins one project, in this order: the project whose title
mark its title holds; else the one project that holds its attendees'
orgs; else the one project that its attendees name. A title, an org or
a set of names that marks two projects joins neither at that step. The
join gives three facts: `project`, `project.org` and `project.client`.
They are joined facts, so a rule on them runs as the meeting lands, and
they follow the settings when a project changes.

### The meeting rules

The mockup's "acme: Rules" holds them, in order:

```toml
[[rules]]
name = "stand-ups"
when = { fact = "title", contains = "stand-up" }
drop = "a stand-up"

[[rules]]
name = "a-clients-ask"
when = { all = [
  { fact = "says", is = "request" },
  { fact = "project.client", is = true },
  { any = [{ fact = "speaker.role", is = "executive" }, { fact = "speaker.client", is = true }] },
] }
person = "a client's ask"
priority = "urgent"

[[rules]]
name = "project-decisions"
when = { all = [
  { fact = "says", is = "decision" },
  { fact = "project", exists = true },
  { fact = "speaker.role", in = ["manager", "executive"] },
] }
person = "a decision on a project"
priority = "elevated"
window = "0 17 * * 1-5"              # gathers a working day's decisions into one turn

[[rules]]
name = "actions-digest"
when = { all = [
  { fact = "says", is = "action" },
  { fact = "owner", exists = true },
  { fact = "due", exists = true },
] }
kind = "digest"
repository = "acme/handbook"
priority = "normal"
window = "0 8 * * 1-5"               # one digest each working morning
```

Anything else anyone says matches no rule and stays for curation.

### What the console needs to filter by project and role

A project and a role are joined facts: written in no record, and joined
from the settings each time they are read. Only weir's own code reads
the people list. So the console's filters need the settings in the
cloud, and weir's code to join them.

| Option | What it costs |
|---|---|
| **A. millpond records each version of the settings it reads in its store; the console joins with weir's own code, built for the cloud** | The settings, names and addresses among them, sync to the cloud with the inbox. weir's code builds for a second target. |
| B. millpond writes each signal's joined facts with it | Breaks the accepted rule that a joined fact is in no record; a change to the people list would not reach a signal already written. |
| C. The page joins in its own code | A second reader of the people list, which an accepted weir rule forbids. |

**Recommendation: A.** The Rules and "People and projects" pages read
the same recorded settings.

## 8. Releases, down to each pin and up to each manager

Asked on 2026-12-09: headwater's main use, a library's release pulled
down into each project that pins it, and the reverse, release notes
rolled up to the managers of a project, from the beginning. The design
is the update ladder's (`2026-11-11-update-ladder.html`, sections 03,
05 and 06, and `2026-11-11-a-new-version-reaches-every-machine.md`).
The mockup's "acme: Rules", "acme: Captures", "a manager's digest" and
"drives, linked" views draw it.

Read on main of headwater and weir, and in Boom, on 2026-12-09.

| What | State | Where it was read |
|---|---|---|
| headwater's capture: one repository a run, one capture for each release newer than its pin, keyed by the release alone | built | headwater `crates/headwater/src/main.rs`; its statement, the adapter's capture |
| A rule launches in the one repository it names | built | weir `crates/weir-policy/tests/c9.toml` |
| A rule's item that names a kind launches through flume, and the board shows it in Operation | decided, accepted | Boom `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder` |
| timber's publishes reach millpond as captures | decided, accepted | Boom `a-store-syncs-only-through-boomdrive-cloud` |
| headwater reads another drive's publish; what carries it between drives is open | designed | blueprints `design/headwater/requirements.md`, C.3 and section 10 |
| A `digest` kind: an agent reads the week's notes and writes one page | proposed in the ladder | blueprints `design/research/2026-11-11-update-ladder.html`, 06 |
| An executive's drive watching each team's drive | proposed in the ladder | the same, 06 |

One gap shows at once. A drive has one inbox, and the key names the
release alone. So when two repositories of a drive pin tokio, the
second repository's offer of tokio 1.43.0 is held as already taken,
and only the first repository is updated.

```mermaid
flowchart TB
  lib(["a library's release"]) --> hw["headwater: one capture,<br/>pinned_by: 3 repositories"]
  hw --> rule["a rule aimed at<br/>each pinning repository"]
  rule --> p1["update in acme/web-app"]
  rule --> p2["update in acme/infra"]
  rule --> p3["update in acme/platform-tools"]
  pub(["timber publishes<br/>acme/infra 2.4.0"]) --> join["joins its project<br/>by its repository"]
  join --> dg["digest each Monday<br/>to the project's managers"]
  dg --> mgr["Raj Patel's rail"]
  team["each team drive's publishes"] --> exec["the executive's drive:<br/>one page across teams"]
```

### Down: each repository that pins it

| Option | What it costs |
|---|---|
| **A. One capture for each release, stating each repository of the drive that pins it; a rule aims its launch at each of them** | headwater reads every repository of the drive in one run. A rule's item sends one place for each repository. |
| B. One capture for each repository's pin, its key naming the repository | One release is several captures, against the accepted rule of one event, one capture. |
| C. A rule for each repository | The keeper writes and keeps the same rule once for each repository, and a new repository has none. |

**Recommendation: A.** The rule's keeper still sets the move: "update,
in each repository that pins it". The fact says which repositories
those are.

```toml
[[rules]]
name = "point-releases"
when = { all = [{ fact = "level", in = ["patch", "minor"] }, { fact = "pinned_by", exists = true }] }
kind = "update"
repositories = "pinning"   # each repository of the drive that pins the release
priority = "low"
window = "*/30 * * * *"
```

The advisory rule is the same at high with no window, and the majors
rule launches `fix` each Monday at nine, an agent with the notes.

### Up: each project's managers

A project names its managers, persons of the people list. A publish of
the drive's own repository joins its project by that repository, as a
meeting joins one by its title. A rule gathers a week's minor and
major publishes of a project into one `digest` launch, aimed at the
project's managers, and drops its patches.

| Option | What it costs |
|---|---|
| **A. A rule aims at the persons a joined fact names: `to = "project.managers"`** | The keeper writes one rule for every project. The project's managers are kept in the people list. |
| B. A rule for each manager, naming the person | A rule to change each time a project changes hands. |
| C. Curation proposes each week's rollup | A model judges each week what a written rule decides. |

**Recommendation: A.** The digest's page reaches each manager as a card
on their rail, the "for you" card the mockup draws, and opens to the
page in the drawer.

```toml
[[project]]
name = "Initech migration"
managers = ["Raj Patel"]
repositories = ["acme/infra"]

[[rules]]
name = "project-release-notes"
when = { all = [
  { fact = "source", is = "publish" },
  { fact = "level", in = ["minor", "major"] },
  { fact = "project", exists = true },
] }
kind = "digest"
repository = "acme/handbook"
to = "project.managers"
priority = "normal"
window = "0 8 * * 1"
```

### Drives, linked

The ladder draws an executive's drive that watches each team's drive.
A team's version reaches the executive as a capture; the executive's
strategy and a client's request reach the teams the same way. The
publisher states facts, and each watching drive's own rules decide what
they mean there.

| Option | What it costs |
|---|---|
| **A. headwater, in the watching drive, reads each watched drive's publishes from that drive's timber store, which the cloud syncs, under the account's grant to read it** | A watching drive needs a grant on each drive it watches. |
| B. timber offers each publish to the inbox of each drive that watches it | The publisher keeps a list of its watchers, and decides what reaches them. |
| C. One inbox shared by the drives | Against the accepted rule that a drive syncs one inbox, read whole or not at all. |

**Recommendation: A.** It settles the carriage that headwater's
statement leaves open. The ladder drew the executive's drive with no
host. Here a host of the account runs its sources, and the drive names
a repository for its settings, as every drive does.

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
- **weir:** `[[project]]` in the people list, a person's `projects`,
  and the joined facts `project`, `project.org` and `project.client`.
- **millpond:** each version of the settings it reads, recorded in its
  store, and a reader's `about` checked against the projects too.
- **boomdrive-cloud:** the People and projects page, the project,
  speaker and role filters, and weir's join built for the cloud.
- **headwater:** one capture for each release across the drive's
  repositories, with `pinned_by`; another drive's publishes read from
  its timber store through the cloud.
- **weir:** a rule aimed at each pinning repository, or at the persons
  a joined fact names; a project's managers; a publish joined to its
  project by its repository.
- **millpond:** a rule's item that sends one place for each pinning
  repository.
- **flume, or a kind source:** the `digest` kind.
- **boomdrive-cloud:** the digest raised as a card for each person it
  is for.
- **the planner:** change 3.6 of the cloud's roadmap says the console's
  Captures, not Inception, shows captures and signals.
- **the design agent:** a research talk on the Inception column, and
  how an intent nests its elaborations, plans and bolts.

## In Boom

Four narratives hold the claims, each one batch for one accept:

- `the-drives-inbox-on-its-page-and-in-the-console`, for
  boomdrive-cloud. It proposes
  `the-console-reads-each-drives-inbox-in-detail`,
  `the-console-joins-facts-with-weir-policys-own-code`,
  `inception-draws-intents-and-heads-with-the-inboxs-count`,
  `a-proposed-intents-card-names-how-to-work-it` and
  `a-sources-failed-run-is-an-attention-line`, and new versions of
  `a-curation-run-opens-no-intent-and-starts-no-work` and
  `a-chore-with-no-bolt-is-proposed-on-its-repository`.
- `millponds-runs-and-settings-for-a-drive`, for millpond. It proposes
  `millpond-records-the-end-of-each-run-in-its-store`,
  `a-drives-millpond-settings-live-in-a-repository-the-drive-names`,
  `millpond-records-each-version-of-its-settings-in-its-store` and
  `a-readers-about-names-a-team-a-repository-or-a-project`.
- `a-meetings-project-in-the-people-list`, for weir. It proposes
  `a-project-is-an-entry-of-the-people-list` and
  `a-capture-joins-one-project-or-none`, and a new version of
  `a-rule-reads-facts-and-age-alone-and-its-keeper-sets-its-outcome`.
- `a-release-goes-down-to-each-pin-and-up-to-each-manager`, for the
  whole system. It proposes
  `a-releases-capture-names-each-repository-of-the-drive-that-pins-it`
  for headwater, `a-rule-aims-its-move-at-what-a-fact-names` for weir,
  `a-rules-item-sends-a-place-to-each-repository-that-pins-its-releases`
  for millpond, `a-digest-kind-writes-one-page-from-a-windows-releases`
  for Boomdrive's kinds,
  `a-digest-reaches-each-person-it-is-for-as-a-card` for
  boomdrive-cloud, and
  `a-drive-reads-another-drives-publishes-through-headwater` for
  headwater and boomdrive-cloud.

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
