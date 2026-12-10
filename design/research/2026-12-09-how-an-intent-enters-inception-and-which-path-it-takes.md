# How an intent enters Inception, and which path it takes

An intent is one piece of work that you said yes to, made from the
signals that asked for it. Inception is the first column of a drive's
board, and it holds each open intent with the work done on it so far.
This page draws how an intent gets there, the paths it can take from
there, and what happens today on crew in its place. Each step says
whether it is **built**, **decided** (written in an accepted record or
rule, not built), or **my proposal**, and the last section says where
each was read.

## The whole path

```mermaid
flowchart LR
  sig["signals<br/>no rule took them"] --> cur["curation"]
  cur -->|"a card: yes, drop,<br/>split, or another path"| open
  you["you make one"] --> open["intent open<br/>Inception"]
  open --> talk["a talk with you"]
  open --> alone["an agent's design,<br/>on its own"]
  open --> chore["chore"]
  talk --> boom["decisions and rules<br/>proposed in Boom"]
  alone --> boom
  boom -->|"you accept, signed"| plan["planning proposes bolts<br/>Bolt plan"]
  chore --> merged["merged into main"]
  classDef column fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class open column
```

- **Decided.** Curation, an agent's run over the signals no rule took,
  joins them into a proposed intent. You answer yes, drop or split. An
  intent you make yourself is open at once, with no card.
- **Decided.** Each path is one of flume's kinds that takes an intent. A
  talk and an agent's design end with their findings proposed in Boom,
  and their work is done when you accept them. A chore is merged with
  no plan.
- **Decided.** Planning takes one intent at a time and proposes its
  bolts once Boom holds the accepted decisions and rules.
- **Built.** Of this whole path, only the chore kinds and the empty
  Inception column are built. The column says that intents fill it, and draws nothing
  else.

## The ways in

```mermaid
flowchart TB
  ev["a meeting, a release, a failed deploy,<br/>an agent's finding, your note in Boom"] --> cap["capture"] --> sig["signal"]
  sig -->|"a rule matches it"| op["the rule's work<br/>Operation, never Inception"]
  sig -->|"no rule"| un["waiting signal<br/>counted at the head of Inception"]
  un --> cur["curation"]
  cur -->|"joins signals"| prop["intent proposed<br/>a card for you"]
  cur -->|"one small piece of upkeep"| ch["chore proposed<br/>on its repository"]
  cur -->|"already answered, or nothing to do"| none["no intent"]
  you["you, from a capture<br/>or in your own words"] --> open["intent open"]
  prop -->|yes| open
```

| Way in | Card for you | Status |
|---|---|---|
| Curation joins signals that no rule took | yes: yes, drop or split | Decided. Neither curation nor its card is built |
| You make an intent from a capture, or from your own words | none: it opens at once | Decided, not built |
| An agent finds something outside its own work | through curation | Decided, not built |
| Your note in Boom on a design that no agent's work made | through curation | Built: millpond reads Boom's notes each round and takes each such note as a capture |
| Your note in Boom on a design that an agent's work made | none: the note reopens that work, inside its intent | Decided. flume's part waits, not yet planned |
| A rule's match, such as a new release of a tool a repository uses | none: the rule's work starts at once, under Operation | Built in millpond. The cloud draws nothing of it in Inception, and its Operation panel waits, not yet planned |
| The head of Inception counts the signals waiting for curation | | Decided, not built |

## The paths out

| Path | How it ends | Status |
|---|---|---|
| A talk with you, like this page's | its findings proposed in Boom; done on your accept | Built as blueprints' research kind, which ends with this page, after which the design agent writes the records by hand |
| An agent's design work on its own | the same | Decided; no such kind is built |
| A chore | merged into main, with no plan | Built: flume's chore kinds |

An intent holds one piece of work at a time that waits for your yes.
Signals that arrive meanwhile join that piece of work. One piece of work
can cover several intents (decided).

## Today, on crew

crew has no intent. The design agent does curation, and the choice of
path, by hand.

```mermaid
flowchart LR
  w["your words,<br/>in the pane or on a card"] --> d["design agent"]
  d -->|"crew signal"| s["signal in crew's files"]
  d -->|"flume launch research"| t["a talk with you<br/>a page in blueprints"]
  t --> d
  d -->|"boom propose"| b["decisions and rules<br/>proposed in Boom"]
  b -->|"you accept"| u["design agent adds a unit<br/>naming them"]
  u --> p["planner proposes bolts"]
  p -->|"you approve on a card"| bolt["bolt"]
```

All of it is built. flume's own word "intent" today names the work
that several places share, so that they keep one account. It holds no
signals and no answer of yours.

## Where the designs disagree

Four records disagree on parts of the path. Each needs one answer
before Inception is planned.

### 1. Which tool keeps the intent

The lineage, accepted on 2026-12-07, says millpond records the proposed
intent, your yes and how it is worked. The cloud's rule that its
planning objects are fixed in code lists intents and elaborations among
them, each with tables of its own.

