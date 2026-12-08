# Where a bolt came from

Click any unit in a bolt on the board, and its **History** opens beside
the board: its lineage, from its signals to its promotion, oldest at the
top, the unit lit where it sits. A thin line joins the rows. Each row
names its step by the domain's word, with its time on one small line
over its text, and the whole row opens that item's own history. A
promotion under Operation walks back through its bolt's landing to every
unit and chore in the bolt, each on a branch that opens in place. A row
that a member signed with their key carries a **Verified** tag with
whose key it was. A row that needs a look says why, in amber. Every
other row stays plain, and a line at the top of the history says the
page checked every link itself.

The mockups are in
[2026-12-07-where-a-bolt-came-from.html](2026-12-07-where-a-bolt-came-from.html),
in the cloud's design system, with a switch between the design and what
the same items hold today.

## A unit's history

```mermaid
flowchart TB
  signal["Signal"] --> intent["Intent"]
  intent --> elaboration["Elaboration"]
  elaboration --> origin["Origin"]
  origin --> decision["Decision<br/>Verified"]
  decision --> approval["Approval<br/>Verified"]
  approval --> unit["Unit"]
  unit --> landing["Landing"]
  landing --> version["Version"]
  version --> promotion["Promotion"]
  classDef here fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class unit here
```

Each row is named by the lineage's word for its step: Signal, Intent,
Elaboration, Origin, Decision, Approval, Unit or Chore, Landing,
Version, Promotion. A unit's row shows its build, check and merge
steps. A decision opened from a unit's history shows its own chain: its
signals, intent, elaboration and origin above it, and below it the
approvals that cover it, the units that build it, and their landings,
versions and promotions. A decision that cites another decision is no
step of the chain, so the history leaves that out.

A Signal row opens its capture at that signal. The capture's raw
material stays on the host that holds it, and the row says which host.
A row's name and version, or a file and its commit, is something you
copy, never a link.

## A promotion's history

```mermaid
flowchart TB
  s1["Signal"] --> i1["Intent"] --> d1["Decision"] --> a1["Approval"] --> u1["Unit"]
  s2["Signal"] --> i2["Intent"] --> c2["Chore"]
  u1 --> landing["Landing"]
  c2 --> landing
  landing --> version["Version"] --> promotion["Promotion"]
  classDef here fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class promotion here
```

A bolt holds units of one or more plans, so the walk back from a
promotion is no single line. The bolt still opens no history of its own
on the board. A promotion's history runs Promotion, Version, Landing,
and above the landing each unit and chore of the bolt sits on a branch
of its own, folded to one row. ▸ opens the branch's chain in place, and
› opens the unit's own history. A decision that two units share shows
in both branches.

## The tags

Each tag is a word in a small rounded outline. The words are Boom's own
and the lineage's.

| Tag | Means |
|---|---|
| Verified | A member signed it with their key. The words after it say whose key and when. |
| No link | It is named by a path or only in words, with no hash, so it can change with no one seeing. |
| Proposed | It is proposed, and no member has signed it. |
| Superseded | It names a version that a newer version replaced. |

## What holds each step

Read on 2026-12-07 from Boom, crew and boomdrive-cloud's main.
**Built** means the code does it; **decided** means a record or rule says
it and no code does it yet.

| Step | Kept by | How it is held | State |
|---|---|---|---|
| Signal | crew today; millpond in the design | crew keeps the words of each signal in its git record, with the time; the capture's raw material is a file on one host | built in crew; millpond's keeping decided |
| A capture's raw material | the host | the cloud keeps only its fingerprint, since no raw material syncs to the cloud, so it opens only on the host | decided |
| Intent | millpond | a record of your yes that names its signals by fingerprint | decided |
| Origin | the repository, or Boom | a decision names it at its commit, or Boom keeps the file by its fingerprint | decided |
| Decisions and invariants | Boom | your key signs each accept; each version is its own fingerprint | built |
| Approval | Boom | your key signs the plan's approval, which names each decision it covers at its version | built in Boom's commands, unused: Boom holds no approval, and crew takes the approval as a card answer with no key |
| Change record | Boom | names the approval, and each decision at the version approved | built in Boom's commands, unused: Boom holds no change record for a unit |
| Landing | sluice | names each unit's change record by fingerprint, and each gate result sluice signs | decided |
| Version | timber | timber signs a link from the version to its landing | decided; timber signs each version's provenance today |
| Promotion | timber | a channel's promotion, signed by its asker; production moves only on your yes | decided |
| Each tool's store in the cloud | Boomdrive Cloud | each event holds the fingerprint of the one before it, and the cloud signs each new tree head | built |
| Walking the links | Boom | `boom lineage` walks back and forward from any entry | built; it finds no step for the examples below, since nothing yet links them |

