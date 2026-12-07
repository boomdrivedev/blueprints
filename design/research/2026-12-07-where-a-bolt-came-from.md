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

A row of your words opens them where you said them, among the rest of
what you said then; the whole conversation stays on the host that holds
it, and the row says which host. A row's name and version, or a file
and its commit, is something you copy, never a link.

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
| The history as the third mockup draws it: in the side panel of any unit, chore or decision; full-width rows on one thin line, your item lit where it sits; a unit's build, check and merge steps; a row that opens its item's own history; a decision's history holding only its own chain. | The person, 2026-12-07, on the third mockup: "yes. i like this". |
| A decision names the mockup or page it was written from, at its commit, and a unit names only decisions. | Boom's accepted rules `a-claim-links-to-its-origin` and `an-elaboration-ends-with-its-findings-in-boom` already require it. |
| A row of your words opens them where you said them, and the whole conversation stays on its host. | The cloud's accepted rules `a-signal-is-part-of-its-capture` and `an-unreadable-capture-is-an-attention-line`, and `a-tools-store-holds-no-repository-content`. |
| A name and version shows only as something you copy. | The cloud's accepted rule `every-item-has-one-computed-name`. |
| Your browser checks each link as the history opens, with the same checker that checks a download of your drive. | The person, 2026-12-07, choosing among the three options below. |

## Who checks the links

When a history opens, something checks that each link holds: each
fingerprint, each security-key signature, and the cloud's signed head
over each tool's record. The line at the top of the history says it was
done, and when. It turns amber only for a link that can change or a
check that fails, and says which and why.

| Option | What you see | Cost |
|---|---|---|
| **Your browser checks each link as the history opens** (the person's choice) | "every link checked here" with the time, and nothing to press | The page already runs Boom's own checker (`booms-judge-is-one-crate-that-the-page-runs-as-webassembly`). It runs timber's open checker too, the one that checks a download of your drive (`a-drives-export-is-verified-by-timbers-verify`), built for the page the same way. So one checker answers in the page and on your own computer. Each tool's record carries what that checker reads. |
| The cloud checks each record as it takes it | the same line, as the cloud's word | Less code in the page. You take the cloud's word, and a download of your drive is checked by other code. |
| A Check button in the history | nothing until you press it | The same code as the first option, and one more step. A history nobody checked looks the same as one that passed. |

## In Boom

On the person's yes of 2026-12-07, the design went to Boom as the
cloud's narrative `where-an-item-came-from@21b1467f9d4c`, read with
`boom page where-an-item-came-from`. It includes five proposed claims,
each waiting for the person's key:

- `an-items-history-runs-from-the-words-that-asked-for-it-to-its-release@5dfd40bee8fc`
- `a-decisions-history-holds-only-its-own-chain@493342d20ab9`
- `only-a-row-a-member-signed-carries-verified@61efb5e2f4f9`
- `a-history-row-that-needs-a-look-says-why-in-amber@8f4190566cba`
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
- Boom, accepted for the cloud: `an-item-opens-in-one-drawer-that-walks-the-rail@b4484be50a2e`,
  `a-signal-is-part-of-its-capture@83ed6cce80cb`,
  `an-unreadable-capture-is-an-attention-line@c837d36d271a`,
  `every-item-has-one-computed-name@a6925c0d3519`,
  `a-launchs-history-names-what-it-made-by-revision@58d78bf77313`,
  `booms-judge-is-one-crate-that-the-page-runs-as-webassembly@ffba457dd6e9`,
  `a-drives-export-is-verified-by-timbers-verify@7cfe22fa97ee`.
- boomdrive-cloud main at `15b7877`: the specs `store-chain`,
  `store-tree`, `event-chain` and `boom-store`; the design system's
  README, tokens and forms; `design/repositories-page.html`.
