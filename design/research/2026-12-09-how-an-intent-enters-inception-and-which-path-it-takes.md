# How an intent enters Inception, and which path it takes

An intent is a state of the world you want: all pages load fast;
users complete checkout in under a minute; a self-service API with its
developer portal. It is the drive's direction: every agent that works
for an intent starts from it, and an agent unsure what its work is for
reads the intent again to decide. An intent is worked on through its
elaborations, which put decisions and rules in Boom; it is marked done
when it is good enough, and reopened when it slips or you come back to
it.

Work reaches a drive from many places: you, agents at work, Boom, the
drive's tools and people outside the drive. millpond routes all of it,
and only some of it becomes an intent. Three things make or feed an
intent: your own act, which opens one at once; curation, which
proposes one on a card for your yes; and new material about an intent,
which proposes that intent's next elaboration. Each elaboration runs
one kind, and the kind is the path. Every path ends with its findings
proposed in Boom, and planning turns the decisions and rules you
accept into bolts, one repository at a time.

Boom keeps intents, which you lean towards and have not settled. Each step below says whether it is
**built**, **decided** (an accepted rule or record, or the cloud's
roadmap, with nothing built), or **my proposal**. The last section
says where each was read.

## Where work comes from

```mermaid
flowchart LR
  you["You<br/>palette · conversation · channel"]
  agent["Agents at work<br/>findings"]
  boom["Boom<br/>notes · drift"]
  tools["The drive's tools<br/>releases · meetings · deploys ·<br/>publishes · pull requests · files"]
  outside["People outside the drive"]

  you -->|"your act"| open["intent active<br/>Inception"]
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
| You, in the palette, words marked as the first idea of a thread | a capture and an intent, active at once | Decided, not built |
| You, in the palette, plain words | a capture in the inbox, for curation | Decided, not built |
| You, on a capture: make an intent, or attach it to an intent | an intent active at once, or new material on that intent | Decided, not built |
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
signal: into an intent it proposes, onto an intent, onto a chore,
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
   words + the toggle    a capture, and an intent active at once
   /elaborate <kind>     an elaboration over the intents in progress you pick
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
      First: research, chosen by curation
             "the page waits on flume's store before boom's"
      [ Yes ]  [ Another kind ▾ ]  [ Split… ]  [ Drop ]
```

One card carries the intent and its first elaboration with its kind.
Your yes opens both. Split sends the signals you mark to a second
intent. A drop gives each signal a reason, so curation never proposes
them again unless new signals join them. An intent in progress holds at most
one elaboration waiting for your yes, and material that arrives
meanwhile joins that one.

## Which path it takes

```mermaid
flowchart LR
  open["intent active"] --> r["research<br/>reads widely: the web,<br/>the drive's own context"]
  open --> c["conversation<br/>with you; ends when you end it"]
  open --> p["prototype<br/>something to try; ends when you finish it"]
  open --> f["fundamentals<br/>what a system must always do"]
  r --> b["findings proposed in Boom"]
  c --> b
  p --> b
  f --> b
  b -->|"you accept, signed"| plan["planning, for each<br/>repository it binds<br/>Bolt plan"]
```

Each kind is one of flume's kinds that takes an intent as its input.
The four come from the original Flywheel's elaboration types, and a
drive can add its own. Each kind's stages are its own, defined by its
state machine. Each ends with its findings proposed in Boom, and its
work is done when you accept them. Planning then turns those
decisions into bolts for each repository they bind. One elaboration can cover several
intents, with one card and one session.

The kind on an elaboration comes from, first to last: your own pick,
by `/elaborate <kind>` or on the card; the kind a finding names;
curation's choice from the signals; and the drive's default, research.
Curation reads a question asked in a meeting as research, a reaction to
a page you tried as a prototype, and two people who disagree as a
conversation with you. The card says whose choice the kind was, and
you change it before your yes. A kind that no host of the drive runs
is refused, and the card stays with you.

## What an intent is

| An intent | What it reads like |
|---|---|
| All pages load fast | a quality that must keep holding |
| Users complete checkout in under a minute | an outcome people see |
| A self-service API with its developer portal | a capability to build, over many bolts |

All three state where the drive should be, and none lists the work to
get there. The work comes from elaborations, which find the decisions
and rules the intent needs, and from planning, which turns those into
bolts. A rule is different: something every change must keep true,
checked at every merge. An intent's elaboration often proposes rules;
the research on fast pages proposes a time budget each page keeps, and
once you accept it, every later change is held to it.

An intent's progress is its Boom material: the elaborations it has
had, the decisions and rules they led to, and whether each holds in
the repositories it binds. Nothing measures an intent apart from that.

## How an intent lives

