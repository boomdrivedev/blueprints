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
as the board does. The inbox leads into Inception at the column's
head. How a signal becomes an intent from there, how intents are made
and organized, nesting elaborations, and whether work goes through
planning or more directly are a research talk of their own,
`research--how-an-intent-enters-inception-and-which-path-it-takes`.

## Where things stand

Read on main of each repository and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| millpond takes each event once, keeps its raw files on the machine that took it, runs its sources on a timer, and launches what a rule matches | built: `land`, `run`, `tick`, `status`, `items` and `settings` | millpond `crates/millpond/src/main.rs`, `openspec/specs/` |
| Claude reads and sorts what came in through millpond's tools, millpond sends work to flume, and a herdr panel shows what waits | decided, not built | blueprints `design/millpond/requirements.md`, parts A.6 to A.9 and section 9; millpond's site roadmap, steps P4 to P6 |
| millpond's README says no code exists | out of date: the code above is on main | millpond `README.md` |
| The inbox is millpond's store for the drive, synced through the cloud; its settings are the newest `v1.SettingsSet`, the text whole as `millpond settings --set` recorded it, with the host and the time | built; the claim is proposed by millpond's own change | millpond `crates/millpond/src/events/v1.rs`; Boom `millponds-settings-are-the-newest-settingsset-of-its-store` |
| Each adapter's cursor, the status of its last run and its lock stay on the host that runs it, outside the store, and `millpond status` reports them there | built; the claim is proposed by millpond's own change | millpond `crates/millpond/src/state.rs`; Boom `millponds-raw-bank-and-each-adapters-state-stay-on-their-host` |
| Version 1 of millpond's store schema: a capture taken, captures imported, an item closed or sent, a send read or landed, and settings set; no event for a run | built | millpond `crates/millpond/src/events/mod.rs` |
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
  D --> B["board: Inception's count,<br/>updates that ran"]
  C --> W["Captures"]
  C --> SO["Sources"]
  C --> A["Rules"]
