# Where a bolt came from

From any bolt or unit, you walk back to the decisions and rules it
builds, the design work and the mockups and pages that work made, and
your own first words. From a decision, you walk forward to the units,
bolts, merges and releases that came of it. Each link shows one small
mark for how it is held: signed with a person's key, kept by its
fingerprint, proposed and waiting for your key, or loose. The page
checks every link itself, so you see the proof as you walk.

The mockups are in
[2026-12-07-where-a-bolt-came-from.html](2026-12-07-where-a-bolt-came-from.html),
in the cloud's design system, with a switch between the design and what
the same items hold today.

## The walk

Time runs left to right. You walk right to left, from the work to your
words.

```mermaid
flowchart LR
  words["Your words"] --> yes["Your yes"]
  yes --> work["Design work<br/>and its mockups"]
  work --> rules["Decisions<br/>and rules"]
  rules -->|your key| plan["Plan"]
  plan -->|your key| unit["Unit"]
  unit --> merged["Merged"]
  merged --> released["Released"]
  unit -.- bolt["Bolt"]
  classDef signed fill:#0e1116,color:#f7f6f2,stroke:#0e1116
  class rules,plan signed
```

A bolt sits beside the walk, never on it: it groups units of several
plans, and each unit walks back through its own plan to its own
request. So a bolt's walk is its units' walks, side by side, with each
shared item shown once.

## What holds each step

Read on 2026-12-07 from Boom, crew and boomdrive-cloud's main.
**Built** means the code does it; **decided** means a record or rule says
it and no code does it yet; **proposed** means this talk suggests it.

| Step | Kept by | How it is held | State |
|---|---|---|---|
| Your words | crew today; millpond in the design | crew keeps them word for word in its git record, with the time; the conversation is a file on one host | built in crew; millpond's keeping decided |
| Your yes to a request | millpond | a record that names your words by fingerprint | decided |
| Design work and its mockups | flume for the session; the repository for each file | a decision names the session and each file at its commit | decided |
| Decisions and rules | Boom | your security key signs each accept; each version is its own fingerprint | built |
| The plan's approval | Boom | your key signs it; it names each decision it covers at its version | built in Boom's commands, unused: Boom holds no approval, and crew takes the approval as a card answer with no key |
| A unit's change | Boom | names the approval, and each decision at the version approved | built in Boom's commands, unused: Boom holds no change for a unit |
| Merged | sluice | names the unit's change by fingerprint, and each check result sluice signs | decided |
| Released | timber | timber signs a link from the release to the merge | decided |
| Each tool's record in the cloud | Boomdrive Cloud | each entry holds the fingerprint of the one before it, and the cloud signs each new head | built |
| The walk itself | Boom | `boom lineage` walks back and forward from any entry | built; it finds no step for the examples below, since nothing yet links them |

## Two real walks, today

**The Repositories page unit**
(`the-repositories-page-draws-github-once-and-one-pick-per-drive`) names
four things it came from, each in a different form:

1. The mockup, by its path in boomdrive-cloud. **Loose**: the path shows
   whatever the file holds now, and no decision names the mockup.
2. Two decisions, each at its version. **Signed** with your key, on
   November 27 and December 7.
3. Your words on the page's GitHub buttons. **Kept** word for word in
   crew's record. The conversation they came from is a file on deneb, so that
   last step is **loose**.
4. You approved the bolt on its card. **Kept** in crew's record, with no
   key.

**Amy's bolt** (`a-developer-goes-from-staging-invite-to-claude-code`)
has two units. One builds two decisions you signed, whose only link to
your words is a quote inside their note, and no decision names the
first-run mockup. The other, a chore, names nothing, so its walk ends
at once.

Every gap is a link written as a path or as words. The design already
closes each one; the work is to build it and to keep to it.

## Choices

### 1. The mark for how a link is held

