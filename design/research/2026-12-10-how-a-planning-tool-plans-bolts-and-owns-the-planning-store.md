# How Rollway plans bolts and owns the planning store

Planning turns the decisions and rules you accept in Boom into bolts
and units. This page designs Rollway, the family's planning tool: a
command line like flume, sluice and Boom, which owns the planning store.
It answers five questions: what Rollway owns, where it runs and how its
store syncs, how a proposal is made, shown, changed and answered, how
today's planning moves into it, and how the planning part of Inception
works, with its graph and its models.

Each step says whether it is **built**, **decided** (an accepted
decision or rule in Boom, with nothing built), **settled** in this talk,
or **my proposal**. The last section says where each was read.

The **plan** is the bolts and units as they stand. A **proposal** is a
suggested change to the plan, as crew's `plan.rec` and `proposals.rec`
split them (settled). Boom's earlier claims say "bolt plan" for a
proposal.

## Where planning is today

```mermaid
flowchart LR
  crew["crew<br/>its plan in recutils files"] -->|"asks to run work"| runner["runner"] --> flume
  cloudp["the cloud's planning<br/>hosts · launches · holds"] -->|"offers work"| flume
  flume --> sluice --> main["merged"]
  classDef built fill:#e6efe1,stroke:#3d6b35,color:#0e1116
  class crew,cloudp built
```

| What | Where it is | Status |
|---|---|---|
| Each drive's bolts, units, chores, their order and the planner's proposals | crew, in recutils files on a git branch for each drive | Built |
| A proposal you approve, with each unit's move between bolts | crew's proposals, approved on a Pending You card. One proposal holds bolts of several repositories, each bolt in one repository: proposals 348 and 351 each held bolts in six | Built |
| Each host's presence, and each piece of work the cloud asked a host to run, with the host that holds it and for how long | the cloud's planning store, one for each drive | Built |
| Proposals, bolts and units in the cloud, and the page's Bolt plan column | the cloud's rules and its roadmap's second wave | Decided, not built |
| The bolts the page draws today | worked out from flume's places, by which branch each starts from | Built; Rollway replaces it |
| A plan's approval, by the fingerprint of its document, with the decisions it covers | Boom's `approve` | Built, and nothing writes it; Rollway takes it |

Three facts shape the design. The cloud's planning store holds no bolt
and no unit yet, so Rollway starts its store fresh. crew keeps its plan
as it is: by your accepted decision, a drive leaves crew when its work
in flight has merged, and an agent adds its queued units to the new
plan by hand. And the cloud's Planning object also starts each
repository's deploy job today. That start belongs to timber: timber's
store records each start of an apply, by timber's rule of when, and the
cloud or timber's command line runs the rule (settled). So the Planning
object reads nothing of timber's store.

## What Rollway owns

```mermaid
flowchart TB
  boom["Boom<br/>decisions · rules · intents<br/>whether each holds"]
  plan["Rollway<br/>proposals · bolts · units · chores<br/>order · your yes"]
  cloud["Boomdrive Cloud<br/>which host runs what"]
  flume["flume<br/>runs each unit"]
  sluice["sluice<br/>merges"]
  boom -->|"what does not hold"| plan
  plan -.->|"names claims,<br/>by version"| boom
  plan -->|"approved, ready to run"| cloud
  cloud -->|"offered to a host"| flume
  plan -.->|"on one host,<br/>no cloud"| flume
  flume --> sluice
  sluice -->|"merged"| plan
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class plan col
```

Rollway keeps what planning decides and what you decide about it.
Everything else stays where it is.

| Rollway keeps | Stays where it is |
|---|---|
| Each proposal, from the planning run to your answer | Decisions, rules and intents, and whether each holds in each repository: Boom |
| Your yes on each proposal, signed with your key | Your accept of each decision and rule: Boom |
| Bolts: name, goal, repository, order, held or not, closed or not | What each host holds and runs, with its stages: flume |
| Units and chores: name, kind, words, size in points, which units each waits for, the decisions and rules it makes hold | A merge and its checks: sluice |
| An intent's next elaboration, proposed and held for your yes | Deploys, releases, and each start of an apply: timber |
| The questions planning asks you, and your answers | Which host takes which piece of work, and for how long: the cloud |