```

Both views read the same store. The drive's page shows only what needs
you or is moving. The console shows all of it, including what was
handled, dropped or never arrived. The pages use the domain's words,
as the lineage names them: capture, signal, rule and source.

| What came in | On the drive's page | In the console's Inbox |
|---|---|---|
| A release a rule matches | Operation's updates panel, as decided | Its capture, its signal marked with the rule, the place it launched and whether that landed |
| Signals curation joins into a proposed intent | As the talk on Inception designs it | Its capture, each signal marked "proposed", with the intent |
| A signal attached to an open intent | As the talk on Inception designs it | Its capture, the signal marked "attached", with the intent |
| Signals still unmoved | The count at the head of Inception | Its capture, each signal marked "unmoved" |
| A signal dropped | Nothing | Its capture, the signal marked "dropped", with why |
| A capture no host can read | A line on the rail that names the host | Its capture, marked "unread", naming the host that holds its raw material |
| A source whose run failed | A line on the rail | The source's row on Sources, red, with what the run printed |

The inbox leads into Inception at the column's head: "Inbox · 6
unmoved" counts the signals with no move and opens the console's
Captures for this drive. What Inception draws below its head belongs to
the talk on Inception.

## 2. The console's Inbox section

A section between Repositories and Releases, with a drive picker at its
head, since each drive has one inbox. Its pages read; none of them
changes anything. Each row has "Open on the drive", which opens it
in the drive's drawer, where the rail's answers are given.

| Page | What it shows |
|---|---|
| **Captures** | Each capture, newest first: its event's time, its source, its title, and its signals with the move each took. Filters by source and by move: unmoved, proposed, rule, attached, dropped and unread. A capture opens to its signals with their quotes, the facts read from it such as a version or a meeting's attendees, the host and path of its raw material, and its lineage. |
| **Sources** | Each source: what it listens to, its host, its schedule, its last run and whether it failed, its captures this week, and its last runs. The cloud's own words, from the palette and channels, show as a source with no host. |
| **Rules** | Each rule of the drive's policy: what it matches, the kind it launches and in which repository, its window, and this week's count of launches, those that landed with no agent, those an agent stepped into, and those that wait on a person. It shows the host that recorded the settings and when, and the command that records new ones. |
| **Projects** | The drive's projects, which belong to no source: each with its managers, orgs, repositories and the titles that mark it, and what each source's domain points at it, its meetings, its publishes and the dependencies its repositories pin. |
| **People**, the meetings' domain | Each person with their role, teams, addresses and projects, and each org with its domains and whether it is a client: what a meeting's attendees and speakers join to. |
| **Dependencies**, the releases' domain | Each dependency by its identity, its upstream read from the identity's namespace, its tier and cadence, each repository's pin with that repository's project, its newest release and level, the advisories that name it, and the acknowledgements on its releases. It reads headwater's store for the drive. |

Each source brings a domain of its own, and the console shows each the
same way: one page under "each source's domain", in the domain's own
words. Captures filters by each source's facts the same way: speaker
and role for meetings, dependency and level for releases. A source that
brings a domain later brings its page beside these. Projects stand at
the drive's level, and both domains point at them.

The Dependencies page needs headwater's records in the cloud.
headwater's statement keeps its held state, each scan's findings and
each acknowledgement, in each repository's git directory, which only a
host with a clone reads. Under the accepted rule that a tool's records
for a drive are its store's events, headwater keeps them as its store
for the drive.

| Option | What it costs |
|---|---|
| **A. One Inbox section in the console: Captures, Sources, Rules and Projects, a page for each source's domain, and a drive picker** | One section to build. Reading the inbox means leaving the drive's page, which is the point: the drive's page stays the daily view. |
| B. An Inbox tab on each drive's page beside the board | The accepted shape of the drive's page is a header, the gauge, the rail, the board and one drawer, and a tab adds a second page to it. |
| C. Sources in the console, and the drive's drawer listing what came in | Two places to look for one inbox. |

**Recommendation: A.** It sits where the account's other setup sits,
beside Machines and Repositories, and leaves the drive's page as it is.

## 3. The runs the Sources page shows

The Sources page needs each source's runs. The cloud holds none of
them: a host keeps each adapter's last status in a file of its own, and
version 1 of millpond's store schema has no event for a run.

| Option | What it costs |
|---|---|
| **A. The end of each run is a `v2.RunEnded` event in millpond's store, which version 2 of its schema adds**: the adapter, the host, the run's times, the counts of offers taken and held, how it ended, and a failure's last lines with every secret taken out | A source that runs every 30 minutes adds 48 events a day. The cloud speaks version 2 before millpond offers it. The host keeps its cursor, status and lock for `millpond status`. |
| B. flume's link from each machine to the cloud carries millpond's last run | One tool carrying another's records, which the accepted rule of a store for each tool forbids. |
| C. Sources shows only what each source brought in, and no runs | A source that has stopped shows only as silence. |

**Recommendation: A.** millpond's own change keeps an adapter's state
on its host because no reader off the host read it. The console is
such a reader, so the end of each run becomes an event too, and that
change's claim takes a new version saying so.

## 4. Where the settings live

A drive's settings are the newest `SettingsSet` of millpond's store:
the text whole, as `millpond settings --set` recorded it on a host,
with the host and the time. millpond refuses settings that do not read,
naming the field. Every host of the drive reads the same settings, with
the inbox.

The console's Rules, Projects and People pages read the same event.
Each shows the host that recorded the settings and when, and the
command that records new ones. The settings' text, as the mockup draws
it, holds the sources, the people list and the policy:

```toml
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

A setting that launches agents changes with no review and no checks
beyond millpond's reading of it. The record of who recorded each
version, and when, is the store's.

## 5. Where the inbox leads into Inception

The inbox meets Inception at one point, the count at the column's head,
and this talk designs nothing past it. The path from a signal into
Inception is a research talk of its own,
`research--how-an-intent-enters-inception-and-which-path-it-takes`: how an intent is made, carded and
organized, nesting elaborations, and which path work takes, through
planning or more directly, to a chore or to an OpenSpec change through
a bolt proposal. Section 6 gathers what the earlier designs hold, for
that talk to start from.

## 6. What the earlier designs hold for Inception, for that talk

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

The person set the direction for that talk on 2026-12-09: "I think we
can connect straight to chore with the intent to satisfy the lineage.
That, to me, sounds reasonable. We just need to get the design ironed
out." A signal can go straight to a chore, and the chore carries an
intent, so the lineage holds. How is that talk's to design.

Two things are open:

1. **How an intent draws once its work moves on.** Boom fixes the
   thread and its beads in Inception, and that a larger feature is an
   intent with several bolts. Nothing says whether the thread runs on
   into Bolt plan and Construction, or how its bolts show it.
2. **The roadmap's change 3.6** puts captures and signals in Inception,
   where this design puts them in the console's Captures.
3. **Which of millpond's work is an intent.** Boom's accepted
   `millpond-calls-the-work-curation-proposes-an-intent` says the word
   item goes from millpond, and the planner's bolt
   `millpond-calls-its-work-an-intent` renames every item. A rule's
   release update is an item too, and the person ruled that it carries
   no intent (section 8).

## 7. Meetings: who said it, and which project

Asked on 2026-12-09: rules on meeting captures, projects to track
meetings by, and the weight of who said something. The mockup's
"acme: Captures", "acme: Rules", "acme: Projects" and "acme: People"
views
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
| **A. A project is an entry of the drive's settings, beside the people list.** A meeting joins it from its title, its attendees' orgs or the projects its attendees name, as it lands | One more table in the settings for the keeper to keep. A meeting that two projects could claim joins neither. |
| B. A reader picks the project from the drive's projects, as it picks `about` | Every project rule waits for a reading, and a model guesses what the settings could look up. |
| C. A project is a repository or a team, which `about` already names | A client's project across two repositories, or one with no repository yet, has no name. |

**Recommendation: A**, with the reader's `about` also picking from the
projects' names, for a signal about a project that its meeting did not
join. The settings, as the mockup's "acme: Projects" and "acme: People"
show them:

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
| **A. The console reads the newest `SettingsSet` of millpond's store, and joins with weir's own code, built for the cloud** | The settings, names and addresses among them, sync to the cloud with the inbox. weir's code builds for a second target. |
| B. millpond writes each signal's joined facts with it | Breaks the accepted rule that a joined fact is in no record; a change to the people list would not reach a signal already written. |
| C. The page joins in its own code | A second reader of the people list, which an accepted weir rule forbids. |

**Recommendation: A.** The Rules, Projects and People pages read
the same `SettingsSet`.

## 8. Releases, down to each pin and up to each manager

Asked on 2026-12-09: headwater's main use, a library's release pulled
down into each project that pins it, and the reverse, release notes
rolled up to the managers of a project, from the beginning. Both stay
within one drive. The design is the update ladder's
(`2026-11-11-update-ladder.html`, sections 03 and 05, and
`2026-11-11-a-new-version-reaches-every-machine.md`). The mockup's
"acme: Rules", "acme: Captures" and "a manager's digest" views draw it.
How one drive links to another is a research talk of its own.

Read on main of headwater and weir, and in Boom, on 2026-12-09.

| What | State | Where it was read |
|---|---|---|
| headwater's capture: one repository a run, one capture for each release newer than its pin, keyed by the release alone | built | headwater `crates/headwater/src/main.rs`; its statement, the adapter's capture |
| A rule launches in the one repository it names | built | weir `crates/weir-policy/tests/c9.toml` |
| A rule's item that names a kind launches through flume, and the board shows it in Operation | decided, accepted | Boom `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder` |
| timber's publishes reach millpond as captures | decided, accepted | Boom `a-store-syncs-only-through-boomdrive-cloud` |
| A `digest` kind: an agent reads the week's notes and writes one page | proposed in the ladder | blueprints `design/research/2026-11-11-update-ladder.html`, 06 |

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

A rule's update carries no intent. The person on 2026-12-09: "having
automatic release without intent is a desired path: no agentic move,
… a straight Dependabot-style update." The update's command moves
the pins and the place lands, as flume's `update@1` already runs its
command stage with no agent.

The advisory rule is the same at high with no window. No rule launches
work for a major release: the majors rule gives it to a person on the
rail, and from there it goes the way the person set for Inception, a
chore with an intent.

One thing is open: `update@1` reaches an agent when its command or the
merge queue's gate fails (flume's statement, the update-ladder talk of
2026-11-12). That agent works with no intent. The person sent this
question to the Inception talk on 2026-12-09, with every question about
intents.

### Up: each project's managers

A project names its managers, persons of the people list. A publish of
the drive's own repository joins its project by that repository, as a
meeting joins one by its title. A rule gathers a week's minor and
major publishes of a project into one `digest` launch, aimed at the
project's managers, and drops its patches.