```mermaid
stateDiagram-v2
  direction LR
  [*] --> Proposed: curation
  [*] --> InProgress: your own act
  Proposed --> InProgress: yes
  Proposed --> [*]: drop, or split in two
  InProgress --> Done: mark done
  Done --> InProgress: reopen
  InProgress --> Canceled: cancel
  InProgress: In progress
```

An intent **in progress** gets work: curation attaches what arrives
for it, its next elaboration is proposed, and planning plans the
decisions and rules it led to. A **done** intent is good enough,
whether or not all its work happened; it gets no new work, and its
decisions and rules still bind every change. A **canceled** intent is
no longer wanted, and leaves every view.

A done intent has **slipped** when a decision or rule it led to no
longer holds in a repository: a page grows slow, and a card asks
whether to reopen "all pages load fast".

## Inception and an intent's drawer

The mockup in
[2026-12-09-how-an-intent-enters-inception.html](2026-12-09-how-an-intent-enters-inception.html),
in the cloud's design system, draws each intent in Inception as a line
with its elaborations along it, the form the original Flywheel and the
cloud's rules already fix. Each elaboration says what it put in Boom,
and the intent carries a small pill for each repository its decisions
bind: filled where all of them hold, dashed where some do not yet.

Opening an intent opens its drawer:

- **Where it came from:** its signals as quotes, or your words if you
  opened it.
- **Its elaborations,** in order, each with its Boom material: the
  narrative, and each decision and rule with the repositories it binds.
  Accepted material reads plain; a proposal waiting on you is marked,
  with its notes.
- **The round on what waits:** Accept, Send back or Drop, each signed,
  answered in the drawer, within the intent it belongs to. The rail
  carries the same proposal as one card with no number.
- **Its answers:** start another elaboration, mark it done, or cancel
  it.
- **Each elaboration opens** in the same drawer, with its proposal, its
  artifacts and its terminal.

## An elaboration's terminal and its artifacts

An elaboration opens from its intent's drawer with three tabs: its
proposal in Boom, its artifacts with your notes on them, and its
terminal. The mockup draws all three.

- **The terminal** is relayed from the host the elaboration runs on,
  encrypted end to end, and opens only for a member whose role carries
  the terminal's own permission. You watch by default; typing needs that
  permission. Decided in the cloud's accepted rules; flume's relay is
  built, and the cloud's page for it is not.
- **The artifacts** are what the elaboration made beside its proposal:
  a research page, a mockup, a running prototype. Boom's accepted rule
  links each decision to the artifacts it came from. My proposal: the
  artifacts a proposal names are kept in Boom as files named by their
  fingerprint, as a narrative's images already are, so they outlive
  the elaboration's place and reach every copy of the drive. A running
  prototype is recorded by the branch and revision that bring it up,
  as flume's rule on what a stage makes already says (decided): while
  its place runs, it is the place's own server; after, it is a preview
  the merge queue brings up at that revision.

### Three ways to look at an artifact

| Way | For | How it works | Status |
|---|---|---|---|
| Read | a research page or a narrative | Boom draws it, and your note marks the words you select | Built in Boom, for a narrative |
| Preview | a mockup or a page in HTML, an image | the page is drawn as it is, in a frame of its own, and your note pins to a spot on it | Built in crit and plannotator, on the host |
| Live | a prototype that runs | a proxy in front of the running app adds a small script to each page, so you click through the app and pin a note on the page you are on | Built in crit and plannotator, for an app on the same computer |

How crit's live view works, read in its source: the app loads in a
frame through crit's proxy. On each page the proxy removes the headers
that forbid a frame, and adds its script before the page's end. The
script tells crit's page it is ready, and only then can you pin. A pin
is kept by the element's path in the page, with its role, its name and
the part of the page it sits in, to find the element again when the
path no longer matches. plannotator does the same, and keeps with each
pin the element's path, its visible text and the page's route. Both
are open source under the MIT license.

### Where the notes go

Boom already takes your notes on a paragraph of any decision or
narrative, and your round carries them back to the elaboration that
wrote it. An artifact's notes need the same round, from a preview and
from a live app.

| | Crit or plannotator on the host, relayed | Our own viewer in the cloud's page, from their open-source parts, notes in Boom | A third-party service |
|---|---|---|---|
| Preview and live | both | both, from their parts | preview; live only for an app open to the internet |
| Where notes are kept | their files on the host | Boom, beside the notes on decisions | the vendor's |
| Your round carries them back | through a bridge into Boom | already: they are Boom's notes | through a bridge |
| From a phone, or the cloud | through a relay of their server; crit has no sign-in of its own | yes, behind the cloud's sign-in | yes |
| Cost | a bridge, a server for each review, and two stores of notes | the viewer; the host's relay carries a running app's pages as it carries a terminal | the drive's work leaves for a vendor, and an account for each member |