Three ways to draw the line were weighed:

| | A. The plan alone | B. The whole planning store | C. The cloud keeps planning |
|---|---|---|---|
| Rollway's store holds | proposals, bolts, units, chores, order | the plan, and which host holds each piece of work | nothing; Rollway reads and writes the cloud's store |
| Works with no cloud | yes: on one host it asks flume to run each unit | yes, but its store carries what only the cloud uses | no |
| What the cloud keeps | which host runs what, as today | nothing of planning | everything, as today |
| Cost | two stores where today has one | the open-source tool carries events only the cloud writes | breaks your ruling that the store goes with the tool |

**Settled: A, the plan alone.** The plan is made of decisions, which
change at the speed you answer. Which host holds which piece of work
changes every minute, and only the cloud with several hosts needs it.
The accepted rule that no open-source tool needs the cloud keeps the
second kind out of Rollway.

### The questions Rollway asks you

Each question Rollway asks you is kept in its store with your answer,
as the accepted rule that the tool that asks keeps the answer says. The
rail gathers them with every other tool's.

| Question on the rail | Answers |
|---|---|
| A proposal | Approve, signed · Send back with notes · Later · Drop; each change made on its own before your answer |
| An intent's next elaboration | Approve · Another kind · Drop |
| A repository's proposed chores, as one card | Approve · Drop each |
| A bolt whose units have all merged | Close, which merges the bolt · Hold |
| A bolt held from merging | Release |
| A bolt whose start was refused | Try again · Drop |

## Where it runs and how its store syncs

```mermaid
flowchart LR
  subgraph host["a host"]
    cli["Rollway's<br/>command line"]
    run["a planning run<br/>a flume kind"]
    local[("the plan,<br/>local copy")]
    run -->|"its proposal"| cli
    cli --> local
  end
  subgraph cloud["Boomdrive Cloud"]
    obj[("Rollway's store<br/>one for each drive")]
    page["the drive's page"]
    core2["the same rules,<br/>built for the browser"]
  end
  local <-->|"sync"| obj
  page --> core2 -->|"your answer"| obj
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class cli,core2 col
```

**One set of rules, in two places.** The rules that check a change to a
proposal (a unit's move, the units it waits for, a yes that makes all
or nothing) and that draw what a proposal changes are one library,
built for the command line and for the browser and the cloud, as Boom's
rules are today. A unit you move on the page and a unit an agent moves
on a host are checked by the same code. Boom's rules in the browser are
built; the same for Rollway is my proposal.

| Where | What runs there | Status |
|---|---|---|
| A host | the command line, its copy of the store, and each planning run as a flume kind | Settled; planning as a flume kind on a host is decided |
| Boomdrive Cloud | the store's copy for the drive, the page, your answers, and the rules built for the browser | Settled; the page and the sync are built for other stores |
| A repository's CI | nothing | Settled |

**Why not CI.** A planning run is an agent's session, which runs as a
flume kind on a host, by the accepted rule that a host runs only the
work planning or a person asked for. What makes planning due is worked
out by code from the stores the host and the cloud already hold. A CI
job would add a third way in for credentials and a model's key.

**How the store syncs.** It syncs as every tool's store does: one store
for each drive, kept on each host and synced through the cloud while
the host is attached. Its schema is defined in boomdrive-cloud and
published, and Rollway builds from the published copy, as the accepted
rule for each schema the cloud reads from a tool says (decided). The
store is new, so its first version is the first written that way. The
cloud's own planning store keeps hosts, launches and leases, as built,
and its schema stays in boomdrive-cloud, unpublished (decided).

| Who writes Rollway's store | What |
|---|---|
| Rollway on a host, from a planning run | a proposal, an intent's next elaboration, a proposed chore |
| You, on the page or the command line | each change to a waiting proposal, each answer, the yes signed with your key |
| Rollway, from flume's and sluice's stores | a unit started, merged or dropped, each linked to flume's place or sluice's merge |
| An agent moving a drive in | a proposal of the drive's queued units, for you to approve |