## Two real histories, today

**The Repositories page unit**
(`the-repositories-page-draws-github-once-and-one-pick-per-drive`) names
four things it came from, each in a different form. Two decisions carry
your key. Its signals are kept word for word in crew's record, but their
capture's raw material is a file on deneb named by its path. The origin,
the Repositories page mockup, is named by its path too, and no decision
names it. You approved the bolt on its card, with no key.

**Amy's bolt** (`a-developer-goes-from-staging-invite-to-claude-code`)
has two units. One builds two decisions you signed, whose only link to
their signals is a quote inside their note, and nothing names the
first-run mockup as an origin. The other, a chore, names nothing, so its
history starts with itself.

Every gap is a step named by a path or by words. The design closes
each one; the work is to build it and to keep to it.

## A note on a Boom page reaches no one

You wrote two notes on this design's page in Boom on 2026-12-07. Boom
kept each one on its paragraph, and nothing told the agent that wrote
the page. They were found only because you said so. The accepted
decision `a-note-on-a-narrative-reopens-the-elaboration-that-made-it`
says a note reopens the work that wrote the page; nothing does that yet.

The cloud's side is under "Notes in the cloud" below. For `boom page`
alone, your proposal of 2026-12-07: "maybe the
goal is that agents are running the Boom page and there's a way to click
a 'You're done' button. That sends an exit through the CLI, and the
agent then continues on and processes the note." You asked for it
designed, not passed through.

### The flow, from a meeting to a proposal you accept

A Boom page is one step of a longer flow. Outside the cloud, the tools
run on one host and meet by calls. Read on 2026-12-07 from Boom and the
requirements of millpond and eddy; each step says whether it is built,
decided or proposed.

```mermaid
flowchart TB
  meeting["Meeting<br/>eddy fetches the transcript"] --> capture["Capture<br/>millpond keeps it once"]
  capture --> signals["Signals<br/>a reader reads them"]
  signals -->|"the keeper's rule"| elaboration["Elaboration<br/>a flume place"]
  signals -->|"curation, your yes"| elaboration
  elaboration --> proposal["Proposal<br/>a narrative and its claims in Boom"]
  proposal --> waiting["Waiting on you<br/>the stage sleeps"]
  waiting -->|"Accept, your key"| done["Stage done<br/>the place lands its page"]
  waiting -->|"Send back, your key"| round["Next round<br/>your notes as its words"]
  round --> proposal
  waiting -->|"Drop"| dropped["Place dropped"]
```

1. **Meeting to capture.** eddy fetches the meeting's transcript and
   hands it to millpond's intake. millpond keeps it once as a capture,
   its raw material on the host, and a reader reads it into signals.
   Decided in eddy's and millpond's requirements.
2. **Signals to an elaboration.** A rule of the inbox's keeper that
   matches the meeting, such as its attendees, launches a research kind
   through flume with no question to you. Or curation proposes an
   intent, and your yes routes it. Decided:
   `millponds-rules-launch-through-flume-and-the-board-shows-the-update-ladder`.
3. **The elaboration proposes.** The research kind's last stage proposes
   a narrative and its claims to Boom. The place is their origin, and
   their provenance names the signals. Decided:
   `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom`. Not
   built: flume's main reads no stage that proposes.
4. **Waiting on you.** The stage waits, and flume puts its agent to
   sleep: the agent stops and its session is kept. Built. Without the
   cloud, the proposal is a batch under Waiting on you in `boom page`,
   and a notice links there. Decided:
   `a-waiting-proposal-is-a-card-on-the-rail`.
