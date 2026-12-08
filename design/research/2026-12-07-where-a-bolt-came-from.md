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

In the cloud, a note becomes a capture that reaches millpond, as any
words do. For `boom page` alone, your proposal of 2026-12-07: "maybe the
goal is that agents are running the Boom page and there's a way to click
a 'You're done' button. That sends an exit through the CLI, and the
agent then continues on and processes the note." You asked for it
designed, not passed through.

### The mechanism

Three things must happen. You say your round on a version is over. That
fact is kept. The work that wrote the page wakes and reads your notes.
The work is an elaboration: a flume place whose last stage proposes
claims and waits for your accept. While it waits, flume hibernates the
stage: it ends the agent and keeps its session. So the agent is often
not running when you write. A process that the agent started, such as
`boom page`, ends with it. The fact must therefore live in Boom's log,
where any reader finds it, and never only in a process
(principle 5).

```mermaid
sequenceDiagram
  participant You
  participant Page as boom page
  participant Log as Boom's log
  participant Flume as flume
  participant Agent as the elaboration's agent
  You->>Page: notes, each kept as you write it
  You->>Page: Send 2 notes
  Page->>Log: notes sent, naming the version and each note
  Flume->>Log: reads the entry for a place that waits on that version
  Flume->>Agent: resumes the stage, the notes as its message
  Agent->>Log: a new version that answers each note
```

1. **Send is your Done.** Under each version, the page has three ends of
   a round: Accept with your key, Reject, and Send *n* notes. Each note
   is kept in the log as you write it, marked unsent on the page. Send
   writes one entry, with your name and no key, as a note is written: it
   names the version and each note it sends. `boom send` does the same
   from a terminal.
2. **`boom wait` reads it.** `boom wait <name>@<version>` returns when
   that version is accepted, rejected or sent back, and prints which,
   with each note. Like `sluice wait`, it gives up after its time and
   says to run it again. Any agent in any terminal waits this way, and it
   works however you opened the page.
3. **flume resumes the elaboration.** flume reads the same entry for a
   place whose stage waits on that version, the place that the version's
   origin names. It resumes the stage with your notes as its message. So
   a note reopens the elaboration even after its agent has stopped, as
   `a-note-on-a-narrative-reopens-the-elaboration-that-made-it` says.

The page's own process carries nothing: closing the tab, or the page
stopping when idle, loses no note and sends none.

| Option | How it works | Cost |
|---|---|---|
| **Send writes an entry; `boom wait` and flume read it** (recommended) | As above. | Boom: the Send entry, `boom send`, `boom wait` and the page's three ends. flume: a stage that waits on a version reads Boom's log and resumes. Boom's skill for writing pages tells the agent to wait with `boom wait`. |
| Done ends `boom page`, and its exit wakes the agent | The agent starts `boom page` and waits on the process. Done ends it, printing your notes. | The least to build. It works only while the agent that started the page still runs on that host. A hibernated stage, a page you opened yourself, or a page that stopped when idle loses the round. |
| Each note wakes the agent | No Send: `boom wait` returns at your first note. | No new act, but the agent starts its next version while you still read and write. |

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