**With no cloud,** a drive is one host. Rollway keeps its store there,
asks flume to run each unit whose turn has come, and reads each end
from flume. With the cloud, Rollway marks a unit ready, and the cloud
offers it to the drive's hosts as it does today.

### What flume knows of a bolt

```mermaid
flowchart LR
  r["Rollway<br/>bolt · unit · waits"] -->|"run unit X,<br/>from branch B"| f["flume<br/>a place for unit X"]
  f --> s["sluice<br/>merged"]
  s -->|"unit X merged"| r
  p["the drive's page"] -.->|"bolts and units"| r
  p -.->|"each unit's stage,<br/>by unit"| f
```

flume never names a bolt (settled). Rollway asks flume to run a unit
from the branch it names, and flume keeps the place for that unit, as
its accepted term for a unit says: one piece of work of an approved
plan. The page draws bolts and units from Rollway's store, and each
unit's live stage from flume's, matched by the unit.

## How a proposal is made, shown, changed and answered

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
there changes, when you ask for work on it, when a signal names it,
when you send a proposal back with notes, or when a unit comes back. A
planning run reads only its brief (decided), and its session can make
no bolt and no unit (decided). It takes every repository that is due,
and ends with one proposal, which Rollway checks and keeps.

A proposal covers one or more repositories, and each bolt belongs to
one repository (settled). One claim that stops holding in eleven
repositories gives one proposal with a bolt in each. What happens to
new work for a repository that a waiting proposal already holds is
open: see what you decide in this talk.

**How crew does it today (built).** Several proposals can wait at
once. A waiting proposal changes in two ways: you clear a new unit on
its card to leave it out, or the planner writes it again on your note,
and the new version replaces the old one on the same card. At your yes,
crew applies every command you kept in one commit, or none when one of
them no longer applies to the plan as it stands; the planner then
writes the proposal again.

**Shown.** One sheet, a section for each repository, its bolts by name
with their units under each, as you described:

```text
proposal · 3 repositories · due: claim X v2 (whole system), your ask
                                     [Approve] [Send back] [Later] [Drop]
-------------------------------------------------------------------------
boomdrive-cloud
  bolt  the drive page shows the design book    open, 2 merged  [rename]
    + a waiting batch opens to its narrative    3 pts  A v2  [bolt][kind][rename][drop]
    ~ the book link names its paragraph         words changed
  bolt  a member signs with a passkey           new             [rename]
    + the page signs Accept with the passkey    3 pts  B v1
    + Send back and Drop sign the same way      2 pts  waits on the unit above
    > a key's add and removal                   moved from: the drive page...
timber
  bolt  a promotion names its claims            new             [rename]
    + ...
flume
  chores
    + move to the next version of its parser    1 pt
-------------------------------------------------------------------------
each unit opens to: its claims in the design book · why it is due
                    · the intent and elaboration · the planning run
```

What the proposal changes, the added units, the moves and the new
bolts, is drawn by code from the proposal against the bolts as they
stand (decided). Each unit opens to four things (my proposal, which
answers the planner's signal and your ask to reach Boom and the
elaboration from the card):

1. each decision and rule it makes hold, at its paragraph in Boom's
   design book, with what changed in it;
2. why it is due: the claim that stopped holding in that repository,
   the signal, or your ask;
3. the intent and the elaboration its claims came from;
4. the planning run that proposed it.

**Changed.** Each change is its own act, recorded when you make it
(decided):

| Change | What the rules check |
|---|---|
| Move a unit to another bolt of its repository, open or new | the units it waits for move with it or have merged; a bolt of another repository is refused |
| Make a new bolt for a unit | the bolt takes the unit's repository |
| Rename a unit or a bolt | nothing else moves; an open bolt keeps its branch |
| Give a unit another kind | its waits stay |
| Make a unit wait for another, or not | no circle, and both in one bolt or the other merged |
| Change a unit's size | points on flume's scale |
| Drop a unit | no unit that stays waits for it |