5. **Your round ends three ways.** You read the page and write notes on
   its paragraphs. Then you accept, send it back, or drop it. Accept
   signs the batch, and the stage is done. Send back signs a rejection
   that carries your notes, and flume runs the stage again with your
   notes as its words, so the agent wakes in its own session. Drop
   withdraws the proposals, and flume drops the place. Decided:
   `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom`, and
   millpond's requirement that a conclusion sent back leaves its send
   open for the next round.
6. **flume reads your act.** flume, not the page and not the agent,
   reads Boom's log for the act on the versions its stage proposed. It
   reads by a call on the host, at its pass, so a sleeping agent loses
   nothing. With the cloud attached, the same act reaches flume through
   the stores the cloud syncs, and the card on the rail is the page.

So your Done is **Send back**: the end of a round that sends your notes
to the work that wrote the page. It is an act of yours in Boom's log,
signed with your key as an accept is, and the tool that runs the work
reads it.

### What stands between today and this flow

| Gap | Today | Proposed |
|---|---|---|
| The page ends no round | Notes are entries with no key, and nothing turns them into a send back. | Under each batch, the page shows Accept, Send back with *n* notes, and Drop. Send back signs one rejection that names each open note, with one touch of your key. |
| Nothing reads your act | flume has no stage that proposes, so no place waits on Boom. | flume's stage that proposes waits on Boom, and `boom wait` gives flume, or any agent, the act on a version when it comes. |
| This talk proposed outside that flow | The research kind's talk stage declares no proposals, so its place never waits on Boom. | No new decision: `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom` lets any kind name what it proposes. The research kind in this repository's `.config/flume.toml` names it once flume reads it. |
| No one is told a proposal waits | `boom page` shows Waiting on you only to whoever opens it. | The notice that links to Waiting on you, which `a-waiting-proposal-is-a-card-on-the-rail` names, is decided and not built. |

## Notes in the cloud: a batch you approve, or the book you read

The person, 2026-12-07, quoted as said:

<!-- vale off -->

> Boomdrive Cloud ... we're going to have an integrated viewer for the
> design book, the context map, the invariants, and that kind of thing.
> Sometimes they'll be in line when I'm approving a batch and sometimes
> I might be just perusing the whole book, looking at things. In any of
> those cases I probably should be able to provide feedback and have
> agent places in Flume process the feedback and update Boom at for new
> proposals.

> I'm using different tools like Crit and Planetator, pending you trying
> to emulate the experience that I want. If one of these systems or
> another one had a library that we could use and that was open source,
> we could pull that in. Otherwise I feel like we're going to be
> building our own.

<!-- vale on -->

### What each tool of today does, and the cloud's own part for it

| Today | What it gives you | The cloud's part | Where it stands |
|---|---|---|---|
| Pending You | One queue of what waits on you, and your answer wakes the agent | The rail: a waiting batch is a card in its approve group | Decided and built: `a-waiting-boom-batch-is-an-unnumbered-card-after-the-numbered-approve-cards` |
| Plannotator, Crit | Read a rendered page, select words, write a comment, and send every comment to the agent at once | The drawer and the book: a note on a paragraph, then one act that sends the notes | A note on a narrative's paragraph is built in Boom, and the cloud's store takes notes from a host (`boom-store`). The send is proposed below |
| Crit's next round | The agent answers each comment, and the next round shows what changed | A new version answers each note with `--answers`, and replaces the draft | Built in Boom for a narrative |
| Plannotator's wait | The agent waits on your review and goes on with it | flume reads your act and wakes or launches the work | Proposed: `a-stage-that-proposes-waits-on-the-persons-round-in-boom` for a batch; below for the book |

### One gesture, wherever you read

You write notes where you read, then send them in one act. Where they
go depends on whether the work that wrote the paragraph still waits.

```mermaid
flowchart TB
  batch["A batch waiting on you"] -->|"notes, Send back"| wake["Its Elaboration wakes<br/>in its own session"]
  book["The book<br/>narratives, invariants, contexts"] -->|"notes, Send"| again["Its Elaboration runs again<br/>your notes in its brief"]
  book -->|"notes on what no Elaboration made"| signal["Signal in millpond"]
  signal -->|"curation, your yes"| again
  wake --> proposal["Proposal<br/>each note answered"]
  again --> proposal
  proposal --> batch
```

