# How crew and Rollway plan a drive side by side

A research talk of 2026-12-15 between the person and boomdrive-design's
researcher. The question: can Rollway plan beside crew while Rollway is
made ready, so that the boomdrive drive keeps its pace, and when and how
does a drive move from crew to Rollway?

Each step says whether it is **built**, **decided** (accepted in Boom,
with nothing built), or **my proposal**. The last section says where
each fact was read, and when.

## What the talk settled

The person decided each of these on 2026-12-15, by picking it from the
researcher's options. Their words that day: "set up a trial drive in the
cloud and test it there before moving ... That works fine and then
moving to D works."

1. **crew keeps the boomdrive drive as it is.** crew's code and its way
   of planning stay unchanged. The pieces Rollway lacks are built as
   ordinary work of the boomdrive drive, planned by crew.
2. **Rollway is proved on a trial drive in Boomdrive Cloud.** The trial
   drive is a new drive on app.boomdrive.dev beside the boomdrive drive,
   and deneb takes its work.
3. **The trial drive plans one new small repository,** made for the
   trial, with a few real rules in Boom, so its work touches nothing of
   the boomdrive drive.
4. **The trial grows in slices.** It starts once you can ask for work on
   the drive page and a bolt runs end to end: a planning agent, your
   yes, a host builds, the bolt lands. Boom's reconciliation of each
   rule in each repository joins when it is built. You try each slice
   on the trial drive.
5. **The boomdrive drive then moves whole (way D below),** on your word,
   with crew finishing the bolts it started.
6. **You ask for work on the drive page by naming rules.** You pick a
   repository and the accepted decisions and rules you want to hold
   there, and Boomdrive Cloud starts a planning agent with them as what
   is due. The way stays after Boom's reconciliation is built.
7. **One-tap approval is the one of crew's ways that Rollway must keep
   before the boomdrive drive moves:** you approve a proposal in one
   step, on the drive page with your passkey.
8. **The boomdrive drive moves on your word alone,** with no set bar.

The person approved the talk's visual page,
`2026-12-15-how-crew-and-rollway-plan-a-drive-side-by-side.html`, in
Crit on 2026-12-15 with no comments, and accepted its claims in Boom
the same day as one batch, by entry 5539: the narrative
`how-a-member-gets-work-from-rollway-and-a-crew-drive-moves-into-it@f5ea20be7434`
with `a-crew-drive-moves-into-rollway-by-hand@c0db3cb30eaf`,
`a-drives-new-bolts-start-from-one-planner@837d407d84b5`,
`a-member-answers-a-proposal-on-the-drive-page-in-one-act@9f57fe2449b3`,
`a-member-asks-for-work-by-naming-a-repository-and-the-claims-to-make-hold@91435b990a90`
and
`the-drive-page-draws-plan-work-from-rollway-and-other-work-on-its-own@59e43da959ad`.
The person's note on the narrative, 2026-12-15: "We need to remember
that bolts need to be created through flume and sluice first". Its
answer: a member's yes issues each new bolt's launch, sluice makes the
bolt's branch at flume's asking, and the bolt's units run from that
branch; the page shows the bolt's launch, branch and landing from
flume's and sluice's records.
The trial drive, its repository and its slices are the plan's, and go
to the planner, not to Boom.