**My proposal: our own viewer, from their open-source parts, with
notes in Boom.**

- **One viewer, three ways.** The intent's drawer reads, previews and
  runs live, as the mockup shows. Its frame, its script and its
  anchoring come from crit's or plannotator's code, by your ruling of
  2026-12-07 that an open-source library does the work where one does.
- **Live through the host.** The host's relay carries a running
  prototype's pages to the viewer, encrypted as it carries a terminal,
  and adds the script on the way. The prototype's page comes from an
  address of its own, never the cloud's, so its scripts cannot read
  your session, and no cookie of yours reaches it.
- **One round.** A note is Boom's, whichever way you looked, so Send
  back carries a mockup's notes, a live page's notes and a decision's
  notes together.
- **A note finds its spot again.** It keeps what it marks: the words
  with the words around them, as the W3C's annotation model does, or
  the element's path, role and text. It keeps the version it was made
  on: the artifact's fingerprint, or the prototype's revision and the
  page's route.
- **Crit and plannotator stay tools on the host,** for a person who
  reviews alone, and Crit for a change's code.

## Elaborations at once, and what each sees

An elaboration's Boom material arrives as one proposal: a narrative
and the decisions and rules it includes, waiting on your round. Two
elaborations proposing at once, on one intent or on two, raise two
questions: how many run at once, and what each reads from Boom.

**What each one reads.** Boom's accepted rule already answers most of
it: every agent works from accepted versions alone, and a proposed
version shows, marked, only where you judge it.

| What is in Boom | The elaboration that proposed it | Another elaboration of the same intent | An elaboration of another intent |
|---|---|---|---|
| Accepted decisions and rules | reads them | reads them | reads them |
| Its own proposal, and your notes on it | reads them, to answer your notes | does not read them | does not read them |
| What you rejected, with its reason | reads it | reads it, so it never proposes it again | does not read it |

One accepted rule of the cloud's gives an elaboration "the records
that earlier elaborations proposed" for its intent. Read with the
first rule, that is their accepted and rejected versions, never one
still waiting on you.

**How many run at once.** Today's rules allow one elaboration waiting
for your yes on each intent, and several running. Three ways to bound
them:

| | One elaboration of an intent runs at a time | Several run; one proposal of an intent waits on you at a time | No bound |
|---|---|---|---|
| Research beside a running prototype | no: the prototype holds the intent until you finish it | yes | yes |
| Two proposals about one subject at once | never | never: the second proposes once you answer the first, from what you accepted | yes, each blind to the other |
| What you read | one proposal at a time | one proposal at a time | several, which may disagree |

**My proposal: several run, and one proposal of an intent waits on you
at a time.** Reading and building a prototype harm nothing while they
run; two proposals about one subject are what disagree. The second
elaboration proposes only once you answer the first, and it then
proposes from what you accepted. The mockup's checkout intent shows it:
its prototype runs beside the conversation, and proposes after your
answer.

**Across intents.** Proposals of two intents wait on you at once. When
you accept one, a proposal of the other may rest on a version you just
replaced. Boom already marks such a link out of date. My proposal: the
elaboration that wrote it is told at once, as your note reaches the
work it is on, and proposes again from the newer version, so you never
accept a proposal that rests on something you have since changed.

```mermaid
sequenceDiagram
  participant A as Elaboration of intent A
  participant B as Elaboration of intent B
  participant Boom
  participant You
  A->>Boom: proposes a new version of a decision
  B->>Boom: proposes a rule that rests on that decision as it was
  You->>Boom: accept A's proposal, signed
  Boom-->>B: the decision your rule rests on has a newer version
  B->>Boom: proposes the rule again, on the newer version
  You->>Boom: accept B's proposal, signed
```

## How planning turns intents into work

An intent never names a unit. Its elaborations lead to decisions and
rules that you accept in Boom; Boom judges each of them in every
repository it binds; and planning plans each repository from what does
not hold there yet. So one intent reaches units in several
repositories, and one unit can serve several intents.

```mermaid
flowchart LR
  i1["intent: checkout<br/>under a minute"] --> d1["its decisions<br/>and rules"]
  i2["intent: a self-service API"] --> d2["its decisions<br/>and rules"]
  d1 --> j["Boom judges each one<br/>in each repository it binds"]
  d2 --> j
  j --> b1["shop-web:<br/>what does not hold yet"]
  j --> b2["portal:<br/>what does not hold yet"]
  b1 --> p1["planning:<br/>shop-web's bolt plan"]
  b2 --> p2["planning:<br/>portal's bolt plan"]
  p1 -->|"you approve, signed"| c["bolts in Construction"]
  p2 -->|"you approve, signed"| c
  c -->|"merged, judged again"| j
```