A change the rules refuse is refused when you make it, with the reason
and an offer to take the units that depend on it along, each its own
change. The original Flywheel drew it this way; here it is my proposal.

**Open bolts.** A proposal may add units to an open bolt, change the
words of a queued unit, or move it (decided: an open bolt takes new
units until it merges). When a decision gets a new version while a unit
in flight names the old one, the proposal asks you to send that unit
back to be redone on the new version, or to let it merge and add a unit
for the new version. You get a card for any split or drop of work
already running (decided).

**Answered.** Approve is signed with your key, and Rollway records it as
the answer to its own proposal (settled). The yes names the accepted
decisions and rules each unit makes hold, by version: Rollway links to
Boom, and Boom keeps no link to Rollway (settled). The yes makes every
bolt and unit the proposal leaves standing, or none (decided). Boom
keeps no approval, so `boom approve` leaves Boom. Send back goes to the
next run with your notes. Later takes it off the rail for a week.

**Size, waits and order.** A unit's size is flume's points (decided). A
unit waits for the units it names, which merge first on the bolt (built
in crew, decided in the cloud). Bolts run in the order you set, the
first in line first, and units that wait for room go to hosts by that
order and then by when you approved them (decided).

## Rollway's store

Rollway records events, and builds its tables from them; nothing writes
a table. The tables below are my proposal for the first version, so the
whole of what Rollway keeps is on one page.

```mermaid
erDiagram
  proposals ||--o{ proposal_units : holds
  proposals ||--o{ proposal_bolts : holds
  proposals ||--o{ proposal_reasons : "due because"
  proposals ||--o{ proposal_changes : "your changes"
  proposal_units ||--o{ proposal_claims : "makes hold"
  proposal_units ||--o{ proposal_waits : "waits for"
  bolts ||--o{ units : holds
  units ||--o{ unit_claims : "makes hold"
  units ||--o{ unit_waits : "waits for"
  proposals ||--o{ bolts : "made by its yes"
```

**The live plan**

| Table | One row for each | Its columns |
|---|---|---|
| `bolts` | bolt | repository, name, goal, state (queued, open, held, merged, dropped), place in line, the proposal that made it |
| `units` | unit or chore | bolt, repository, name, kind, words, points, state (waiting, ready, building, merged, dropped), the proposal that made it, flume's place |
| `unit_claims` | decision or rule a unit makes hold | unit, claim, version |
| `unit_waits` | wait | unit, the unit it waits for |

**Proposals**

| Table | One row for each | Its columns |
|---|---|---|
| `proposals` | proposal | its repositories, the planning run, the point of the store it was made against, state (waiting, approved, sent back, later, dropped), who answered, the signature, your notes |
| `proposal_reasons` | reason it is due | proposal, what (a claim stopped holding in a repository, a signal, your ask, sent back, a unit came back), its link |
| `proposal_bolts` | bolt it touches | proposal, bolt, repository, name, new or open |
| `proposal_units` | unit it touches | proposal, unit, bolt, change (add, amend, move, drop), name, kind, words, points |
| `proposal_claims` | decision or rule a unit makes hold | proposal, unit, claim, version |
| `proposal_waits` | wait | proposal, unit, the unit it waits for |
| `proposal_changes` | change you made | proposal, its number, the change, who, when |

**Inception**

| Table | One row for each | Its columns |
|---|---|---|
| `next_elaborations` | intent | the kind proposed, state |

**Its events.** A proposal made; one change to a proposal for each
edit; a proposal answered; a unit you add to an open bolt; a bolt held,
released, closed or moved in line; a unit started, linked to flume's
place; a unit merged, linked to sluice's merge; a unit dropped. A yes
writes no row of `bolts` or `units` itself: the tables make the
proposal's bolts and units from the answered proposal.

Rollway keeps nothing of which host runs what (the cloud), whether a
claim holds (Boom), or a place's stages (flume).

## Claims, repositories, and whether each holds