| Option | What it costs |
|---|---|
| **A. A rule aims at the persons a joined fact names: `to = "project.managers"`** | The keeper writes one rule for every project. The project's managers are persons of the people list. |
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

## 9. How a meeting finds its people and its project

Asked on 2026-12-09: what the join is, whether it is a large body of
code, and how a transcript is mapped to people, teams and projects.

Read on main of weir (47487cc) and millpond (31bd37b), and in their
statements, on 2026-12-09.

A meeting goes through four steps. Only the second is a model's
judgement, and millpond checks what it gives. A rule joins nothing: it
reads the facts the first three steps give.

```mermaid
flowchart LR
  a["1 the meeting service<br/>states attendees"] --> r["2 a reader reads<br/>the transcript"]
  r --> j["3 the host looks up<br/>the settings"]
  j --> p["4 a rule reads<br/>the facts"]
```

| Step | What it gives | How | State |
|---|---|---|---|
| 1. The adapter states | each attendee, an address where the service gives one; the meeting's length | copied from the meeting service, no judgement | decided (weir 66, 118); the meeting-file adapter is built and states neither, and no meeting service's adapter is built |
| 2. A reader reads | for each signal: what it says, its speaker, what it is about, its owner, its due date | a session reads the transcript; millpond takes a speaker only as a name that stands in the transcript, and an `about` only from the settings' list | decided (millpond 33, 108; weir 120); millpond's tick on main starts no reader |
| 3. The host joins | each attendee's and speaker's person, role, teams and org, and whether the org is a client | a lookup in the drive's settings: an address in a person's `addresses`, a domain in an org's `domains`, a speaker's name in a person's `names`, case evened; a value that two entries hold joins neither | built: weir `crates/weir-policy/src/people.rs`, 365 lines |
| 3. The host joins | the meeting's project | the same lookup in four steps, the first that finds one project giving it: the repository, a title, the attendees' orgs, the attendees' projects | proposed (weir 130) |
| 4. A rule reads | the move | the rules in order, on facts alone | built: weir `crates/weir-policy/src/policy.rs` |

The join is a lookup in a small table, the way a database joins a row
to a reference table. It needs no framework: a rules engine or a
Datalog library would add a language to learn for a one-step lookup.

**Recommendation:** keep the join as code in weir-policy, and write the
project's four steps as a list of lookups that one function walks, so
that each join is one line of that list. The join then stays a few
hundred lines, each tested by the cases weir's statement already gives.

Where it can fail is a name. A transcript service writes a speaker as
it heard them, "Dana" or "Speaker 2", and a name that no person holds
joins nobody. The signal is still taken, with no role and no project.
So the keeper needs to see what joined nobody.

**Recommendation:** the People page lists the speaker names and the
attendee addresses of the last 30 days that joined nobody, each with
how many signals it holds, and an action to add it to a person. A name
that two persons hold shows there too.

### Not now: a new adapter in the console

Captures, Sources and Rules show any adapter: its runs, its captures
and the facts it states, with no page of its own. People, Projects and
Dependencies are pages of a domain, not of an adapter. A second meeting
service adds no page, because it feeds the same people list. A new
domain, such as support tickets and their customers, needs a page that
Boomdrive builds.

**Recommendation, when it is needed:** an adapter's declaration (weir
11) lists the facts it states, each with a label, so that Captures can
name its filters. An adapter adds no menu item and brings no page of
its own.

### Not now: adapters from others

An adapter is a program that a host runs from its declaration (weir
11), with the host user's rights and the secrets the declaration
names. One written by someone else could read the host's other files
and send them anywhere.

| Risk | What the design already does | What it would take |
|---|---|---|
| The adapter's code reads or sends what it should not | nothing: the host trusts every adapter it runs | run each adapter in a sandbox with its own secrets and the network hosts its declaration names: a WebAssembly component, as Zed's extensions and Extism do, or a sandboxed service; pin each adapter's version by its hash |
| What it offers carries words meant to steer an agent | a rule reads facts alone, never text (weir 125); a joined fact comes from the host alone; a reader's facts are checked against the transcript and the settings' lists | keep every agent that reads a source's text and can change code behind a person, which is the question the Inception talk holds about a failed update |
| It states a fact that only the host should give | a fact's name gives its sort (weir 117) | check that a host refuses an offer that states a joined name, such as `speaker.role` |