The researcher settled one more point, as a design choice that is the
researcher's to make: the drive page draws every bolt and unit from
Rollway's plan and each unit's progress from flume's record, and draws
work that no plan holds (a fix of main, and crew's work until the move)
on its own, with no bolt around it. The page's code that works bolts out
from branches goes. Until the boomdrive drive moves, crew's own board
groups its bolts.

## Rollway today, shown

Rollway's newest release, v0.2.2 of 2026-12-12, run on a throwaway
drive whose files stayed in a scratch folder, with a proposal an agent
might write for a small repository:

```text
$ rollway --drive talk-demo propose demo-draft.json
proposal 4fd46832fb219f07fd06cb0438aff51a is made

boomdrivedev/walk-test
  bolt a-greeting-names-its-reader   new
    + the-greeting-takes-a-name           change   2 pts
    + the-page-shows-the-named-greeting   change   1 pt    waits for the-greeting-takes-a-name
  chores
    + the-readme-says-how-to-run-it   chore   1 pt

$ rollway --drive talk-demo proposals
4fd46832…   waiting   boomdrivedev/walk-test   adds 3, changes 0, moves 0, drops 0

$ rollway --drive talk-demo plan
the plan holds no open bolt and no chore in work
```

The proposal waits for a yes. A member gives it at the terminal, with
`rollway approve` and a touch of their security key, and the yes writes
the bolt and its units into the plan. That is where Rollway stops: no
part of Rollway asks flume to run a unit, so a bolt in Rollway's plan
never starts.

```mermaid
flowchart LR
  d["an agent's<br/>proposal"]:::built --> y["your yes<br/>at the terminal"]:::built --> p["Rollway's plan"]:::built
  p -.-> s["flume runs<br/>each unit"]:::not
  s -.-> m["merged,<br/>marked in the plan"]:::not
  m -.-> l["the bolt lands"]:::not
  classDef built fill:#e6efe1,stroke:#3d6b35,color:#0e1116
  classDef not fill:#f6e3e1,stroke:#9b3b2f,color:#0e1116,stroke-dasharray:4 3
```

| Step | crew today | Rollway | Status in Rollway |
|---|---|---|---|
| An agent proposes bolts and units | the planner, from units the design agent queued | `rollway propose`, from a draft | built |
| A planning agent works out what is due from Boom | none: the design agent queues each unit by hand | `rollway planning`, two steps | the steps built; starting one on a host waits on Boom work not yet designed |
| You answer a proposal | a Pending You card | the terminal, with your security key; later the drive page, with your passkey | the terminal built; the page decided |
| Your yes starts the work | crew writes the starts that the runner reads | Rollway asks flume to run each unit whose turn has come | not built: its unit waits on a Boomdrive Cloud change |
| A merged unit is marked merged | the runner's report | Rollway reads flume's end of the unit | not built: the same unit |
| On a drive joined to Boomdrive Cloud, a host takes each ready unit | the runner on the host | the cloud offers each ready unit to the drive's hosts | not built |
| The drive page draws each bolt | from each branch's base | from Rollway's plan | the branch drawing built; the change that draws from Rollway's plan is held |
| A proven bolt lands, or waits for your send | crew's landings card | each bolt is auto or manual, and a manual one waits for your signed approval | auto and manual built; the signed approval refused on a host |
| Rollway on the host | none | none | not installed on deneb |

## What a drive's move into Rollway hands over

```mermaid
flowchart LR
  subgraph moves["Rollway takes"]
    direction TB
    q["queue"] --> pr["propose"] --> ys["your yes"] --> st["start"] --> la["land"]
  end
  subgraph stays["crew keeps, for now"]
    direction TB
    an["answer stopped work"]
    rv["review batches"]
    op["deploys"]
    id["ideas"]
  end
  st --> fl["flume builds"]:::same --> sl["sluice merges"]:::same
  classDef same fill:#eef0f3,stroke:#6b7280,color:#0e1116
```

Rollway takes a drive's plan, its proposals, your yes, the starts, and
the landing of the bolts it started. flume builds each unit and sluice
merges it, as today. Answers to stopped work, review batches, deploys
and ideas are later steps of the road from crew to Boomdrive, and
Rollway takes none of them.

Rollway is the planning step of that road (decided). The road of
2026-12-06 named the step "Planning in the cloud". On 2026-12-10 the
person made it a tool of its own and named it Rollway, and the decision
that Rollway keeps the plan alone was accepted on 2026-12-11.

## Five ways to run side by side

```mermaid
flowchart TB
  subgraph A["A · a trial drive first"]
    direction LR
    a1["crew:<br/>the boomdrive drive, whole"]:::crew
    a2["Rollway:<br/>a small drive of its own"]:::roll
  end
  subgraph B["B · one repository at a time"]
    direction LR
    b1["crew:<br/>most repositories"]:::crew
    b2["Rollway:<br/>the moved ones"]:::roll
  end
  subgraph C["C · Rollway copies crew's plan"]
    direction LR
    c1["crew:<br/>plans and runs"]:::crew
    c2["Rollway:<br/>a copy that runs nothing"]:::roll
  end
  subgraph D["D · whole drive; crew finishes what it started"]
    direction LR
    d1["crew:<br/>its started bolts, to the end"]:::crew
    d2["Rollway:<br/>every new bolt"]:::roll
  end
  subgraph E["E · no move"]
    direction LR
    e1["crew:<br/>the boomdrive drive, always"]:::crew
    e2["Rollway:<br/>new drives only"]:::roll
  end
  classDef crew fill:#e3eaf6,stroke:#2f5597,color:#0e1116
  classDef roll fill:#f0e7cc,stroke:#7d6110,color:#0e1116
```

| | A. Trial drive first | B. One repository at a time | C. Rollway copies crew's plan | D. Whole drive; crew finishes what it started | E. No move |
|---|---|---|---|---|---|
| What runs where | crew plans the boomdrive drive, unchanged. Rollway plans a small new drive on deneb, not joined to Boomdrive Cloud | crew plans most repositories, Rollway the ones you move | crew plans and runs; Rollway holds a copy and runs nothing | on your word, crew starts nothing new; Rollway starts every new bolt; crew's started bolts merge and land in crew | crew keeps the boomdrive drive; Rollway plans new drives |
| What it takes | Rollway starts units and marks them merged; Rollway installed on deneb; your key in Rollway's settings; the design agent writing proposals with `rollway propose` | all of A; the drive page drawing crew's bolts and Rollway's side by side; the planner working in two tools | code that reads crew's files into Rollway, or an agent copying each of crew's changes by hand | all of A; the cloud offering ready units to hosts; Rollway's plan copied to Boomdrive Cloud; an agent proposing crew's unstarted work in Rollway once | nothing new |
| What it proves | the whole path, from your yes to a landed bolt, on real but small work | Rollway on real work, one repository at a time | that a copy matches | Rollway at full pace | nothing |
| Cost | low; crew is unchanged | page code that draws two ways until the last repository moves | code or upkeep used only for the move | one copy of the unstarted work, by an agent | crew is kept for good; two planning tools |
| Risk | small work hides problems that show only at full pace | one drive's view split for weeks; work that spans two repositories is held by hand across two tools | breaks your rule against code for a move | if Rollway stalls after the switch, new work stalls | Rollway never meets real pace; crew never goes |

**My recommendation: A, then D.** Rollway runs a trial drive first,
while crew plans the boomdrive drive as it does today. The boomdrive
drive moves whole on your word, with crew finishing the bolts it
started, so new work never stops.

- A proves the whole path, from your yes to a landed bolt, and costs
  nothing in crew. It is also the first thing Rollway can run: the start
  of each unit on a drive with no Boomdrive Cloud is the piece in
  flight, and the cloud's offering of ready units, which the boomdrive
  drive needs, comes after it.
- D keeps the pace. The drive's new bolts start from Rollway the day you
  say so, and crew's started bolts merge and land in crew as they would
  have. The drive page needs no second drawing: it draws every bolt from
  its branch, and a bolt Rollway starts has a branch like crew's. The
  page draws from Rollway's plan once crew's last bolt has landed.
- B splits one drive between two tools for weeks, and its page draws
  two ways meanwhile. C runs nothing, so it proves nothing. E leaves
  crew running for good.

```mermaid
flowchart LR
  t["trial drive<br/>in Rollway"]:::roll --> h["your habits list<br/>met"] --> w["your word"]
  w --> n["new bolts:<br/>Rollway"]:::roll
  w --> o["started bolts:<br/>crew, to the end"]:::crew
  o --> e["crew's last bolt lands"] --> pg["the page draws<br/>from Rollway"]
  classDef crew fill:#e3eaf6,stroke:#2f5597,color:#0e1116
  classDef roll fill:#f0e7cc,stroke:#7d6110,color:#0e1116
```

D changes the accepted decision `a-crew-drive-moves-into-rollway-by-hand`
in one point: a drive moves once you say so, not once its work in
flight has merged. crew's code and Rollway's code stay as they are. The
move is still by hand: an agent proposes crew's unstarted work in
Rollway, and you approve it.

## Where crew and Rollway differ

Before a real drive moves, you say which of crew's ways Rollway must
keep. The last column is yours.

| What you have with crew | What Rollway does | Status in Rollway | Keep before a real drive moves? |
|---|---|---|---|
| You approve a proposal with one tap on a Pending You card | you approve at the terminal, with a touch of your security key; later on the drive page, with your passkey | the terminal built; the page decided | |
| A long proposal opens for reading, with notes | `rollway show` prints its sheet; the drive page will show it | the sheet built; the page not built | |
| The planner keeps at most four bolts building at once, your ruling of 2026-12-03 | Rollway starts each unit whose turn has come; flume's limit for the drive holds the rest until room frees | flume's limit built; Rollway's start not built | |
| A proven bolt lands by itself; one marked to stay waits for your send | each bolt is auto or manual; a manual one waits for your signed approval | auto and manual built; the approval refused on a host | |
| crew refuses a proposal that names a decision you have not accepted | Rollway links each unit to the decisions and rules it makes hold, and checks none of them in Boom | built, with no check | |
| The planner proposes new bolts every hour | the design agent writes proposals by hand; later, a planning agent proposes when Boom shows something due | by hand built; the planning agent not built | |
| One proposal holds bolts of several repositories | the same; a proposal also splits into one part for each owner, and each part takes its own yes | built | |
| A unit can wait on another unit | a unit waits only on a unit of its own bolt, or on one already merged | built; none of crew's 58 waits crosses a repository | |
| crew's board and its own page | the drive page on Boomdrive Cloud | the page built; drawing from Rollway not built | |

## What the person decides

1. Does a trial drive come first, and which repository does it plan? A
   new small repository keeps it apart from the boomdrive drive. The
   walk test repository is idle since 2026-11-27.
2. Once the trial holds, does the boomdrive drive move whole, with crew
   finishing what it started, or does it stay in crew for good?
3. Which rows of the table above must Rollway keep before a real drive
   moves?

## Where each fact was read

All read on 2026-12-15.

- Rollway's commands and what is not built: Rollway's README on GitHub
  main, and the release v0.2.2, run on a throwaway drive.
- No check of a decision's state in Boom: Rollway's code on main, by a
  search of its rules and commands.
- crew's plan for the boomdrive drive: `crew bolts --label boomdrive`
  gave 125 bolts, 50 started with 111 units and chores among them, 70
  planned and not started, and 56 units queued. Of Rollway's own work,
  the unit that starts each unit whose turn has come waits on Boomdrive
  Cloud's change to Rollway's events; the unit that starts a planning
  agent on a drive with no cloud is held for Boom work not yet designed.
- crew's ways: `crew --help`, and Boomdrive Cloud's
  `design/from-crew-to-boomdrive.html` on main, of 2026-12-06.
- The drive page's drawing: Boomdrive Cloud's
  `packages/ui/src/components/bolts.ts` on main; its change to draw from
  Rollway's plan is held, by `flume list`.
- Decisions in Boom: `a-crew-drive-moves-into-rollway-by-hand@1a93011493a0`,
  `rollway-is-the-familys-planning-tool-and-keeps-the-plan-alone@322885f9b4b8`,
  `flume-never-names-a-bolt@a9ad73ec942e`,
  `a-bolts-branch-is-made-when-its-card-is-approved@1d1ef36ffb18`, and
  the two withdrawn versions of 2026-12-15:
  `a-crew-drive-moves-into-rollway-by-hand@e0373a853b33` and
  `the-drive-page-draws-rollways-bolts-and-each-other-place-by-its-base@8c1601785683`.