```mermaid
flowchart LR
  b["Boom<br/>does claim C hold<br/>in repository R?"] -->|"what does not hold,<br/>for each repository"| r["Rollway<br/>which unit makes C hold in R,<br/>and where it stands"]
  b --> p["the drive's page"]
  r --> p
```

A claim binds the whole system, one or more repositories, or a context
whose paths name its repositories (built). Boom judges each claim in
each repository it binds after each merge, and lists for each
repository what does not hold there (decided). What a reading rests on,
its answers and the page that shows them are designed in the open talk
on where each claim stands in each repository, with nothing of it
decided. Rollway reads each
repository's list of what does not hold, and keeps which unit makes
each claim hold there. The page shows the two side by side.

The open talk on risk tiers and the test policy feeds planning too. A
test that names its rule is the cheapest proof that a claim holds,
which Boom's reading uses. A part that lacks the checks its tier asks
for becomes a signal, which makes planning due. So Rollway plans from
claims that do not hold, those signals and your asks, and neither talk
adds to its store.

## Moving today's planning into Rollway

```mermaid
flowchart LR
  subgraph crewd["a crew drive"]
    a["bolts in flight"] -->|"merge in crew"| done["done"]
    q["queued units"]
  end
  q -->|"an agent adds each one,<br/>with Rollway's commands"| p["a proposal"]
  p -->|"you approve"| plan["Rollway"]
  subgraph cloudd["the cloud's planning store"]
    h["hosts · which host holds what"] --> stays["stays in the cloud"]
  end
```

1. **crew's plan.** By your accepted decision, no code moves it. A drive
   moves once its bolts in flight have merged in crew. An agent adds its
   queued units with Rollway's commands, as one proposal across the
   drive's repositories, which you approve. crew changes nothing.
2. **The cloud's planning store.** It holds no bolt or unit to move. Its
   hosts and holds stay in the cloud.
3. **One planner for each drive.** A drive takes its plan from crew or
   from Rollway, never both, so two tools never make bolts for one
   repository. A drive that keeps crew goes on with crew. Rollway is a
   command line on each host, as flume is; no other tool holds it. My
   proposal.

## Inception's planning part: its graph and its models

```mermaid
flowchart LR
  i["intent"] --> e["elaborations"] --> d["decisions and rules<br/>you accepted"]
  d -->|"after each merge"| j["Boom reads each one<br/>in each repository"]
  j --> l["what does not hold,<br/>for each repository"]
  l --> pr["a planning run"]
  pr --> bp["proposal"]
  bp -->|"you approve"| u["bolts and units"]
  u --> m["merged"] --> j
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class pr,bp,u col
```

**The graph.** Its points are intents, decisions and rules, and bolts
and units. Each link names the version it meant. Boom keeps the links
between decisions and rules, and between an intent and what it led to
(decided). Rollway keeps each unit's link to the decisions and rules it
makes hold, and each unit's wait on another. A link behind its target's
newest version is out of date (decided).

| Link | From | To | Kept by |
|---|---|---|---|
| led to | an intent | its elaborations, decisions and rules | Boom |
| rests on, replaces | a decision or rule | another | Boom |
| holds or not | a decision or rule | a repository, at a merge | Boom |
| makes hold | a unit | a decision or rule, by version | Rollway |
| waits for | a unit | another unit | Rollway |
| in | a unit | its bolt | Rollway |
| answered | a yes | its proposal, and the claims it names | Rollway |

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
   from one repository to another.
4. **You** get the proposal, and a card for any split or drop of work
   already running (decided).

Each stage names its model, and the drive tunes them, as each kind's
stages are the drive's to set.

## What you decide in this talk

1. **New work for a repository that a waiting proposal holds.** While a
   proposal with flume's bolts waits on you, a new claim makes flume
   due again. My proposal: the new work joins that waiting proposal,
   marked as added, and your changes so far stay. No second proposal
   holds flume, and a repository that no waiting proposal holds gets a
   proposal of its own. This is how an intent's elaboration takes
   material that arrives while it waits, by the rule you accepted, and
   how crew's planner already replaces a waiting proposal.
2. **One planner for each drive,** crew or Rollway.