1. **Notes where you read.** In a batch's drawer, and anywhere in the
   book: a narrative's paragraph, an invariant, a decision, a context on
   the map. A note is on one paragraph of one version, and may hold the
   words you selected in it. Built for a narrative's paragraph; proposed
   for every claim and for the selected words.
2. **A batch: Send back.** The work that proposed the batch waits, so
   Send back wakes it in its own session with your notes. Proposed, in
   `a-proposals-round`.
3. **The book: Send.** What you read in the book is accepted, and the
   work that wrote it has ended. One Send takes every note not yet sent.
   It changes no claim, so it needs no key. Proposed.
4. **The work that wrote it runs again.** Each note goes to the
   elaboration that made what it is on, as your ruling of 2026-11-24
   says (`a-note-on-a-narrative-reopens-the-elaboration-that-made-it`).
   That elaboration gets a new launch, and its brief names your notes and
   the claims they are on, with what it proposed before. Decided:
   `a-launch-reads-only-its-brief`. A note on something no elaboration
   made goes to millpond as a signal, decided in the same ruling.
5. **The answer comes back as a batch.** The new versions answer each
   note, and wait on you as a card on the rail. The history of each new
   version runs back to your notes, so the lineage shows why each one
   changed.

### What the cloud lacks for it

| Gap | Today | Proposed |
|---|---|---|
| A note only on a narrative | `boom note` takes a narrative's paragraph. | A note takes any claim's version: its statement or a paragraph of its body, with the words selected in it. A new version of that claim answers it. |
| Nothing sends the book's notes | A note on an accepted version stays where it is. | Send: one act, with no key, that takes every note not yet sent. flume reads it as it reads a round's end, and launches each elaboration again. |
| No reader in the cloud | The page reads the boom store, and draws no book. | The book and the drawer render each narrative and claim with its notes, as the cloud's domain model decides, with the notes bar and Send. |
| The page signs nothing | The rail's card offers no answer, and you sign in a terminal. | Accept and Send back stay signed; the drawer gives the command until your key signs in the browser. |

### A library, or our own

No open-source library gives the loop: notes kept with the version they
are on, one send, the work woken or launched, and each note answered.
Plannotator and Crit are apps that hold that loop themselves; Boom,
millpond and flume hold it here. The cloud builds the loop and pulls in
one library for the part it lacks: selecting words in a rendered page
and drawing them as highlights.

| Project | License | What it is | Fit |
|---|---|---|---|
| Plannotator | MIT or Apache-2.0 | A TypeScript app; its packages carry its own interface kit and server | Its annotations live in its own server and go to the agent's hook. Taking its packages brings a second design system |
| Crit | MIT | A Go app with its interface built in | It reviews files and diffs, and keeps comments in its own file |
| Pending You | A hosted service | The queue of what waits on you | The rail is the cloud's own |
| Recogito Text Annotator | BSD-3-Clause | A TypeScript library that selects words in any rendered HTML, anchors them, and draws highlights | **Take it** for the selection layer. Its React wrapper is still a release candidate, so the page binds the core |

## What the talk settled