| Step | Who does it | Status |
|---|---|---|
| Finds the decisions and rules an intent needs | its elaborations; you accept each one in Boom | Decided; Boom's accept built |
| Says which repositories a decision binds | Boom, from where its subject lives | Decided in Boom's design, not built |
| Judges whether each one holds in each repository, after each merge | Boom's judge, on a host | Decided in Boom's design, not built |
| Lists, for each repository, what does not hold yet | Boom, from its judgments | Decided in Boom's design, not built |
| Names the units and groups them into bolts | planning, an agent's run for one repository, when that list changes | Decided in the cloud's rules, not built |
| Approves a bolt plan | you, signed; Boom records each decision the plan covers | Built in Boom |
| Builds each unit, which names the decisions it makes hold | construction, in flume | Built |

An intent's status steers planning. Planning plans the decisions of
intents in progress. A decision whose intents are all done or canceled
stays on its repository's list, unplanned. A decision that
held and no longer does is planned whatever its intent's status, and
for a done intent it also raises the reopen card. A decision that came
from no intent, such as an imported record, is planned when it does
not hold. That last paragraph is my proposal.

One accepted decision disagrees: a plan takes one intent, and a bolt
batches units of several plans (your choice of 2026-11-23). The cloud's
rules already plan one repository at a time from what does not hold
there, and Boom's design has planning read only that list.

**My proposal: planning plans each repository, never each intent.**
Two intents' decisions in one repository are planned together, in one
bolt plan, where their units can share or order work. A decision that
slipped, or one that came from no intent, is planned the same way.
Each unit still reaches its intents, through the decisions it names.
The cost is replacing that decision, and the lineage's step where
planning takes the intent.

## Context in layers, and work in flight

Boom is where every session's context comes from, so the order Boom
and flume give it in decides what a model provider's prompt cache can
share. A cache shares only the start of a prompt that is alike byte
for byte, and only within one account. So the most stable layers come
first, and sessions of different kinds share every layer they have in
common.

```mermaid
flowchart TB
  d["the drive: rules and terms of the whole system"] --> r["the repository: its rules, its part of the map"]
  r --> i["the intent: its words, its signals, its accepted decisions"]
  i --> k["the kind: research, conversation, construction, planning"]
  k --> w["this piece of work: the unit, the packet, the question"]
```

| Layer | Shared by | Changes when | Status |
|---|---|---|---|
| The drive | every session of the drive | a rule of the whole system is accepted | My proposal; Boom's session start gives a repository's rules today |
| The repository | every session in the repository | one of its rules is accepted | Built: Boom's session start gives the repository's rules in full, and the others by name |
| The intent | every session that serves the intent, of any kind | the intent gets a new version, or a decision under it is accepted | Built in flume: the intent's words come before the kind's instructions, and an intent's agents keep to one account |
| The kind | every session of the kind, under that intent | the kind gets a new version | Built in flume |
| The piece of work | nothing | every session | Built in flume: what differs comes last |

What changes during a session is added at its end, never written into
a layer above, so the session keeps its cached start.

### Cheaper models first

Boom's design research of 2026-11-15 puts code first and models in a
ladder, cheapest first:

```mermaid
flowchart LR
  c["code walks the graph:<br/>what a change touches"] --> s["a cheap model, one small packet<br/>for each thing touched:<br/>keep, amend, split or cancel"]
  s -->|"answers that clash, or cross<br/>a context's boundary"| b["a larger model,<br/>more thinking"]
  s -->|"keep or amend"| done["applied as a record"]
  b --> you["you, where a plan changes"]
```

- **The graph.** Boom's records hold their links as data: what each
  decision replaces, depends on, constrains, and what implements it,
  each link naming the version it meant. The graph is built from those
  links, and a link behind its target's newest version is out of date.
- **The walk.** A changed decision is walked, by code alone, to every
  bolt and unit whose link names it, proposed or running.
- **The packet.** For each thing touched, a cheap model gets the stable
  layers, the change with its difference from the version the work
  started from, the work it touches with its one-hop neighbours as
  one-line entries, and one question: keep, amend, split or cancel.
  Long designs come as pointers it fetches only when it must.
- **The escalation.** Only answers that clash, or a change across
  contexts, go to a larger model.

