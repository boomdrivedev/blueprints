# How an intent enters Inception, and which path it takes

An intent is one thread of design work about one subject, held open
until you close it. Work reaches a drive from many places: you, agents
at work, Boom, the drive's tools and people outside the drive. Only
three things make or feed an intent: your own act, which opens one at
once; curation, which proposes one on a card for your yes; and new
material about an open intent, which proposes that intent's next
elaboration. Each elaboration runs one kind, and the kind is the path:
research, a conversation with you, a prototype, or the statement of
what a system must always do. Every path ends with its findings
proposed in Boom, and planning takes the intent once you accept them.

Each step below says whether it is **built**, **decided** (an accepted
rule or record, or the cloud's roadmap, with nothing built), or **my
proposal**. The last section says where each was read.

## Where work comes from

```mermaid
flowchart LR
  you["You<br/>palette · conversation · channel"]
  agent["Agents at work<br/>findings"]
  boom["Boom<br/>notes · drift"]
  tools["The drive's tools<br/>releases · meetings · deploys ·<br/>publishes · pull requests · files"]
  outside["People outside the drive"]

  you -->|"your act"| open["intent open<br/>Inception"]
  you -->|"plain words"| inbox["the inbox<br/>captures and signals"]
  agent -->|"about other work"| inbox
  agent -->|"about its own intent"| next["that intent's<br/>next elaboration"]
  boom -->|"a note on an<br/>elaboration's design"| next
  boom -->|"any other note,<br/>a model its code breaks"| inbox
  tools --> inbox
  outside --> inbox
  inbox -->|"a rule matches"| op["Operation"]
  inbox -->|"curation"| card["one card: the intent<br/>and its first elaboration"]
  card -->|"yes"| open
  open --> next
  classDef col fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class open,next col
```

| Source | What it makes | Status |
|---|---|---|
| You, in the palette, words marked as the first idea of a thread | a capture and an intent, open at once | Decided, not built |
| You, in the palette, plain words | a capture in the inbox, for curation | Decided, not built |
| You, on a capture: make an intent, or attach it to an open one | an intent open at once, or new material on that intent | Decided, not built |
| You, in a conversation with the drive's agent in chat or Claude over MCP | the same acts as the palette, each one a call you confirm | Decided, not built |
| You, replying in a channel such as Slack or Discord | an answer when it is in the palette's grammar, a capture otherwise | Decided, not built |
| An agent's finding about its own intent | that intent's next elaboration, proposed | Decided, not built |
| An agent's finding about anything else | a capture in the inbox | Decided, not built |
| Your note in Boom on a design that an elaboration made | that elaboration again, with the note as its input | Decided; flume's part waits, not yet planned |
| Your note in Boom on any other design | a capture in the inbox | Built in millpond |
| A design model that its code no longer matches, after a merge | a capture in the inbox | Decided, not built |
| A release, a meeting, a failed deploy, a refused publish, a pull request's talk, a dropped file | a capture in the inbox, read into signals | Releases built; the others decided |
| A person outside the drive | a capture for a member to sort | Decided, not built |

The inbox is millpond's store for the drive. A rule acts on the
signals it matches with no card, and their work shows in Operation,
never in Inception. Curation, an agent's run, sorts every other
signal: into an intent it proposes, onto an open intent, onto a chore,
or nowhere with its reason. Curation never opens an intent, and
nothing an agent offers is work until you say so. The head of the
Inception column counts the signals still waiting for curation and
opens the console's list of captures.

## Your own way in: the palette

The palette is the page's one place to type, opened from anywhere by
a key, in the same grammar as a chat. No model reads what you type
there. The words become a capture, and nothing parses them for a
command.

```text
⌘K ┌──────────────────────────────────────────────────────────────┐
   │ the drive's page loads its stores in parallel                │
   │ [x] first idea of a thread                                   │
   │ will send: capture · first idea of a thread                  │
   └──────────────────────────────────────────────────────────────┘

   plain words           a capture, for curation
   words + the toggle    a capture, and an intent open at once
   /elaborate <kind>     an elaboration over the open intents you pick
   /chore, /unit         work for a repository, skipping Inception
   412 yes               an answer to the card numbered 412
```

An intent you open is approved by the act. It takes its name from your
first words, which you can change later on the intent. Its first
elaboration is proposed from those words. `/elaborate` starts an
elaboration at once over several intents, with the kind you pick; it
is your act too, so no card asks you again. A conversation with the
drive's agent or with Claude over MCP proposes these same calls, one
for each thing you ask, and each takes effect only when you confirm
it.

## Curation's card

```text
#418  Intent proposed: the drive's page loads its stores in parallel
      4 signals, from 2 meetings and 1 note, over 6 days
      First: research · "the page waits on flume's store before boom's"
      [ Yes ]  [ Another kind ▾ ]  [ Split… ]  [ Drop ]
```

One card carries the intent and its first elaboration with its kind.
Your yes opens both. Split sends the signals you mark to a second
intent. A drop gives each signal a reason, so curation never proposes
them again unless new signals join them. An open intent holds at most
one elaboration waiting for your yes, and material that arrives
meanwhile joins that one.

## Which path it takes

```mermaid
flowchart LR
  open["intent open"] --> r["research<br/>an agent alone; ends itself"]
  open --> c["conversation<br/>with you; ends when you end it"]
  open --> p["prototype<br/>something to try; ends when you finish it"]
  open --> f["fundamentals<br/>what a system must always do"]
  r --> b["findings proposed in Boom"]
  c --> b
  p --> b
  f --> b
  b -->|"you accept, signed"| plan["planning takes the intent<br/>Bolt plan"]
  open -.->|"all its work done"| close["close, or keep open"]
```

Each kind is one of flume's kinds that takes an intent as its input.
The four come from the original Flywheel's elaboration types, and a
drive can add its own. Each ends with its findings proposed in Boom,
and its work is done when you accept them. Planning then proposes the
intent's bolts, one plan for each intent. One elaboration can cover
several intents, with one card and one session. When an intent's work
is all done, its card offers you its close; you close it, or keep it
open for more.

The kind on an elaboration comes from, in order: your own pick, by
`/elaborate <kind>` or on the card; the kind a finding names; and the
drive's default, research. Every intent waits on one that you can
change before your yes. A kind that no host of the drive runs is
refused, and the card stays with you.

```toml
# a drive's own kind, in its repository's flume declaration
[kinds.conversation]
input = "intent"        # flume's rule: each kind takes one input
label = "inception"     # its share of the drive's agents
# its last stage proposes the design and its records to Boom,
# and waits on your accept, which ends it
```

## What skips Inception

- **A rule's work** starts at once and shows in Operation.
- **A chore**, offered by an agent, sorted by curation or asked by
  you, joins its repository's chores and is merged with no plan.
- **A unit you put on a bolt** from a capture is approved by that act
  and joins the bolt.

## What needs your ruling

### 1. Which tool keeps the intent

The lineage and the cloud's roadmap say millpond records the proposed
intent, your yes, its route and its close, as events in its store. One
of the cloud's rules lists intents and elaborations among the cloud's
own planning objects, each with tables of its own.

**My proposal: millpond keeps the intent and its decisions.** Its
store already holds the signals that make an intent and each send to
flume. Each tool then records the acts on what it owns, with no
exception: millpond the intent, flume each elaboration as it runs,
Boom the findings and your accept, the cloud's planning the plans and
bolts. The cloud's rule changes to list bolts, units and bolt plans
alone. The cost is four events in millpond: answered, routed, closed
and split.

### 2. Who names the kind on curation's card

Nothing decided says whether curation may name a kind. Today the
order is your pick, a finding's, then the drive's default.

**My proposal: curation names the kind it judges fits from the
signals, between a finding's and the default.** A question asked in a
meeting reads as research; a reaction to a page you tried, as a
prototype; two people who disagree, as a conversation with you. You
still change it before your yes. The cost is one line of curation's
instructions and the card showing whose choice the kind was.

### 3. The research talk becomes the conversation kind

Today a research talk takes no intent and ends with a page in
blueprints, and the design agent writes its records afterwards.

**My proposal:** the talk becomes the conversation kind: it takes an
intent, and its last step proposes the design and its records to Boom,
where you accept them. The page stays as the place they came from.

### Settled by the written rules

flume's own plan kind writes a plan and then code from an intent, with
no plan that you approved. Since every change comes from a plan you
approved, a drive never offers it on an intent. This is mine to rule,
and it changes no record.

## What is built today

| Piece | Status |
|---|---|
| The inbox: captures, rules that start work, notes from Boom | Built in millpond |
| The Inception column, which draws only intents and holds none | Built in the cloud |
| A member's launch of a kind on a repository with words, with no intent | Built in the cloud |
| A stage that talks with you until you end it | Built in flume |
| The palette, curation, intents, their cards, kinds that take an intent | Decided; the cloud's roadmap plans them in its third and fourth waves |

## What the talk settled

Nothing yet.

## Where I read it, 2026-12-09

- The original Flywheel, agentplot/flywheel-next at `f2ce8e3`:
  `design/requirements.md` sections A.1 to A.6, A.15, A.20, A.21 and
  clauses 193 and 194; `definitions/intent.yaml`,
  `definitions/elaboration.yaml` and `definitions/elaboration-types/`;
  the book's `how/page-and-palette.md` and `how/the-loop.md`; the
  mockups' README and `rail-and-board.html`.
- The cloud's design input: `context/12-surfaces-full-spec.md`
  statements S12 to S19, S30, S31, S43 and S208;
  `context/06-keys-swipes-and-one-palette.md`; the design system's
  intent card.
- boomdrive-cloud main at `1fb623771`:
  `design/research/flywheel-next-ideas.md` sections 3, 4 and 6;
  `design/roadmap.md` waves 3 and 4; `design/domain-model.html`;
  `openspec/specs/drive-page`, `item-history`, `launch-asks` and
  `planning-launches`; `packages/ui/src/components/board.tsx`.
- Boom's store for the drive: the lineage; the drive's inbox on its
  page and in the console; `what-a-member-makes-is-approved-by-their-act`;
  `the-palette-is-the-one-place-to-type`;
  `one-command-palette-in-the-chats-grammar`;
  `a-channel-carries-the-card-and-text-outside-the-grammar-is-a-capture`;
  `words-the-control-plane-takes-are-offered-to-the-inbox`;
  `only-a-members-confirmed-write-changes-a-drive-through-a-conversation`;
  `a-conversation-proposes-one-call-on-one-resolved-item`;
  `no-method-takes-a-millpond-move-by-name`;
  `a-finding-or-chore-is-an-offer`;
  `a-curation-run-opens-no-intent-and-starts-no-work`;
  `a-drive-runs-one-curation-at-a-time`;
  `an-intent-has-at-most-one-elaboration-awaiting-approval`;
  `an-elaboration-over-several-intents-is-one-item`;
  `nothing-starts-on-a-kind-no-host-holds`;
  `inceptions-head-counts-the-inboxs-unmoved-signals`;
  `planning-objects-are-fixed-in-code`;
  `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans`;
  `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom`;
  `an-elaboration-ends-with-its-findings-in-boom`;
  `a-note-on-a-narrative-reopens-the-elaboration-that-made-it`;
  `drift-between-a-model-and-its-code-is-a-signal-to-millpond`;
  `a-version-timbers-gate-refuses-is-a-signal-to-millpond`;
  `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder`.
- millpond main at `31bd37b`: its store's events and
  `crates/millpond/src/notes.rs`. flume main at `f6ca901e2`: no kind
  declares its input yet. blueprints: `design/flume/requirements.md`
  clauses 22 and 228; `design/millpond/requirements.md` sections 1, 2
  and C.13.