| | millpond keeps it | the cloud keeps it |
|---|---|---|
| Where your yes goes | an event in millpond's store, as your answer to a stopped place is an event in flume's | a row of the cloud's planning |
| What the board reads | its copy of millpond's store, which the page already holds | planning's store, plus millpond's for the signals |
| Who changes what | the cloud sends your act down; millpond writes it | the cloud writes it, then tells millpond of each drop and split |
| Work it adds | four events in millpond: answered, routed, closed, split | an intent table, its state machine, and a sync of each change down to millpond |

**My proposal: millpond keeps it.** It owns the signals that an intent
is made of, its store already holds each sent intent and its landing,
and the rule that each tool records the acts on what it owns then holds
with no exception. The cloud's rule changes to list bolts, units and
bolt plans alone.

### 2. One card, or two acts

The lineage lists your yes and your choice of path as two acts. The
cloud's rules put the first piece of work on the intent's own card, so
your one answer opens both.

```text
Intent proposed: the drive's page loads its stores in parallel
  4 signals, from 2 meetings and 1 note
  First: a talk with you (the drive's default)
  [ Yes ]  [ Another path ▾ ]  [ Split ]  [ Drop ]
```

**My proposal: one card.** One yes writes both of millpond's records,
your answer and its path. The path offered is the drive's default, or
the one curation names, and you can change it before you say yes.

### 3. The talk is a path of its own

Today a research talk takes no intent, and it ends with a page in
blueprints that the design agent turns into records later. The
accepted rule says a research file alone ends no such work: its
findings must be proposed in Boom.

```toml
[kinds.research]
input = "intent"        # flume's rule: each kind takes one input
label = "inception"
lands = true
# the talk's last step proposes the design and its records to Boom,
# and waits on your accept, which ends it
```

**My proposal:** the talk becomes a path that takes an intent, and its
last step proposes the design and its records to Boom, where you
accept them. The page stays as the place they came from. The design
agent's step of writing records afterwards goes away.

### 4. Which kinds count as a path

flume's statement lists two of its own kinds that take an intent:
chore, and plan, which writes a plan and then code from it. millpond's
statement sends your chosen work to one of those two. The lineage says
every change comes from a plan you approved, which flume's plan kind
does not ask for.

**My proposal:** in a drive, the paths offered are the kinds that take
an intent and either propose to Boom or are chores. flume's plan kind
stays for flume on its own, and is never offered on an intent's card.

### A chore skips Inception

The lineage sends a chore through an intent. The cloud's rule raises a
chore that curation proposes as a proposed chore on its repository,
with that repository's other chores, in one card. Both hold if the
chore's intent is millpond's record and the board draws the chore with
its repository's chores, never in Inception. **My proposal**, and
written here as mine since it changes no rule.

## What the talk settled

Nothing yet.

## Where I read it, 2026-12-09

- Boom's store for the drive, read with `boom show` and `boom search`:
  the lineage (`the-lineage@db3e2788dc57`); `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans@08c7a08f7b19`;
  `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom@a1ba8984e178`;
  `an-elaboration-ends-with-its-findings-in-boom@fa8221930b3e`;
  `millpond-calls-the-work-curation-proposes-an-intent@4528aec45585`;
  `each-tool-records-the-acts-on-what-it-owns@8644120e7dc3`;
  the cloud's `planning-objects-are-fixed-in-code@9df56a403ddd`,
  `what-a-member-makes-is-approved-by-their-act@b869b0d4904d`,
  `an-intent-has-at-most-one-elaboration-awaiting-approval@5c5cbfcce9d2`,
  `an-elaboration-over-several-intents-is-one-item@4f05f6d95d84`,
  `a-curation-run-opens-no-intent-and-starts-no-work@31184eab676e`,
  `a-chore-with-no-bolt-is-proposed-on-its-repository@07b5263cf805`,
  `a-finding-or-chore-is-an-offer@982b91b5552d`,
  `inceptions-head-counts-the-inboxs-unmoved-signals@22fe8a86b2e4`,
  `nothing-starts-on-a-kind-no-host-holds@2aa288940669`,
  `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder@4612c80f2dc3`;
  `a-note-on-a-narrative-reopens-the-elaboration-that-made-it@d4a41b852ef9`.
- boomdrive-cloud main at `1fb623771`: `openspec/specs/drive-page`,
  `item-history`, `page-stores`, `planning-store`, `planning-launches`,
  `launch-asks`; `packages/ui/src/components/board.tsx`;
  `design/domain-model.html` for the intent's and elaboration's states.
- millpond main at `31bd37b`: its store's events (a capture taken, a
  rule's item closed, an item sent, a send's landing, a Boom send read,
  captures imported, settings set) and `crates/millpond/src/notes.rs`.
- flume main at `f6ca901e2`: no kind declares its input yet; the one
  input is in `models/seams/flume.allium`.
- blueprints: `design/flume/requirements.md` clauses 22, 228 and S85;
  `design/millpond/requirements.md` sections 1, 2 and C.13;
  `.config/flume.toml` for the research kind.
- crew's own help, for `crew signal`, `crew unit` and `crew plan`.