Boom's check runs the same ladder today, in its design: scope first,
then rules a program reads, then prose that a model reviews, each with
its model named and pinned (decided in Boom's interview, not built).

### Amendments to work in flight

When you accept an elaboration's proposal, construction already
running can rest on the version it replaced. The walk finds each unit
whose link names that version, and the ladder decides what becomes of
it:

```mermaid
sequenceDiagram
  participant You
  participant Boom
  participant Walk as code and a cheap model
  participant Unit as a running unit's agent
  You->>Boom: accept the elaboration's proposal, signed
  Boom->>Walk: this decision has a newer version
  Walk->>Walk: find each unit that names the older one, and ask keep, amend, split or cancel
  Walk->>Unit: amend: the newer version, its difference, what to change
  Unit->>Unit: carries on, with the amendment at the end of its session
  Walk->>You: split or cancel: a card, since the plan changes
```

The amendment is a record kept with the unit, and reaches its agent as
a message at the end of its session, so its cached start stays. A unit
not yet started takes the newer version when it starts, with no
message. A merged unit's change shows on its bolt.

| Piece | Status |
|---|---|
| Links that name the version they meant | Decided in Boom's accepted rules |
| The graph, the walk and out-of-date links | Proposed in Boom's research; Boom shows a link out of date today |
| Packets for a cheap model, and the escalation | Proposed in Boom's research |
| A running bolt takes an amendment record, never an edit in flight | Leaning in Boom's research |
| A changed decision reaching work by how far the work got | Decided in the original Flywheel |
| The amendment as a message at the end of the session | My proposal |

### For Boom

None of the graph, the reconciliation or the ladder is yet in Boom's
store as decisions and rules. Their sources are in Boom's repository:
`interview.md`, the check and the reconciliation across repositories;
`design/research/2026-11-15-planning-and-boom-storage/`, the planning
pipeline, the decision graph and the agent context packets; and its
site's pages on verdicts and the backlog. To propose into Boom:

1. The graph: links as data, each naming its target's version; the
   graph built from them; out of date as a link behind its target.
2. The reconciliation: one judgment for each decision in each
   repository it binds, at the repository's head after each merge; a
   judgment that holds until the decision moves, its evidence leaves,
   or it is challenged; the list of what does not hold, which planning
   reads.
3. The ladder: code finds, a cheap model answers one packet, a larger
   model takes what clashes, you take what changes a plan.
4. The context layers, in the order above, shared across kinds.
5. Amendments to work in flight, by the walk and the ladder.

## What an intent must do

Boom's decisions and rules drive work: you accept each one with your
key, every agent gets the ones that bind its repository, a change to
one makes planning due, and each merge is judged against them. An
intent drives work the same way.

1. **Your yes is signed and kept.** Your own act is your yes; curation's
   card waits on it.
2. **Every agent that works for an intent starts from it,** with its
   words and its signals, and can ask for it again, with
   what has been decided under it, whenever it is unsure what its work
   is for. flume's rule already puts the intent's words in each agent's
   standing prompt (decided, not built).
3. **It has versions.** Its words can be sharpened. Work in
   flight keeps the version it started with, and new work takes the
   newest.
4. **Everything done for it names it by version:** each elaboration and
   each decision it led to, and through them each unit, merge and
   deploy. Any of them walks back to the intent it served.
5. **A new version makes its elaborations due again,** as a changed
   decision makes planning due.
6. **It bounds what an agent offers.** A finding inside the intent's
   subject feeds the intent; one outside it goes to the inbox.
7. **Only your act ends it:** you mark it done, reopen it or cancel
   it, and it never ends on its own.

## Where intents live

Boom keeps an intent: what it says, its versions and your acts on
it. Boom already accepts with your key,
serves agents at their start and when they ask, and keeps versions,
and its design judges each decision in each repository after a merge;
those are what an intent needs. millpond routes what comes in, and
flume runs each elaboration with the intent carried in whole; neither
keeps intents.

Proposing an intent's next elaboration and holding it for your yes is
work, which Boom by its own record never coordinates. **My proposal:**
that is the cloud's planning, which already records each launch a
drive asks for; an elaboration waiting on your yes is a launch waiting
on it. Inception draws each intent from Boom and its elaborations from
planning, as a unit's history draws from several tools today.

The cost:

- Boom: the intent as a record of its own, with its own view apart
  from the hundreds of decisions and rules; the acts mark done, reopen
  and cancel; each decision and rule naming the intent it came from;
  and the intent a session serves, in its hook's layers.
- Planning: the next elaboration of an intent in progress, proposed and held as
  a launch.
- The accepted decision that renamed millpond's item an intent is
  replaced; the lineage's intent steps move from millpond to Boom.

## Ideas from the earlier mockups

The cloud's design input (`source/rail-and-board.html` and the eleven
pages of `source/board-with-the-tools/`, 2026-11-01) holds these about
intents and elaborations that this page had not drawn:

| Idea | Where | Status |
|---|---|---|
| An elaboration's proposal reads as a change: what it adds, what it gives a new version, what it withdraws, each opened in full | the intent's artifact view, rail-and-board | Not carried; it fits the drawer's Boom material |
| What waits in Inception feeds construction: the gauge counts intents and elaborations waiting on you as feed, in days of work they add | the instrument, rail-and-board | Decided in the cloud's rules, not built |
| A running agent is told when a decision it works under moves | Boom's ideas, `6-boom.html` | An idea; this page's proposal for proposals across intents is the same mechanism |
| A construction agent's proposals to Boom fold by unit or by bolt, since a construction launch is no elaboration | open question 11, `NOTES.md` | Open |
| A done intent and a finished elaboration stay in Inception, greyed, until they leave after a set window | rail-and-board | Decided in the cloud's rules, not built |
| Each intent that one elaboration covers carries that elaboration's marker, and proposes none of its own meanwhile | rail-and-board | Decided in the cloud's rules, not built |
| A proposal is reviewed as a document, with notes in place; Accept, Send back with the notes, or Drop | `11-review.html` | Decided as Boom's round |

## What skips Inception

- **A rule's work** starts at once and shows in Operation.
- **A chore**, offered by an agent, sorted by curation or asked by
  you, joins its repository's chores and is merged with no plan.
- **A unit you put on a bolt** from a capture is approved by that act
  and joins the bolt.

## What carries over from sounding

sounding was designed as the tool that ran elaborations, one question
at a time. It is one of flume's kinds now, with no tool of its own. Its
design still holds these:

| From sounding | Where it goes |
|---|---|
| The session reads beyond its inputs: other repositories, documentation, the web | research's prompting |
| A sounding is based on earlier ones, and starts from their whole record | an elaboration starts from its intent's earlier findings, which the cloud's rule for a launch's words already lists |
| Three ways out: a conclusion, an offer of something found beyond the question, a question only you answer | findings proposed to Boom; a capture in the inbox; a card |
| Go on: another round in the same place, your notes joining its question | your notes in Boom reopen the elaboration that made the design (decided) |
| A conclusion never becomes a signal; an accepted one settles later signals on its subject | curation answers a later signal by naming the accepted decision |
| A standing sounding starts a round when a signal on its subject lands | an intent in progress proposes its next elaboration when new material reaches it |
| Prototype code never merges from its branch | a prototype's findings reach main only through a plan you approve |

What goes: sounding's own command line, its record kept beside each
repository, its `sounding/<name>` branches, and its conclusion as
millpond's record of an item.

## What is built today

| Piece | Status |
|---|---|
| The inbox: captures, rules that start work, notes from Boom | Built in millpond |
| The Inception column, which draws only intents and holds none | Built in the cloud |
| A member's launch of a kind on a repository with words, with no intent | Built in the cloud |
| A stage that talks with you until you end it | Built in flume |
| The palette, curation, intents, their cards, kinds that take an intent | Decided; the cloud's roadmap plans them in its third and fourth waves |

## What the talk settled

