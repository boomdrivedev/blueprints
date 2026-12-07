# Where a bolt came from

Click any unit in a bolt on the board, and its **History** opens beside
the board: one chain from your words to the release, oldest at the top,
the unit lit where it sits. A thin line joins the rows. Each row names
what it is and when, on one small line over its text, and the whole row
opens that item's own history: the same chain, lit at that item. A row
that a person signed with a security key carries a **Verified** tag with
whose key it was. A row that needs a look says why, in amber words.
Every other row stays plain, and a line at the top of the history says
the page checked every link itself.

The mockups are in
[2026-12-07-where-a-bolt-came-from.html](2026-12-07-where-a-bolt-came-from.html),
in the cloud's design system, with a switch between the design and what
the same items hold today.

## A unit's history

```mermaid
flowchart TB
  words["Your words"] --> request["Your request"]
  request --> mockup["Mockup"]
  mockup --> decision["Decision<br/>Verified"]
  decision --> plan["Plan<br/>Verified"]
  plan --> unit["This unit"]
  unit --> merged["Merged"]
  merged --> released["Released"]
  classDef here fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class unit here
```

Each row is named for what it is: your words, your request, design
work, a mockup or a page, a decision, the plan, the unit, merged,
released. A unit's place in the chain shows its steps: build, check,
merge. A decision opened from a unit's history shows its own chain: your
words, your request and the design work it came from above it, and
below it the plans that cover it, the units that build it, the merge and
the release. A decision that cites another decision is no step of the
chain, so the history leaves that out.

The tags, each a word in a small rounded outline:

| Tag | Means |
|---|---|
| Verified | A person signed it with their security key. The words after it say whose key and when. |
| Can change | It is named by a path or only in words, so it can change without anyone seeing. |
| Waits for your key | It is written and proposed, and nobody has signed it. |
| Moved on | It builds on a version that a newer one replaced. |

## What holds each step

Read on 2026-12-07 from Boom, crew and boomdrive-cloud's main.
**Built** means the code does it; **decided** means a record or rule says
it and no code does it yet.

| Step | Kept by | How it is held | State |
|---|---|---|---|
| Your words | crew today; millpond in the design | crew keeps them word for word in its git record, with the time; the conversation is a file on one host | built in crew; millpond's keeping decided |
| The whole conversation | the host | the cloud keeps only its fingerprint, since no raw material syncs to the cloud, so it opens only on the host | decided |
| Your request | millpond | a record of your yes that names your words by fingerprint | decided |
| A mockup or page | the repository, or Boom | a decision names it at its commit, or Boom keeps the file by its fingerprint | decided |
| Decisions and rules | Boom | your security key signs each accept; each version is its own fingerprint | built |
| The plan | Boom | your key signs its approval, which names each decision it covers at its version | built in Boom's commands, unused: Boom holds no approval, and crew takes the approval as a card answer with no key |
| A unit's change | Boom | names the approval, and each decision at the version approved | built in Boom's commands, unused: Boom holds no change for a unit |
| Merged | sluice | names the unit's change by fingerprint, and each check result sluice signs | decided |
| Released | timber | timber signs a link from the release to the merge | decided |
| Each tool's record in the cloud | Boomdrive Cloud | each entry holds the fingerprint of the one before it, and the cloud signs each new head | built |
| Walking the links | Boom | `boom lineage` walks back and forward from any entry | built; it finds no step for the examples below, since nothing yet links them |

## Two real histories, today

**The Repositories page unit**
(`the-repositories-page-draws-github-once-and-one-pick-per-drive`) names
four things it came from, each in a different form. Two decisions carry
your key. Your words are kept word for word in crew's record, but the
conversation is a file on deneb named by its path. The mockup is named
by its path too, and no decision names it. You approved the bolt on its
card, with no key.

**Amy's bolt** (`a-developer-goes-from-staging-invite-to-claude-code`)
has two units. One builds two decisions you signed, whose only link to
your words is a quote inside their note, and nothing names the first-run
mockup. The other, a chore, names nothing, so its history starts with
itself.

Every gap is a link written as a path or as words. The design closes
each one; the work is to build it and to keep to it.

## What the talk settled

| Settled | Who settled it |
|---|---|
| A bolt opens no screen of its own: each unit in the bolt on the board opens its history, the same as any unit. | The person, 2026-12-07: "for a bolt, I would just be able to trace each unit in a bolt the way I would trace any other unit", and of the bolt screens drawn: "I also don't love the bolt screen." |
| Rows carry no step labels such as "came from" or "made in"; each row is named for what the item is. | The person, 2026-12-07, on the labels: "It's just jargony and I don't like it." The history list that replaces them is the design agent's proposal, in the mockup. |
| The history uses the panel's full width, with no columns for the time and the row's type. | The person, 2026-12-07: "I don't know that I agree with the sparse-looking columns for the time and the type." |
| A row that a person signed carries a Verified tag, with whose key and when. Only signed rows carry a mark. | The person, 2026-12-07, choosing among a padlock, a Verified tag, a key and words alone, after a blank square for signing "is not at all intuitive". |
| A decision names the mockup or page it was written from, at its commit, and a unit names only decisions. | Boom's accepted rules `a-claim-links-to-its-origin` and `an-elaboration-ends-with-its-findings-in-boom` already require it. |

## Proposed, in the mockup

- The history shows in the side panel of any unit, chore or decision.
- The line at the top says "every link checked here" with the time.
  The page checks each fingerprint, the cloud's signed heads and each
  security-key signature itself, with no button, since the page holds a
  copy of each record it shows. It turns amber only for a link that can
  change or a check that fails, and says which and why. The cost is
  code in the page for those checks, and each tool's record must carry
  what the check reads.
- The conversation behind your words opens only on the host that holds
  it; in the cloud its row shows the quote and "opens on deneb".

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
  `a-plan-takes-one-intent-and-a-bolt-batches-units-of-several-plans@478c3d613fed`,
  `a-plans-approval-links-the-claims-it-covers@70bc9b3dab1e`,
  `a-link-remembers-the-version-it-meant@3aa12ed5d5d7`,
  `a-tools-store-holds-no-repository-content@de94d3729f08`.
- Boom 0.29.3's commands (`approve`, `record`, `lineage`), and its log
  of 3288 entries: accepts signed with a security key, no approval, no
  change record. `boom lineage` from the proposal of
  `an-accounts-page-is-its-console@28363d6b5a29`: nothing back, nothing
  forward.
- After `a-waiting-proposal-is-a-card-on-the-rail@21638793e194`: four
  decisions build on it, one of them proposed and not signed, and
  `proposals-reach-the-person-in-batches-a-narrative-a-ruling-or-a-revision@982ccd0a94c5`
  builds on its older version `5bc6e05f69ef`.
- crew: `crew bolts --label boomdrive` for both bolts' units and what
  each names, and `crew signal show` for your words on the Repositories
  page.
- boomdrive-cloud main at `15b7877`: the specs `store-chain`,
  `store-tree`, `event-chain` and `boom-store`; the design system's
  README, tokens and forms; `design/repositories-page.html`.