| Settled | Who settled it |
|---|---|
| A bolt opens no screen of its own: each unit in the bolt on the board opens its history, the same as any unit. | The person, 2026-12-07: "for a bolt, I would just be able to trace each unit in a bolt the way I would trace any other unit", and of the bolt screens drawn: "I also don't love the bolt screen." |
| Each row, tag and diagram node uses the domain's word for its step, never a stand-in such as "came from", "your words" or "mockup". | The person, 2026-12-07, of the hop labels: "It's just jargony and I don't like it."; and in a note on the Boom page: "We have the fucking domain model for a reason. We use these words from our domain intentionally so that we have a ubiquitous language". |
| The history uses the panel's full width, with no columns for the time and the row's type. | The person, 2026-12-07: "I don't know that I agree with the sparse-looking columns for the time and the type." |
| A row that a member signed carries a Verified tag, with whose key and when. Only signed rows carry a mark. | The person, 2026-12-07, choosing among a padlock, a Verified tag, a key and words alone, after a blank square for signing "is not at all intuitive". |
| The history as the third mockup draws it: in the side panel of any unit, chore or decision; full-width rows on one thin line, the item lit where it sits; a unit's build, check and merge steps; a row that opens its item's own history; a decision's history holding only its own chain. | The person, 2026-12-07, on the third mockup: "yes. i like this". |
| A promotion walks back through its bolt's landing to every unit and chore of the bolt, each a branch that opens in place. | The person, 2026-12-07, in a note on the Boom page: "we do need to be able to link a deployment back through the Bolt and through all of its units' lineage. There just could have been multiple units so it's not an exactly linear path", then choosing branches in place among three forms. |
| A decision names the origin it was written from, at its commit, and a unit names only decisions. | Boom's accepted rules `a-claim-links-to-its-origin` and `an-elaboration-ends-with-its-findings-in-boom` already require it. |
| A Signal row opens its capture at that signal, and the capture's raw material stays on its host. | The cloud's accepted rules `a-signal-is-part-of-its-capture` and `an-unreadable-capture-is-an-attention-line`, and `a-tools-store-holds-no-repository-content`. |
| A name and version shows only as something you copy. | The cloud's accepted rule `every-item-has-one-computed-name`. |
| Your browser checks each link as the history opens, with the same checker that checks a download of your drive. | The person, 2026-12-07, choosing among the three options below. |
| A proposal's round is designed within the flow from a meeting to your accept: you end it with Accept, Send back or Drop, each signed, and flume reads the act by `boom wait` and resumes or ends the stage. | The person, 2026-12-07: "I'd like you to design it, not just pass through my design"; "I think you need to be thinking about it within a certain flow to understand how to put the tools together"; then, on the flow drawn, "Yes, propose the fixes". |
| In the cloud, you write notes on what you read, in a batch's drawer or anywhere in the book, and flume's places take them and propose new versions to Boom. | The person, 2026-12-07, quoted under "Notes in the cloud". |
| The cloud takes an open-source library where one does the work, and builds the rest. | The person, 2026-12-07, quoted under "Notes in the cloud". |

## Who checks the links

When a history opens, something checks that each link holds: each
fingerprint, each signature, and the cloud's signed tree head over each
tool's store. The line at the top of the history says it was done, and
when. It turns amber only for a row with no link or a check that fails,
and says which and why.