| Settled | Who settled it |
|---|---|
| Curation may choose the first elaboration's kind on its card, after your pick and a finding's, before the drive's default. | The person, 2026-12-09: "I agree with curation being able to pick a kind." |
| Research is an elaboration kind, and its prompting sends its agent to read widely on the web and in the drive's context. | The person, 2026-12-09: "It's research and I think it's meant to be a type of elaboration", and "the idea was that we might actually have additional prompting that has the agent go do a lot of web and context research". |
| Intents drive work as Boom's decisions and rules do, and an agent unsure of its direction aligns by its intent. | The person, 2026-12-09: "We want them driving the functionality the same way claims from Boom drive functionality. We want agents to be able to help align themselves when they're confused by using the intent as the direction." |
| An intent's states are named in plain software words. | The person, 2026-12-09: "Rest, wake, and retire are jargony and not software development terms." |
| Inception draws each intent as a line with its elaborations along it, close to the original mockups, with each elaboration's Boom material on it and no larger. The goal and status-list forms are dropped. | The person, 2026-12-09: "What if we combine A and D a little bit? I think we can eliminate B and C", and "I do think the threaded design is a good close fit to our original mockups. If we could combine that with where we've gone with the other material in Boom, I don't want it all blown out the way you have it big on option D." |
| Intents are not tracked by measured goals or a status that runs in a line. | The person, 2026-12-09: "we're not really tracking status with intents like that in a linear way. I don't really want to make it more complex by trying to measure goals like that." |
| An intent's drawer shows its elaborations and the Boom material each made, reviewed within the intent. | The person, 2026-12-09: "Part of mocking this up is mocking up what the drawer looks like and being able to see an intent. An intent is going to be made up of one or more elaborations", and "We should be able to review that Boom material within the scope of the intent, I think." |
| Running construction agents take amendments from elaborations that change work in flight. | The person, 2026-12-09: "we're going to have running agents for construction that have to get amendments based on fast-changing elaborations that adjust work in flight. That's for sure" |
| Boom's design of the graph, of reconciling decisions against repositories, and of cheaper models first with a fall back to larger ones, is carried into Boom, so planning can use it. | The person, 2026-12-09: "I really wish we would find that Boom context for: building the graph; doing the claim reconciliation against repos; the stacking and layering of cheaper LLMs to do the evaluation, with a fallback to more expensive LLMs. That way we could really optimize how the planning process worked. I'd love to get all of that captured into Boom" |
| Leaning, not settled: notes on an elaboration's artifacts are a feature of our own rather than an existing tool's or a third party's. | The person, 2026-12-09: "I'm leaning towards building my own" |
| Notes on artifacts are weighed with how an artifact is seen: a preview of a page as it is, and a live view of a running app. | The person, 2026-12-09: "what Crit and [plannotator] do goes beyond just notes. Crit has preview mode for HTML artifacts. It also has a live mode for running dev servers and capturing feedback against your pages" |
| An elaboration's terminal opens from the mockup's elaboration view. | The person, 2026-12-09: "it would be nice to see in the mockup what it looks like when we can open the terminals of the elaboration sessions." |
| Leaning, not settled: Boom keeps an intent's direction. | The person, 2026-12-09: "I am leaning towards Boom being the direction for intents". |
| An intent can drive units in several repositories, and work reaches an intent only through what it led to. | The person, 2026-12-09: "Theoretically Intents could drive multiple units in different repos, I think. The relationship between work and Intents isn't direct as far as I'm thinking about it." |
| millpond routes what comes in, and not all of it is an intent. Neither millpond nor flume keeps intents; whether Boom or the cloud's planning does is open. | The person, 2026-12-09: "We don't know what tool intents go in yet", "They're definitely not [flume]", and "I see millpond as being a router with lots and lots of stuff coming through it. Not everything that comes through it necessarily is an intent. I wonder if that has me leaning towards Boom or cloud planning." |
| An intent outlives its work: it can be good enough in production and set aside, come back to later, or wholly done. | The person, 2026-12-09: "Intents don't go away but they will also get worked on. It could be 80% done, deployed to production, and good enough. We don't necessarily want to see it or we might want to come back to it later. Others might be completely done." |
| Each kind's stages are its own, set by its state machine, and are tuned later. This talk designs how intents connect the tools. | The person, 2026-12-09: "The whole point is that we can define different kinds of stages with the state machine", and "I'm more focused on the outer parts of the system that connect to the different tools". |
| A drive never offers flume's own plan kind on an intent, since it writes code from no plan you approved. | Boom's accepted rule `every-change-comes-from-an-approved-plan`. |
| Everything on this page goes into Boom, each open point as a decision with the recommendation above, to accept with one signature. The planning part goes in as this page has it. | The person, 2026-12-10, through boomdrive-design: "I think for the most part everything in there is good." Of the planning part: "close enough for now". |

## What is proposed in Boom

Proposed on 2026-12-10, in the drive's store, each with this page as
its origin. The person accepted all six narratives the same day, in one
signature, with each claim they include.

| Narrative | Level | The claims it includes, new or in a new version |
|---|---|---|
| `how-an-intent-enters-inception-and-which-path-it-takes` | the whole system | `an-intent-is-a-state-of-the-world-that-directs-the-drives-work`, `boom-keeps-each-intent`, `an-agent-that-works-for-an-intent-starts-from-it-and-asks-for-it-again`, `an-intent-has-versions-and-work-keeps-the-version-it-started-with`, `everything-done-for-an-intent-names-it-by-version`, `an-intent-is-proposed-in-progress-done-or-canceled`, `a-done-intent-slips-when-a-claim-it-led-to-no-longer-holds`, `an-intents-progress-is-its-boom-material`, `one-proposal-of-an-intent-waits-on-a-person-at-a-time`, `an-elaboration-reads-accepted-and-rejected-versions-and-its-own-proposal`, `a-proposal-that-rests-on-a-replaced-version-is-proposed-again`, `planning-plans-each-repository-from-what-does-not-hold-there` (it replaces `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans`), `an-intents-state-steers-what-planning-plans`, `a-sessions-context-comes-in-layers-from-the-drive-to-the-piece-of-work`, `code-finds-a-cheap-model-answers-and-a-larger-model-takes-what-clashes`, `a-changed-claim-reaches-work-in-flight-as-an-amendment` |
| `the-lineage`, a new version | the whole system | Boom records an intent's answer, the cloud's planning its elaboration's launch, and planning plans one repository |
| `how-boom-keeps-intents-judges-each-repository-and-keeps-artifacts` | boom | `an-intent-is-a-record-of-booms-own`, `a-claims-links-form-a-graph-and-a-link-behind-its-targets-newest-version-is-out-of-date`, `boom-judges-each-claim-in-each-repository-it-binds-after-each-merge`, `a-claim-links-to-its-origin` (a new version), `a-note-can-mark-a-spot-on-an-artifact-that-a-claims-version-came-from` |
| `inception-and-an-intents-drawer` | boomdrive-cloud | `the-clouds-planning-holds-an-intents-next-elaboration-as-a-launch`, `an-intents-thread-shows-its-boom-material-and-its-repositories`, `an-intents-drawer-holds-its-elaborations-and-the-round-on-what-waits`, `the-drawer-reads-previews-and-runs-an-artifact-live-with-notes-in-boom`, `a-drive-starts-with-four-elaboration-kinds-and-research-is-its-default`, and new versions of `nothing-starts-on-a-kind-no-host-holds`, `a-launch-reads-only-its-brief` and `planning-objects-are-fixed-in-code` |
| `what-millpond-routes-and-which-of-it-is-an-intent` | millpond | new versions of `millpond-calls-the-work-curation-proposes-an-intent` and of the terms `intent` and `attach` |
| `how-an-amendment-reaches-a-running-agent` | flume | `an-amendment-reaches-a-running-agent-as-a-message-at-the-end-of-its-session` |

