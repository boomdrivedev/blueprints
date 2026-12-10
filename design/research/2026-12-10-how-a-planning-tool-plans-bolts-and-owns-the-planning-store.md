# How a planning tool plans bolts and owns the planning store

Planning turns the decisions and rules you accept in Boom into bolts
and units, one repository at a time. This page designs planning as a
tool of its own in the family, a command line like flume, sluice and
Boom, with the planning store as its own store. It answers five
questions: what the tool owns, where it runs and how its store syncs,
how a bolt plan is made, shown, changed and answered, how today's
planning moves into it, and how the planning part of Inception works,
with its graph and its models.

Each step says whether it is **built**, **decided** (an accepted
decision or rule in Boom, with nothing built), or **my proposal**. The
last section says where each was read. Until you name the tool, this
page calls it the planning tool.

## Where planning is today

```mermaid
flowchart LR
  crew["crew<br/>its plan in recutils files"] -->|"asks to run work"| runner["runner"] --> flume
  cloudp["the cloud's planning<br/>hosts · launches · holds"] -->|"offers work"| flume
  cloudp -->|"starts deploys"| ci["a repository's CI"]
  flume --> sluice --> main["merged"]
  classDef built fill:#e6efe1,stroke:#3d6b35,color:#0e1116
  class crew,cloudp built
```

| What | Where it is | Status |
|---|---|---|
| Each drive's bolts, units, chores, their order and the planner's proposals | crew, in recutils files on a git branch for each drive | Built |
| A proposal you approve, with each unit's move between bolts | crew's proposals, approved on a Pending You card | Built |
| Each host's presence, and each piece of work the cloud asked a host to run, with the host that holds it and for how long | the cloud's planning store, one for each drive | Built |
| When to start a repository's deploy in its CI | the cloud's planning store, which reads timber's | Built; moving to an Operation object of its own is proposed and waits on you |
| Bolt plans, bolts and units in the cloud, and the page's Bolt plan column | the cloud's rules and its roadmap's second wave | Decided, not built |
| The bolts the page draws today | worked out from flume's places, by which branch each starts from | Built |
| A plan's approval, by the fingerprint of its document, with the decisions it covers | Boom | Built |

Two facts shape the design. The cloud's planning store holds no bolt
and no unit yet, so the planning tool starts its store fresh. And crew
keeps its plan as it is: by your accepted decision, a drive leaves
crew when its work in flight has merged, and an agent adds its queued
units to the new plan by hand.

## What the planning tool owns

```mermaid
flowchart TB
  boom["Boom<br/>decisions · rules · intents<br/>your approval"]
  plan["the planning tool<br/>bolt plans · bolts · units · chores<br/>order · next elaboration"]
  cloud["Boomdrive Cloud<br/>which host runs what"]
  flume["flume<br/>runs each piece of work"]
  sluice["sluice<br/>merges"]
  boom -->|"what does not hold yet"| plan
  plan -->|"approved, ready to run"| cloud
  cloud -->|"offered to a host"| flume
  plan -.->|"on one host,<br/>no cloud"| flume
  flume --> sluice
  sluice -->|"merged"| plan
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class plan col
```

The planning tool keeps what planning decides and what you decide
about it. Everything else stays where it is.

| The planning tool keeps | Stays where it is |
|---|---|
| Each repository's bolt plans, from proposal to your answer | Decisions, rules and intents: Boom |
| Bolts: name, goal, repository, order, held or not, closed or not | Your signature on a plan's approval: Boom, as built |
| Units and chores: name, kind, words, size in points, which units each waits for, the decisions and rules it makes hold | What each host holds and runs, with its stages: flume |
| An intent's next elaboration, proposed and held for your yes | A merge and its checks: sluice |
| The questions planning asks you, and your answers | Deploys and releases: timber; when a deploy starts: the Operation object |
| When each repository last planned, and the notes you sent back | Which host takes which piece of work, and for how long: the cloud |

Three ways to draw the line:

| | A. The plan alone | B. The whole planning store | C. The cloud keeps planning |
|---|---|---|---|
| The tool's store holds | bolt plans, bolts, units, chores, order | the plan, and which host holds each piece of work | nothing; the tool reads and writes the cloud's store |
| Works with no cloud | yes: on one host it asks flume to run each unit | yes, but its store carries what only the cloud uses | no |
| What the cloud keeps | which host runs what, as today | nothing of planning | everything, as today |
| What changes in the cloud | its planning store loses nothing built; it reads the plan from the tool's store | the hosts and holds move into the tool's events, written by the cloud | nothing |
| Cost | two stores where today has one | the open-source tool carries events only the cloud writes | breaks your ruling that the store goes with the tool |

