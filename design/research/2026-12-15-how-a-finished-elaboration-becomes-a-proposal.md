# How a finished elaboration becomes a proposal

A research talk of 2026-12-15 between the person and boomdrive-design's
researcher. The question: once the person accepts the decisions and
rules that an elaboration proposed, what turns them into a proposal of
bolts and units, and where does the person see it? Around it: where
`/chore`, `/fix` and intents join the path.

Each step says whether it is **built**, **decided** (accepted in Boom,
with nothing built), or **my proposal**. The last section says where
each fact was read, and when.

## What the talk settled

1. **Your accept asks for work.** The person chose it on 2026-12-15,
   from the researcher's three options. When the person accepts the
   decisions and rules that an elaboration proposed, the accept is an
   ask for work: each repository that they cover becomes due, and a
   planning run starts. Boom's reading of each rule in each repository,
   once it is built, adds "does not hold here" as a second reason, and
   the ask stays.
2. **The accept makes due each repository that the decisions and rules
   cover.** The person chose it on 2026-12-15, from three options. A
   decision or rule that names repositories, or parts of them, makes
   those due. One that covers the whole system makes every repository
   of the drive due. The planning run asks one short question for each
   rule in each due repository, and its answer can be that the
   repository needs nothing for it.
3. **You see the proposal on the drive page, as two cards and one
   drawer.** The person chose it on 2026-12-15. A waiting proposal is a
   card on the rail and a card in the board's Bolt plan column. The two
   cards look different, and both open the same drawer, which shows the
   proposal's sheet. The person's words: "as you move up and down the
   rail, the selected item highlights. Hitting Enter opens the drawer,
   Escape closes it, and the item on the board that matches the item in
   the rail highlights." Boom already holds this behaviour as accepted
   rules: `the-rail-and-board-hold-one-selection` and
   `an-item-opens-in-one-drawer-that-walks-the-rail`. The person answers
   the proposal at the terminal with their security key. The one-tap
   answer on the page comes in a later slice.
4. **Any number of rules make any number of units.** The person ruled
   it on 2026-12-15, reading the sample planning run: "the idea is that
   I might have one claim that turns into six bolts with two units each
   or I might have four claims that all go into one unit". Rollway's
   planning run allows one answer, naming one unit, for each rule in
   each repository, so it holds four rules in one unit and never one
   rule in six bolts. Its proposal form from a draft allows both. The
   sample, every input and output:
   [sample-run.md](2026-12-15-how-a-finished-elaboration-becomes-a-proposal/sample-run.md).
5. **One planning session that reasons plans the work.** The person
   chose it on 2026-12-15, after the sample, of the researcher's
   redesign. The person's words on the built run: "you just have a
   poorly designed system. You got it wrong the first time". A planning
   run is one Opus session. It reads what is due and why, the
   elaboration's explanation, the plan's open bolts and queued units,
   and each due repository's code. It writes the work whole: bolts and
   units in any mix with the rules, each unit's written outcome, the
   order of the units, and amend, split, move or cancel for queued
   units that a changed rule reaches. Code then checks that every due
   rule has work or says why it needs none, and Rollway's rules judge
   every change; a refusal goes back to the same session with its
   reason. Rollway's built question-and-answer step on Haiku is
   removed, and no second planner stays beside it. Cheap models answer
   Boom's check of whether each rule holds in each repository, a short
   question for each rule in each repository.

```mermaid
flowchart TD
  due["what is due, and why"] --> s["one planning session, Opus"]
  ex["the elaboration's explanation"] --> s
  plan["the plan: open bolts, queued units"] --> s
  code["each due repository's code"] --> s
  s --> draft["bolts and units, any mix with the rules,<br/>each with its outcome and its order"]
  draft --> chk{"code: every due rule has work<br/>or says why not; Rollway's rules"}
  chk -->|refused, with why| s
  chk -->|taken| prop["one proposal in Rollway"]
  prop --> rail["rail card"]
  prop --> board["Bolt plan card"]
```

## The path

```mermaid
flowchart TD
  e["an elaboration runs on a host"]:::built --> p["it proposes decisions and rules to Boom"]:::built
  p --> a["you accept them"]:::built
  a --> d["each repository they cover is due"]:::proposed
  d --> r["a planning run starts with its brief"]:::proposed
  r --> w["Rollway's planning run proposes bolts and units"]:::built
  w --> c["Rollway's store copies to Boomdrive Cloud"]:::built
  c --> s["you see the proposal"]:::proposed
  classDef built fill:#e6efe1,stroke:#3d6b35,color:#0e1116
  classDef proposed fill:#fdf1dc,stroke:#9a6a12,color:#0e1116
```

## Where each fact was read

Read on 2026-12-15 on GitHub's main of rollway (`8493bd5`),
boomdrive-cloud (`350b9a608`), flume (`8030a68e7`) and boom
(`82fa703d`), in Boom's store for the boomdrive drive at entry 5578,
and in crew's plan for the boomdrive drive.

- Rollway's planning run, its brief and the reasons a brief takes
  (`not-holding`, `asked`, `signal`, `proposal-back`, `unit-back`):
  rollway `crates/rollway/src/planning/brief.rs`, `walk.rs`, `acts.rs`,
  and the plan kind `plugins/boomdrive/kinds/plan@1/kind.toml`.
- A run of the plan kind also proposes each due intent's next
  elaboration: rollway `crates/rollway/src/planning/acts.rs`
  (`v1.ElaborationProposed`).
- Rollway's commands, and that Rollway launches no planning run on a
  drive with no cloud: rollway `README.md`.
- Boom keeps each version's origin, `elaboration:<repository>/<name>`,
  and `boom wait --origin` ends on the person's accept: `boom propose
  --help`, `boom wait --help`, boom 0.39.0.
- Start work launches any kind with a brief: boomdrive-cloud
  `openspec/specs/launch-asks/spec.md`.
- The drive page holds a copy of Rollway's store and reads only each
  bolt's owner from it; the rail shows Boom's waiting batches with no
  answer: boomdrive-cloud `packages/ui/src/views/drive.tsx`,
  `packages/ui/src/stores/rollway.ts`.
- The design system's proposal card: boomdrive-cloud
  `packages/design-system/src/ProposalCard/`.
- The cloud's unit that launches each planning run with a brief is
  queued and not started; Rollway's launch on a drive with no cloud is
  held: crew's plan for the boomdrive drive, 2026-12-15.
- Elaborations run today from a kind that the design agent's launch
  carries: flume's status of the boomdrive-cloud place
  `elaboration--a-working-prototype-of-how-a-report-is-written`.
- Boom's reading of each rule in each repository is designed in the
  research `2026-12-07-where-each-claim-stands-in-each-repository`
  (not landed) and not built.