## What the talk settled

| Settled | Who settled it |
|---|---|
| Planning is a tool of the family, a command line, and the planning store goes with it. | The person, 2026-12-10, relayed by boomdrive-ops: "we're going to have another CLI tool in the family that is responsible for the planning process, and that planning store will go with that tool." |
| crew is not changed to make the move. | The person, as the brief relays it. |
| The tool is named Rollway. | The person, 2026-12-10, in this talk: "I like the name Rollway. Let's go with that." |
| Rollway keeps the plan alone; which host holds which piece of work stays in the cloud. | The person, 2026-12-10: "I'm fine with the plan alone (A)." |
| Rollway runs on a host and in the cloud, never in a repository's CI. | The person, 2026-12-10: "I'm fine with it not running on CI." |
| flume never names a bolt; bolts and units are Rollway's. | The person, 2026-12-10: "we definately need to not have flume driving the bolt/unit concepts" |
| A proposal covers one or more repositories, and each bolt belongs to one repository. | The person, 2026-12-10: "If one claim touches 11 repositories, that could be 11 bolts, each bolt a repository, but one proposal", and "I think we might as well keep a bolt per repo and then a plan can cover multiple repositories." |
| Your yes on a proposal is recorded and signed in Rollway, and Rollway links to Boom. | The person, 2026-12-10, of the yes recorded in Rollway: "yes. but rollway links to boom" |
| "The plan" is the bolts and units as they stand; "a proposal" is a suggested change to the plan; "bolt plan" goes. | The person, 2026-12-10: "agree on plan/proposal" |
| Each start of an apply is timber's: timber's store records it, whether the cloud or timber's command line starts it. | The person, 2026-12-10: "There's no reason the cloud event couldn't trigger an event that gets stored. Storing that event could just as easily be done ad hoc from a CLI as it could from a cloud implementation so that needs to move out of planning and into Timber's domain." |

## What is proposed in Boom

One narrative, `rollway-the-familys-planning-tool@29377dec3b3b`, holds
the design of this page and includes nineteen claims. They wait on
your accept, and none binds work until you accept it.

| Claim | What it says |
|---|---|
| `plan@727acd0c298d` | the term: the bolts and units of a drive as they stand |
| `proposal@fdb25abae74b` | the term: a suggested change to the plan; it replaces "bolt plan" |
| `rollway-is-the-familys-planning-tool-and-keeps-the-plan-alone@211f50dab630` | Rollway is the planning tool, with its own store; it keeps the plan alone |
| `timber-records-each-apply-start-in-its-own-store@3d50b703c8cc` | each start of an apply is an event of timber's store, by timber's rule |
| `rollway-runs-on-hosts-and-in-the-cloud-and-never-in-ci@bb88ee88c4a0` | a command line on each host, its store's copy and the page's rules in the cloud, no CI |
| `flume-never-names-a-bolt@a9ad73ec942e` | flume runs a unit from the branch Rollway names; the page draws bolts from Rollway |
| `a-proposal-covers-one-or-more-repositories-and-each-bolt-belongs-to-one@f90a005137c9` | one proposal across repositories, a bolt in each |
| `planning-plans-each-repository-from-what-does-not-hold-there@5925a027fe52` | new version: a planning run takes each repository that is due |
| `a-repository-is-in-at-most-one-waiting-proposal@50b9192a57ab` | my recommendation, which waits on you |
| `a-proposal-shows-each-repositorys-bolts-and-each-unit-opens-to-its-sources@8c94286cab1f` | the sheet, each change, and each unit's way back to Boom and the elaboration |
| `a-proposals-yes-is-signed-in-rollway-and-rollway-links-to-boom@f90647c2bdc1` | your yes is Rollway's, signed; each link goes from Rollway to Boom |
| `every-change-comes-from-an-approved-plan@ec66a7606065` | new version: a change comes from a unit you approved in Rollway |
| `boom-never-stores-a-plan-a-unit-or-a-bolt@77c464862348` | new version: Boom stores and names no plan, proposal, unit, bolt or approval |
| `a-change-record-names-no-unit-bolt-or-approval@6da2949206d1` | supersedes the rule that a change record names its unit and bolt |
| `a-units-change-record-covers-only-the-claims-the-unit-names@4b09ddd87133` | supersedes the rule that a change record covers only what its approval covers |
| `planning-objects-are-fixed-in-code@9289d5698b33` | new version: bolts, units, proposals and the next elaboration are Rollway's objects |
| `rollway-holds-an-intents-next-elaboration-for-a-members-yes@317348813fab` | supersedes the cloud's planning holding it |
| `a-planning-run-is-one-kind-whose-stages-climb-the-ladder@af07e2abcd40` | the accepted ladder as one kind's stages, each naming its model |
| `a-crew-drive-moves-into-rollway-by-hand@6cbea67bf889` | supersedes the move into the cloud's planning; still by hand |