**My proposal: A, the plan alone.** The plan is made of decisions,
which change at the speed you answer; which host holds which piece of
work changes every minute, and only the cloud with several hosts needs
it. Boom's own research of 2026-11-15 drew the same line, and the
accepted rule that no open-source tool needs the cloud keeps the
second kind out of the tool. The cloud keeps what it built for hosts,
and draws the board from the tool's store.

### The questions planning asks you

Each question planning asks you is kept in the tool's store with your
answer, as the accepted rule that the tool that asks keeps the answer
says. The rail gathers them with every other tool's.

| Question on the rail | Answers |
|---|---|
| A repository's bolt plan | Approve, signed · Send back with notes · Later · Drop; each unit changed on its own before your answer |
| An intent's next elaboration | Approve · Another kind · Drop |
| A repository's proposed chores, as one card | Approve · Drop each |
| A bolt whose units have all merged | Close, which merges the bolt · Hold |
| A bolt held from merging | Release |
| A bolt whose start was refused | Try again · Drop |

## Where it runs and how its store syncs

```mermaid
flowchart LR
  subgraph host["a host"]
    cli["the planning tool's<br/>command line"]
    run["a planning run<br/>a flume kind"]
    local[("the plan,<br/>local copy")]
    run -->|"its proposal"| cli
    cli --> local
  end
  subgraph cloud["Boomdrive Cloud"]
    obj[("the plan's store<br/>one for each drive")]
    page["the drive's page"]
    core2["the same rules,<br/>built for the browser"]
  end
  local <-->|"sync"| obj
  page --> core2 -->|"your answer"| obj
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class cli,core2 col
```

**One set of rules, in two places.** The rules that check a change to
a plan (a unit's move, the units it waits for, a yes that makes all or
nothing) and that draw what a plan changes are one library, built for
the command line and for the browser and the cloud, as Boom's rules
are today. A unit you move on the page and a unit an agent moves on a
host are checked by the same code. Boom's rules in the browser are
built; the same for planning is my proposal.

| Where | What runs there | Status |
|---|---|---|
| A host | the command line, its copy of the store, and each planning run as a flume kind | My proposal; planning as a flume kind on a host is decided |
| Boomdrive Cloud | the store's copy for the drive, the page, your answers, and the rules built for the browser | My proposal for the tool's store; the page and the sync are built for other stores |
| A repository's CI | nothing | My proposal |

**Why not CI.** A planning run is an agent's session, which runs as a
flume kind on a host, by the accepted rule that a host runs only the
work planning or a person asked for. What makes planning due, a change
in what does not hold in a repository, is worked out by code from the
stores the host and the cloud already hold. A CI job would add a third
way in for credentials and a model's key, and gain nothing.

**How the store syncs.** It syncs as every tool's store does: one
store for each drive, kept on each host and synced through the cloud
while the host is attached. Its events are written in its own public
repository and the cloud speaks each new version before a release of
the tool offers it, as the accepted rules for every tool's store say.
So the planning store's description moves out of the cloud's
repository and into the tool's, and the accepted rule that names it as
the cloud's own changes. The design that has the cloud define a
store's new events first, written apart from this talk, applies here
first: the plan's store is new, so its first version is the first
written that way.

| Who writes the plan's store | What |
|---|---|
| The planning tool on a host, from a planning run | a proposed bolt plan, an intent's next elaboration, a proposed chore |
| You, on the page or the command line | each change to a waiting plan, each answer; the yes signed in Boom |
| The planning tool, from flume's and sluice's stores | a unit started, merged or dropped; a bolt merged |
| An agent moving a drive in | bolts and units, each as you approve them |

**With no cloud,** a drive is one host. The tool keeps its store there,
asks flume to run each unit whose turn has come, and reads each end
from flume. With the cloud, the tool marks a unit ready, and the
cloud offers it to the drive's hosts as it does today.

## How a bolt plan is made, shown, changed and answered

```mermaid
stateDiagram-v2
  direction LR
  [*] --> Due: what does not hold changed
  Due --> Running: a planning run
  Running --> Waiting: its proposal
  Waiting --> Waiting: you change a unit
  Waiting --> Approved: yes, signed
  Waiting --> Due: send back, with notes
  Waiting --> Later: later
  Later --> Waiting: a week on
  Waiting --> [*]: drop
  Approved --> [*]: bolts and units made
```

**Made.** Planning is due for a repository when what does not hold
there changes, when you ask for work on it, when you send a plan back
with notes, or when a unit comes back. A planning run reads only its
brief (decided), and its session can make no bolt and no unit
(decided). It ends with one proposal, which the tool checks and keeps.
A repository holds one plan waiting on you at a time: planning runs
again for it only after you answer, and what arrived meanwhile goes
into that run. My proposal, which mirrors the rule you accepted for an
intent's proposals.