| Option | What you see | Cost |
|---|---|---|
| **Your browser checks each link as the history opens** (the person's choice) | "every link checked here" with the time, and nothing to press | The page already runs Boom's own checker (`booms-judge-is-one-crate-that-the-page-runs-as-webassembly`). It runs timber's open checker too, the one that checks a download of your drive (`a-drives-export-is-verified-by-timbers-verify`), built for the page the same way. So one checker answers in the page and on your own computer. Each tool's record carries what that checker reads. |
| The cloud checks each record as it takes it | the same line, as the cloud's word | Less code in the page. You take the cloud's word, and a download of your drive is checked by other code. |
| A Check button in the history | nothing until you press it | The same code as the first option, and one more step. A history nobody checked looks the same as one that passed. |

## In Boom

On the person's yes of 2026-12-07, the design went to Boom as the
cloud's narrative `where-an-item-came-from`, read with
`boom page where-an-item-came-from`. Its version
`where-an-item-came-from@21ecb5f7ff93` answers the person's two notes,
and includes six proposed claims, each waiting for the person's key:

- `an-items-history-runs-from-the-words-that-asked-for-it-to-its-release@09323aa00b18`
- `a-promotions-history-branches-into-each-unit-of-its-bolt@a86997180cec`
- `a-decisions-history-holds-only-its-own-chain@1818f8382116`
- `only-a-row-a-member-signed-carries-verified@27bc96dd4a3e`
- `a-history-row-that-needs-a-look-says-why-in-amber@7351b80397df`
- `the-page-checks-each-link-of-a-history-as-it-opens@2629b3853068`

The round, and the notes in the cloud, went to Boom on the person's
yeses of 2026-12-07 as the narrative `a-proposals-round@6ea87535414e`,
for the whole system, read with `boom page a-proposals-round`. It
includes eight proposed decisions and a new version of an accepted one,
each waiting for the person's key:

- `a-persons-round-on-a-batch-ends-in-accept-send-back-or-drop@5081b96760be`, for Boom
- `boom-wait-returns-when-the-persons-round-ends@14c140b63be4`, for Boom
- `a-stage-that-proposes-waits-on-the-persons-round-in-boom@1bb83d5e4340`, for flume
- `a-note-is-on-a-paragraph-of-any-claims-version@f0f028401d19`, for Boom
- `the-person-sends-the-notes-written-outside-a-round-in-one-act@f92003b6f51e`, for Boom
- `flume-launches-an-elaboration-again-for-the-notes-sent-on-its-work@c08c36392f8e`, for flume
- `the-book-and-the-drawer-take-notes-and-send-them@12aa2fdee62f`, for boomdrive-cloud
- `the-page-selects-words-with-recogitos-text-annotator@4dc6c1a8889d`, for boomdrive-cloud
- `a-note-on-a-narrative-reopens-the-elaboration-that-made-it@d4a41b852ef9`, which names flume where its accepted version names sounding, and adds the send of notes read in the book and notes on any claim

## Where I read it, 2026-12-07

- Boom, accepted: `lineage@0a90c0c32099`, `link@d4a846d95ae5`,
  `the-lineage@87064c27b980`, `the-links-of-the-lineage@f6ea6d596425`,
  `boom-records-the-acts-on-what-it-owns@ea29daa5313f`,
  `the-familys-domains-and-their-stores@0f7b09fb37a0`,
  `a-claim-links-to-its-origin@39282a168d6e`,
  `origin-and-source-name-the-links-of-a-claim@c3dd6f50cb5d`,
  `an-elaboration-ends-with-its-findings-in-boom@fa8221930b3e`,
  `each-tool-keeps-its-own-store-for-each-drive@3a1d0bfaab23`,
  `every-publish-signs-a-link-to-its-landing@2ff4ee0a25e2`,
  `sluice-writes-the-landed-entry-when-it-lands@04cbda00a3c7`,
  `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans@478c3d613fed`,
  `a-plans-approval-links-the-claims-it-covers@70bc9b3dab1e`,
  `a-link-remembers-the-version-it-meant@3aa12ed5d5d7`,
  `a-tools-store-holds-no-repository-content@de94d3729f08`,
  `a-note-on-a-narrative-reopens-the-elaboration-that-made-it@fd6d59cec2a5`.
- Boom, accepted for the cloud: `an-item-opens-in-one-drawer-that-walks-the-rail@b4484be50a2e`,
  `a-signal-is-part-of-its-capture@83ed6cce80cb`,
  `an-unreadable-capture-is-an-attention-line@c837d36d271a`,
  `every-item-has-one-computed-name@a6925c0d3519`,
  `a-launchs-history-names-what-it-made-by-revision@58d78bf77313`,
  `booms-judge-is-one-crate-that-the-page-runs-as-webassembly@ffba457dd6e9`,
  `a-drives-export-is-verified-by-timbers-verify@7cfe22fa97ee`,
  `staging-follows-beta-and-production-follows-stable@7c52b78cde6f`.
- Boom 0.29.3's commands (`approve`, `record`, `lineage`, `page`), and
  its log of 3288 entries: accepts signed with a security key, no
  approval, no change record. `boom lineage` from the proposal of
  `an-accounts-page-is-its-console@28363d6b5a29`: nothing back, nothing
  forward. The person's two notes on this design's page, entries 3382
  and 3383.
- After `a-waiting-proposal-is-a-card-on-the-rail@21638793e194`: four
  decisions build on it, one of them proposed and not signed, and
  `proposals-reach-the-person-in-batches-a-narrative-a-ruling-or-a-revision@982ccd0a94c5`
  builds on its older version `5bc6e05f69ef`.
- crew: `crew bolts --label boomdrive` for both bolts' units and what
  each names, and `crew signal show` for the signals of the Repositories
  page.
- boomdrive-cloud main at `15b7877`: the specs `store-chain`,
  `store-tree`, `event-chain` and `boom-store`; the design system's
  README, tokens and forms; `design/repositories-page.html`. Its
  glossary at `073418dd`.
- blueprints: `design/millpond/requirements.md` (inquiries and
  conclusions), `design/eddy/requirements.md` and
  `design/sounding/requirements.md`; `.config/flume.toml`'s research
  kind. flume main at `cbb36c215`: no stage reads `proposes`.