## What it takes

Each is proposed, for the design agent to turn into units once you
accept the claims:

- **boomdrive-cloud:** the console's Inbox section, with Captures,
  Sources and Rules, and the count at the head of Inception that opens
  it.
- **boomdrive-cloud:** the rail's line for a source whose run failed.
- **millpond:** version 2 of its store's schema, with `v2.RunEnded` at
  the end of each run.
- **millpond:** its README brought up to what main holds.
- **weir:** `[[project]]` in the drive's settings, beside the people
  list, a person's `projects`,
  and the joined facts `project`, `project.org` and `project.client`.
- **millpond:** a reader's `about` checked against the projects too.
- **boomdrive-cloud:** the Projects, People and Dependencies pages,
  the filters by project and by each source's facts, and weir's join
  built for the cloud.
- **headwater:** its held state as its store for each drive.
- **headwater:** one capture for each release across the drive's
  repositories, with `pinned_by`.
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
- **weir:** the project's join as a list of lookups that one function
  walks.
- **boomdrive-cloud:** the People page's list of names and addresses
  that joined nobody, with an action to add each to a person.
- **the design agent:** the research talk on the path into Inception,
  `research--how-an-intent-enters-inception-and-which-path-it-takes`.

## In Boom

Four narratives hold the claims. The person accepted all four, with every
claim they include, on 2026-12-09 in one entry, 3876:

- `the-drives-inbox-on-its-page-and-in-the-console`, for
  boomdrive-cloud. It proposes
  `the-console-reads-each-drives-inbox-in-detail`,
  `the-console-joins-facts-with-weir-policys-own-code`,
  `headwater-keeps-its-held-state-as-its-store-for-each-drive`,
  `inceptions-head-counts-the-inboxs-unmoved-signals` and
  `a-sources-failed-run-is-an-attention-line`.
- `millponds-runs-and-settings-for-a-drive`, for millpond. It proposes
  `millpond-records-the-end-of-each-run-in-its-store` and
  `a-readers-about-names-a-team-a-repository-or-a-project`, and holds
  millpond's own `millponds-settings-are-the-newest-settingsset-of-its-store`
  and a new version of its
  `millponds-raw-bank-and-each-adapters-state-stay-on-their-host`.
- `a-project-in-the-drives-settings`, for weir. It proposes
  `a-project-is-an-entry-of-the-drives-settings` and
  `a-capture-joins-one-project-or-none`, and a new version of
  `a-rule-reads-facts-and-age-alone-and-its-keeper-sets-its-outcome`.
- `a-release-goes-down-to-each-pin-and-up-to-each-manager`, for the
  whole system. It proposes
  `a-releases-capture-names-each-repository-of-the-drive-that-pins-it`
  for headwater, `a-rule-aims-its-move-at-what-a-fact-names` for weir,
  `a-rules-item-sends-a-place-to-each-repository-that-pins-its-releases`
  for millpond, `a-digest-kind-writes-one-page-from-a-windows-releases`
  for Boomdrive's kinds, and
  `a-digest-reaches-each-person-it-is-for-as-a-card` for
  boomdrive-cloud.

## What was decided

Each decision below is the person's, made in this talk from 2026-12-07
to 2026-12-09. The claims that hold items 1 to 3 are accepted in Boom.
Items 5 and 6 wait for the Inception talk, with every question about
intents.

1. **The account's console holds a section for a drive's inbox and its
   sources, read in detail; the rail and the board stay the daily
   view.** millpond has no hosted product and no service of its own:
   the section reads millpond's store for the drive.
2. **The mockup is the design of the console's Inbox section.** Its
   section 3, the runs, is in Boom as a proposed decision. Its settings
   are the newest `SettingsSet`, as millpond's own change proposes.
3. **Each source's domain gets a page of its own, drawn the same way,
   and projects stand at the drive's level.** Meetings bring people and
   orgs, and releases bring dependencies.
4. **How a signal becomes an intent, and which path it takes, is a
   research talk of its own.** This talk goes no further than the count
   at the head of Inception.
5. **A signal can go straight to a chore, and the chore carries an
   intent, so the lineage holds.** Its design is the Inception talk's.
6. **A rule's release update carries no intent and moves no agent,**
   as Dependabot updates a dependency. A major release is a person's
   turn on the rail, not a rule's launch.