**Shown.** One sheet for each repository, its bolts by name with their
units under each, as you described:

```text
boomdrive-cloud · bolt plan                                    you: approve
┌──────────────────────────────────────────────────────────────────────────┐
│ the drive page shows the design book            open, 2 merged          │
│   + a waiting batch opens to its narrative      5 pts                    │
│ a member signs with a passkey                   new                      │
│   + the page signs Accept with the passkey      3 pts                    │
│   + Send back and Drop sign the same way        2 pts  after the first   │
│   ↷ a key's add and removal   moved here from: the drive page shows…     │
│ chores                                                                   │
│   + move LiveStore to its next version          1 pt                     │
└──────────────────────────────────────────────────────────────────────────┘
  each unit opens to the section of the design book it makes hold
```

What the plan changes, the added units, the moves and the new bolts,
is drawn by code from the plan against the bolts as they stand
(decided). Each unit names the decisions and rules it makes hold, by
version, so a unit opens to the paragraph of the design book where each
one sits, with what changed in it. So you read a proposal in the
context of the book, as the planner heard you ask. My proposal.

**Changed.** Each change is its own act, recorded when you make it
(decided):

| Change | What the rules check |
|---|---|
| Move a unit to another bolt, open or new | the units it waits for move with it or have merged |
| Rename a unit or a bolt | nothing else moves |
| Give a unit another kind | its waits stay |
| Make a unit wait for another, or not | no circle, and both in one bolt or the other merged |
| Change a unit's size | points on flume's scale |
| Drop a unit | no unit that stays waits for it |

**Answered.** Approve is signed once, in Boom, which records the plan
by its fingerprint with the decisions it covers (built). The tool's
yes names that approval, and makes every bolt and unit the plan leaves
standing, or none (decided). Send back goes to the next run with your
notes. Later takes it off the rail for a week. An open bolt takes new
units from a later plan or from your own act until it merges
(decided).

**Size, waits and order.** A unit's size is flume's points (decided).
A unit waits for the units it names, which merge first on the bolt
(built in crew, decided in the cloud). Bolts run in the order you set,
the first in line first, and units that wait for room go to hosts by
that order and then by when you approved them (decided).

## Moving today's planning into the tool

```mermaid
flowchart LR
  subgraph crewd["a crew drive"]
    a["bolts in flight"] -->|"merge in crew"| done["done"]
    q["queued units"]
  end
  q -->|"an agent adds each one,<br/>with the tool's own commands"| p["a bolt plan"]
  p -->|"you approve"| plan["the planning tool"]
  subgraph cloudd["the cloud's planning store"]
    h["hosts · which host holds what"] --> stays["stays in the cloud"]
    t["when a deploy starts"] --> op["the Operation object"]
  end
```

1. **crew's plan.** By your accepted decision, no code moves it. A
   drive moves once its bolts in flight have merged in crew; an agent
   adds its queued units with the tool's commands, as one bolt plan for
   each repository, which you approve. crew changes nothing.
2. **The cloud's planning store.** It holds no bolt or unit to move.
   Its hosts and holds stay in the cloud. Its deploy starts move to
   the Operation object, as the proposal waiting on you says.
3. **Which drive moves first.** My proposal: a drive with one host and
   no crew work in flight, so the tool is tried alone, with no cloud,
   before a drive with several hosts.

## Inception's planning part: its graph and its models

```mermaid
flowchart LR
  i["intent"] --> e["elaborations"] --> d["decisions and rules<br/>you accepted"]
  d -->|"after each merge"| j["Boom judges each one<br/>in each repository"]
  j --> l["what does not hold,<br/>for each repository"]
  l --> pr["a planning run"]
  pr --> bp["bolt plan"]
  bp -->|"you approve"| u["bolts and units"]
  u --> m["merged"] --> j
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class pr,bp,u col
```

**The graph.** Its points are intents, decisions and rules, and bolts
and units. Each link names the version it meant. Boom keeps the links
between decisions and rules, and between an intent and what it led to
(decided). The planning tool keeps each unit's link to the decisions
and rules it makes hold, and each unit's wait on another. A link
behind its target's newest version is out of date (decided).

| Link | From | To | Kept by |
|---|---|---|---|
| led to | an intent | its elaborations, decisions and rules | Boom |
| rests on, replaces | a decision or rule | another | Boom |
| holds or not | a decision or rule | a repository, at a merge | Boom |
| makes hold | a unit | a decision or rule, by version | the planning tool |
| waits for | a unit | another unit | the planning tool |
| in | a unit | its bolt | the planning tool |