## Where I read it, 2026-12-09

- The original Flywheel, agentplot/flywheel-next at `f2ce8e3`:
  `design/requirements.md` sections A.1 to A.6, A.15, A.20, A.21 and
  clauses 193 and 194; `definitions/intent.yaml`,
  `definitions/elaboration.yaml` and `definitions/elaboration-types/`;
  the book's `how/page-and-palette.md` and `how/the-loop.md`; the
  mockups' README and `rail-and-board.html`.
- sounding at `88fd018` (its README), and its book here,
  `books/sounding/src/`: the index, the question, deciding, the setups
  and the open questions. The capture design, `design/capture/design.md`:
  what each tool owns, the flow, items, and sounding's section. crew's
  rejected record 0019, an elaboration working one question.
- Boom at `c2e8baa3`: `interview.md`, its check and its reconciliation
  across repositories; `design/research/2026-11-15-planning-and-boom-storage/`,
  the planning pipeline, the decision graph and its open questions;
  the site's `how-its-used.mdx` on verdicts and the backlog; and its
  command line, which has no judge, reconcile or backlog command yet,
  and its hook's session start. The agent context packets of the same
  research. flume's narrative on its prompts.
  The strategy repository's notes on Boom's claims and reconciliation
  and its domain model.
- crit 0.23.3's source: `docs/live-mode.md` and
  `web/agent-anchor-utils.js`. plannotator 0.28.67's source: its
  README on HTML artifacts and live sites, and
  `docs/agent-guides/environment.md` on what a pin keeps. flume's
  requirements, clause 129, on what a stage makes.
- The cloud's design input: `source/rail-and-board.html`, and
  `source/board-with-the-tools/` with its `NOTES.md`;
  `context/12-surfaces-full-spec.md`
  statements S12 to S19, S30, S31, S43 and S208;
  `context/06-keys-swipes-and-one-palette.md`; the design system's
  intent card.
- boomdrive-cloud main at `1fb623771`:
  `design/research/flywheel-next-ideas.md` sections 3, 4 and 6;
  `design/roadmap.md` waves 3 and 4; `design/domain-model.html`;
  `openspec/specs/drive-page`, `item-history`, `launch-asks` and
  `planning-launches`; `packages/ui/src/components/board.tsx`.
- Boom's store for the drive: the lineage; the drive's inbox on its
  page and in the console; a proposal's round; `millpond-calls-the-work-curation-proposes-an-intent`;
  `boom-is-a-claims-engine-that-coordinates-no-work`;
  `only-an-accepted-version-binds-work`;
  `what-a-member-makes-is-approved-by-their-act`;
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
  `a-launch-reads-only-its-brief`;
  `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans`;
  `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom`;
  `an-elaboration-ends-with-its-findings-in-boom`;
  `a-note-on-a-narrative-reopens-the-elaboration-that-made-it`;
  `drift-between-a-model-and-its-code-is-a-signal-to-millpond`;
  `a-version-timbers-gate-refuses-is-a-signal-to-millpond`;
  `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder`;
  `every-change-comes-from-an-approved-plan`;
  `a-planning-launch-reads-the-drive-only-through-its-brief`;
  `the-planned-fingerprint-moves-only-with-a-planning-result`.
- millpond main at `31bd37b`: its store's events and
  `crates/millpond/src/notes.rs`. flume main at `f6ca901e2`: no kind
  declares its input yet. blueprints: `design/flume/requirements.md`
  clauses 22 and 228; `design/millpond/requirements.md` sections 1, 2
  and C.13.