| Option | What you see | Cost |
|---|---|---|
| A padlock | one padlock where a link is signed | the design system draws no icons and no emoji; a padlock reads as "secret", and the cloud already uses that sense for terminals it encrypts end to end |
| **Four small square marks** | a filled square, signed; an outlined square, kept; four corners, proposed; an amber diamond, loose | one new form in the design system; the owner's mark is already the brand's craft, so the marks extend it |
| Words only | "signed", "kept" after each link | heavy when every step repeats them |

**Recommendation: the four square marks**, each with its word in the
key along the page's foot and written out in the walk where there is
room. A shape carries the point at a glance in both themes, and amber
keeps its one meaning: something needs a look. "Signed" names whose key
it was: you, or Amy.

### 2. One form for every link

**Recommendation:** the mark at the left, then what the link names,
then its version at the right, in the mono face. It looks the same on
the board, in the side panel, inside a sentence, and on Boom's own
design pages. A click opens the item in the side panel; ↗ marks a file
that opens outside the cloud. The other option, underlined words with a
mark after them, hides the version, and the version is what shows a
link that moved on.

### 3. Where the walk shows

| Option | Cost |
|---|---|
| **Two sections in every item's side panel, "Came from" and "Led to"** | none beyond the panel; each step opens in the same panel, and esc walks back |
| **A bolt's own page**, one row per step, each shared item once, a picked unit lighting its path | one new page; a bolt's units come from several plans, so a single line can't hold them |
| Light the path across the board | the board holds only live work, so decisions, mockups and your words have no place on it |

**Recommendation: the side panel for every item, and its own page for a
bolt**, opened from the bolt's panel.

### 4. How the page tells you it all holds

| Option | Cost |
|---|---|
| A banner or a first-run message: everything is signed | a claim you have to trust, and one you stop reading |
| The marks alone | proof only for the reader who knows what the marks mean |
| **A line at the top of each walk**: the count of each mark, and "every step checked here" with the time | code in the page that checks each fingerprint, the cloud's signed heads and each security-key signature; each tool's record must carry what the check reads |

**Recommendation: the line at the top, with the check run by the page
itself** when the walk opens, with no button. The design already says a
reader checks the walk with no service, and the page holds a copy of
each record it shows. Calm by default: the line turns amber only for a
loose link or a check that fails, and then says which step and why.

### 5. Mockups and pages made outside a design session

**Recommendation:** the decisions written from a mockup or a page name
it at its commit, and a unit names only decisions. The walk then
reaches the mockup through the decision, with no second way to reach a
file. Boom's records already require the first half for any design work
done outside a session. The second half is new: a unit names no file
and no path. For the two real gaps, the Repositories mockup at
`80b71b44` and the first-run mockup at `c2a9b90a` each need the
decisions they show, naming them at those commits.

### 6. A link to a version that moved on

**Recommendation:** every link keeps the version it meant, and where a
newer version stands, the link shows **moved on** in amber with the
version it meant. A real case today: a decision about how proposals
reach you in batches rests on an older version of the decision that a
waiting proposal is one card. Boom's records already require a link to
keep its version; the mark is the part to add.

## What the talk settled

Nothing yet. Each choice above waits for your answer.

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
  `a-link-remembers-the-version-it-meant@3aa12ed5d5d7`.
- Boom 0.29.3's commands (`approve`, `record`, `lineage`), and its log
  of 3288 entries: accepts signed with a security key, no approval, no
  change record. `boom lineage` from the proposal of
  `an-accounts-page-is-its-console@28363d6b5a29`: nothing back, nothing
  forward.
- Forward from `a-waiting-proposal-is-a-card-on-the-rail@21638793e194`:
  three decisions rest on it, one of them proposed, and
  `proposals-reach-the-person-in-batches-a-narrative-a-ruling-or-a-revision@982ccd0a94c5`
  rests on its older version `5bc6e05f69ef`.
- crew: `crew bolts --label boomdrive` for both bolts' units and their
  sources, and `crew signal show` for your words on the Repositories
  page.
- boomdrive-cloud main at `15b7877`: the specs `store-chain`,
  `store-tree`, `event-chain` and `boom-store`; the design system's
  README, tokens and forms; `design/repositories-page.html`.