**The models, cheapest first.** A planning run is one flume kind whose
stages climb a ladder (decided as a ladder; the stages are my
proposal):

```mermaid
flowchart LR
  c["code<br/>what changed,<br/>what it touches"] --> s["a small model<br/>one short question<br/>for each thing"]
  s -->|"answers that clash"| b["a larger model"]
  s --> p["the proposal"]
  b --> p
  p --> you["you"]
```

1. **Code** reads what does not hold, the open bolts and their units,
   and walks the graph to each unit whose link names a version you
   replaced.
2. **A small model** gets one short question for each thing touched:
   for a decision not yet planned, which unit makes it hold and where
   it goes; for a unit already planned, keep, change, split or drop.
3. **A larger model** takes only the answers that clash, or that cross
   from one part of the system to another.
4. **You** get the proposal, and a card for any split or drop of work
   already running (decided).

Each stage names its model, and the drive tunes them, as each kind's
stages are the drive's to set.

## What you decide in this talk

1. **The tool's name.** The family's names come from a log drive. Three
   that fit: *rollway*, the bank where logs are stacked before they go
   into the river, as work waits for its turn; *cruise*, the count of
   a stand of timber before the cut, as planning sizes work; *raft*,
   logs bound together to travel, as units bound into bolts. I lean
   towards rollway.
2. **What it owns:** the plan alone (A), or the plan with which host
   holds each piece of work (B).
3. **Where it runs:** a host and the cloud, and no CI.
4. **One plan waiting for each repository,** with what arrives
   meanwhile going into the next run.
5. **Which drive moves first.**

## What the talk settled

| Settled | Who settled it |
|---|---|
| Planning is a tool of the family, a command line, and the planning store goes with it. | The person, 2026-12-10, relayed by boomdrive-ops: "we're going to have another CLI tool in the family that is responsible for the planning process, and that planning store will go with that tool." |
| crew is not changed to make the move. | The person, as the brief relays it. |

## Where I read it, 2026-12-10

- Boom's store for the drive, at entry 4133: every decision and rule on
  planning, bolt plans, units, chores, the rail and the planning store,
  and the versions waiting on you, among them
  `the-planning-object-plans-bolts-alone-and-an-operation-object-starts-applies`;
  the narratives `plannings-store` and
  `the-familys-domains-and-their-stores`;
  `each-tool-keeps-its-own-store-for-each-drive`,
  `a-persons-decision-is-kept-by-the-tool-that-asks`,
  `a-crew-drive-moves-to-the-clouds-planning-by-hand`,
  `the-clouds-own-stores-schemas-live-in-its-repository`,
  `each-stores-schema-is-pinned-from-its-tools-repository`,
  `the-cloud-leads-each-stores-schema`,
  `planning-plans-each-repository-from-what-does-not-hold-there`,
  `a-bolt-plans-yes-makes-all-or-nothing`, `each-edit-is-its-own-call`,
  `a-bolt-plans-change-is-computed-by-code`,
  `an-open-bolt-takes-new-units-until-it-lands`,
  `planning-objects-are-fixed-in-code`,
  `a-planning-launch-reads-the-drive-only-through-its-brief`,
  `work-is-sized-in-flumes-points`,
  `waiting-units-are-offered-by-priority-then-approval-time`,
  `each-page-action-is-a-tool-of-the-clouds-mcp-server`,
  `boom-never-stores-a-plan-a-unit-or-a-bolt`,
  `no-open-source-tool-needs-the-cloud`.
- boomdrive-cloud main at `52bcf48c9`: `workers/control-plane/src/planning.ts`
  and `src/planning/`, `stores/planning/schema/v1/`, `design/roadmap.md`
  waves 1 and 2, `packages/ui/src/components/bolts.ts`.
- crew 's command help (`crew bolt`, `crew unit`, `crew chore`,
  `crew plan`), and afterthought/crew-state's `boomdrive/main`:
  `plan.rec` and `proposals.rec`.
- Boom main at `77c8677b`:
  `design/research/2026-11-15-planning-and-boom-storage/`, the planning
  pipeline, the graph, local first and the cloud, and its open
  questions; `boom approve`'s help.
- The original Flywheel, agentplot/flywheel-next main:
  `definitions/planning.yaml` and `definitions/proposal.yaml`.
- The signals in the brief: the planner's on previews in the book's
  context, boomdrive-ops' on planning as a tool of the family, and the
  design agent's on this follow-up.
- This repository: the page of the talk on how an intent enters
  Inception, and `design/principles.md`.