## Where I read it, 2026-12-10

- Boom's store for the drive, at entries 4133 and 4147: every decision
  and rule on planning, proposals, units, chores, the rail and the
  planning store, and the versions waiting on you, among them
  `the-planning-object-plans-bolts-alone-and-an-operation-object-starts-applies`;
  the narratives `plannings-store` and
  `the-familys-domains-and-their-stores`;
  `each-tool-keeps-its-own-store-for-each-drive`,
  `each-tool-records-the-acts-on-what-it-owns`,
  `a-persons-decision-is-kept-by-the-tool-that-asks`,
  `a-crew-drive-moves-to-the-clouds-planning-by-hand`,
  `the-clouds-own-stores-schemas-live-in-its-repository`,
  `each-stores-schema-is-pinned-from-its-tools-repository`,
  `the-cloud-leads-each-stores-schema`,
  `planning-plans-each-repository-from-what-does-not-hold-there`,
  `every-change-comes-from-an-approved-plan`,
  `boom-never-stores-a-plan-a-unit-or-a-bolt`,
  `a-bolt-plans-yes-makes-all-or-nothing`, `each-edit-is-its-own-call`,
  `a-bolt-plans-change-is-computed-by-code`,
  `an-open-bolt-takes-new-units-until-it-lands`,
  `planning-objects-are-fixed-in-code`,
  `a-planning-launch-reads-the-drive-only-through-its-brief`,
  `work-is-sized-in-flumes-points`,
  `waiting-units-are-offered-by-priority-then-approval-time`,
  `each-page-action-is-a-tool-of-the-clouds-mcp-server`,
  `an-apply-runs-wherever-the-operator-binds-it`,
  `no-open-source-tool-needs-the-cloud`, and the term `unit` of flume.
- boomdrive-cloud main at `52bcf48c9` and `0a87b2456`:
  `workers/control-plane/src/planning.ts`, `src/planning/` with
  `applies.ts`, `src/timber-store.ts`, `stores/planning/schema/v1/`,
  `design/roadmap.md` waves 1 and 2,
  `packages/ui/src/components/bolts.ts`.
- crew's command help (`crew bolt`, `crew unit`, `crew chore`,
  `crew plan`), and afterthought/crew-state's `boomdrive/main`:
  `plan.rec` and `proposals.rec`, proposals 346 to 365.
- Boom main at `77c8677b`:
  `design/research/2026-11-15-planning-and-boom-storage/`, the planning
  pipeline, the graph, local first and the cloud, and its open
  questions; `boom approve`'s help.
- The original Flywheel, agentplot/flywheel-next main at `f2ce8e3`:
  `definitions/planning.yaml`, `definitions/proposal.yaml`,
  `instructions/schemas/proposal.md`, and the mockup
  `design/mockups/rail-and-board.html` with its proposal sheet and its
  edits for each unit.
- This repository's open research talks, on their branches: where each
  claim stands in each repository (2026-12-07) and risk tiers and the
  test policy for agents (2026-12-09).
- The signals in the brief: the planner's on previews in the book's
  context, boomdrive-ops' on planning as a tool of the family, and the
  design agent's on this follow-up.
- This repository: the page of the talk on how an intent enters
  Inception, and `design/principles.md`.
