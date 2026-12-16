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

The person approved the talk's visual page,
`2026-12-15-how-a-finished-elaboration-becomes-a-proposal.html`, in
Crit on 2026-12-15, after one round of comments.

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
5. **The planner follows Boom's design of 2026-11-15.** The person
   chose it on 2026-12-15, after the sample run and a reading of that
   design. The person's words that day on the built run: "you just
   have a poorly designed system. You got it wrong the first time", and
   on the design of 2026-11-15: "It made a lot of sense when we first
   designed it and I feel like the agents that read it just didn't get
   it". A planning run plans two kinds of work in two ways:
   - **New work**, the rules that no unit covers, such as an
     elaboration's: one reasoning session, on Opus, designs bolts and
     units in any mix with the rules, each unit with its written
     outcome and its order. It reads the constitution, the context map,
     the elaboration's explanation, the plan and each due repository's
     code. Code checks that every due rule has work or says why it
     needs none, and Rollway's rules judge every change. A refusal goes
     back to the same session with its reason.
   - **Changed work**, a new version of a rule that bolts already
     cover, or a signal: code walks the graph to each touched bolt, and
     a cheap model answers one packet for each bolt with keep, amend,
     split or cancel, as a small patch. The packet holds the
     constitution and the short context map first, then the change with
     its difference from the version the bolt was planned against, the
     bolt with its units, its neighbours one hop away as one line each,
     and the design by link. Answers that clash, and a change across a
     context's edge, go to a larger model. A split or a cancel is a
     card for the person.

   A cheap model never creates work: it keeps existing bolts current.
   The constitution is the drive's standing invariants in Boom, and the
   context map is its contexts in Boom with the relationships between
   them.

```mermaid
flowchart TD
  r["a rule is due"] --> q{"does a bolt already cover it?"}
  q -->|"no: new work"| s["one reasoning session, Opus<br/>constitution, context map, explanation,<br/>plan, code"]
  s --> chk{"code: every due rule has work or says why not<br/>Rollway's rules"}
  chk -->|refused, with why| s
  q -->|"yes: changed work"| w["code walks the graph<br/>to each touched bolt"]
  w --> p["one cheap packet per bolt:<br/>keep, amend, split or cancel"]
  p -->|"clash, or across a context's edge"| big["larger model"]
  p --> chk
  big --> chk
  chk -->|taken| prop["one proposal in Rollway:<br/>rail card and Bolt plan card"]
```

6. **The first slice starts with an elaboration launched on the host.**
   The person chose it on 2026-12-15, from three options. The trial
   drive's first slice is "finish an elaboration, see the proposal":
   the elaboration is launched on the host for the trial drive, as
   talks are launched today. The second slice puts intents in front:
   `/intent`, the person's accept of the intent, the planning session
   proposing its next elaboration, and the person's yes launching it.
   Launching a kind on a host stays a way to start work.
7. **You shape a proposal before you answer it.** The person ruled it
   on 2026-12-15, in Crit, on the talk's page: "If I get a Bolt plan
   with 3 units, I should be able to drop one of the units. If there
   are 2 bolts, I should be able to move a unit to a different bolt or
   make a new bolt and move the unit to the new bolt name. This gives
   me flexibility to control how and when stuff gets delivered." They
   do not need renaming: "The way the names come out now with the
   planning agent is pretty good." It need not be built first. Rollway
   already keeps such a change: `v1.ProposalChanged` holds a move to
   another bolt or to a chore, a new bolt, a drop, a rename, and a new
   kind, points or waits, and Rollway's rules judge each one
   (`rollways-rules-judge-each-act-against-the-plan-as-it-stands`). A
   yes takes the proposal as its changes leave it. No command and no
   part of the page lets a member make a change yet.

<!-- vale Blueprints.SoftSales = NO -->
8. **The elaboration is the batch, and narratives are chapters.** The
   person ruled it on 2026-12-15, after the researcher showed how an
   elaboration hands its findings to Boom: "If we have the correlation
   ID, we don't actually need a narrative but what we do need is to be
   able to quickly jump through the claims that got created", and "we
   want to start encouraging them to be created and modified, not just
   always created. That way we can create beautiful design books that
   help explain how the system is meant to work." My design from those
   words:
<!-- vale Blueprints.SoftSales = YES -->
   - **The correlation id is a field of its own.** Every version that
     an elaboration proposes, a claim or a narrative's new version,
     carries the place's correlation id, apart from its origin.
   - **One batch for each elaboration.** Boom computes a batch from each
     correlation id, beside the narrative, ruling and revision batches
     of `proposals-reach-the-person-in-batches-a-narrative-a-ruling-or-a-revision`.
     One accept takes it: `boom accept --correlation <id>`, or one tap
     on its card.
   - **A review walks the batch.** `boom page` opens the batch as one
     review. Left and right jump from claim to claim; up and down walk a
     claim's paragraphs; an amendment shows what it changes
     (`one-cursor-walks-a-review-by-keys-on-every-page`).
   - **Narratives are amended, as chapters of the book.** An
     elaboration amends the narrative that owns each topic it changes,
     and proposes a new narrative only for a topic that no narrative
     owns, with the book's outline amended to place it
     (`the-design-book-follows-the-three-binding-levels`).
   - **Each kind that elaborates declares `proposes`.** The research
     talk kind that this repository declares is one of them. This repository is not
     one of Boom's repositories, so its talks need it registered, an
     owner's act.

```mermaid
flowchart LR
  e["elaboration<br/>correlation id"] --> c1["claims"]
  e --> n["amended narratives<br/>(book chapters)"]
  c1 --> b["one batch for the correlation id"]
  n --> b
  b --> r["one review: ← → claim to claim"]
  r --> a["one accept"]
```

<!-- vale Vale.Terms = NO -->
9. **You navigate back from a claim to what it came from.** The person
   ruled it on 2026-12-15: "Say there was a mockup that was done and
   claims were generated related to that. I want to be able to navigate
   back to that in the user interface." The person, on keeping the two
   apart: "we do want elaborations to be able to have outputs that get
   tracked by Flume and can also be linked by Boom. That's different
   than a correlation ID." A claim's page shows "Made in", the
   elaboration of its correlation id, which opens its batch and its
   drawer, and "Came from", its origins, each of which opens itself
   from the bytes that Boom keeps.
<!-- vale Vale.Terms = YES -->

<!-- vale Vale.Terms = NO -->
10. **The correlation id is not an origin.** The person ruled it on
    2026-12-15: "I'd rather the correlation ID be separate then because
    it's not about origin. It's a different concept and it's used for
    the system, linking, and navigating." The researcher agreed.
<!-- vale Vale.Terms = YES -->

11. **Each version names the intents it serves.** The person asked on
    2026-12-15, "Does the elaboration need to be correlated to the
    intent as well?", and chose, from the researcher's options, that
    each version carries `intents` beside its correlation id. flume
    fills them from the elaboration's launch as `BOOM_INTENTS`, and the
    agent narrows them to the intents that a claim serves. This builds
    `everything-done-for-an-intent-names-it-by-version`, accepted on
    2026-12-10.

12. **An elaboration covers one or more intents.** The person ruled it
    on 2026-12-15, after the researcher found Flywheel's gathered
    elaborations of 2026-09-05: "If you're going to go off and do
    research, an agent can handle multiple ideas and research all of
    them", and "I could have three intents with no elaborations and I
    could gather all of those together into a new elaboration." An
    intent is no container. Curation proposes a gathering of one kind's
    work over several intents, and a member gathers intents with
    `/elaborate`.
13. **An elaboration stacks on the elaborations before it.** The person
    ruled it on 2026-12-15: "You'd want the context and the outputs from
    that elaboration to be the inputs to the next one", and "I think we
    definitely want that concept." Its record names what it stacks on,
    its brief names their correlation ids, and its agent reads their
    accepted findings and artifacts. The earlier ones stay as they are,
    and the thread draws the new bead on a branch off the one it stacks
    on. An intent that an elaboration covers brings its own work: the
    person asked on 2026-12-15, "If we gather an elaborated intent into
    a new elaboration, wouldn't we also have an input of the context
    that came out from that other elaboration?", and chose that the new
    elaboration stacks on the newest elaboration of each line of work on
    each covered intent. Flywheel's design fed each elaboration all of
    its intent's earlier records, from the intent's change directory.
<!-- vale Vale.Terms = NO -->
14. **Rollway keeps each elaboration's life.** The person asked on
    2026-12-15: "They are Flume places but do they live in Rollway?"
    My design: Rollway records an elaboration proposed, answered,
    started with its flume place, and ended, with the intents it covers
    and what it stacks on. flume runs it, and Boom keeps its findings
    by its place's correlation id.
<!-- vale Vale.Terms = YES -->
15. **An elaboration's talk hibernates once idle past its prompt
    cache's lifetime.** The person, 2026-12-15: "we're probably missing
    claims around how elaborations should auto-hibernate so they don't
    stay active forever and use host resources. We had it tied to the
    caching period". The hibernate time is the lifetime of the agent
    account's prompt cache, five minutes or one hour, and a message,
    an answer or notes resume the same session.

## The correlation id, physically

| | Origin | Correlation id | Intents |
|---|---|---|---|
| Says | the files a version came from | the run of work that made the version | why the version exists |
| How many | any number, or none | one, on each version that a place proposes | one or more, or none |
| Set by | the agent, for each version | flume, for the whole place | flume from the launch; the agent narrows them |
| Read by | a reader who opens an artifact | the batch, the accept, flume's wait, the notes, navigation | planning, and what an intent led to |

The correlation id is the place's id in flume's store, with its
repository and name for people to read. It is a field of Boom's
`Proposed` event beside the claim, in a new version of Boom's store.
The origin list keeps files, commits and prototypes, and no
elaboration.

```json
{ "act": "propose",
  "correlation": { "place": "8582483ba23ccfa3592caa6cab768bee",
                   "repository": "boomdrive-cloud",
                   "name": "elaboration--how-a-report-is-written" },
  "intents": [ "a-member-reads-a-weekly-report@4c1e9a07b2d3" ],
  "claim": { "name": "a-report-names-its-reader", "kind": "decision",
             "origin": [ { "file": { "name": "report-mockup.html", "fingerprint": "9f86d081884c7d65…" } },
                         { "git": { "repository": "boomdrive-cloud", "commit": "350b9a608…",
                                    "path": "design/research/2026-12-14-reports.md" } } ] } }
```

| Step | Who | Built or new |
|---|---|---|
| The step declares `proposes = [...]` in its kind | the kind | built key; each elaboration kind and this repository's research kind declare it |
| The agent's session gets `BOOM_CORRELATION=<place id>` | flume | new |
| `boom propose` writes it as the version's `correlation`; the agent names each artifact with `--origin <file>` | boom | new field, in a new version of Boom's store |
| The agent's session gets `BOOM_INTENTS` from the launch; `boom propose` writes them as `intents`, and `--intent` narrows them | flume and boom | new field, in the same new version |
| A claim's page shows "Made in" and "Came from", each opening what it names | boom and the drive page | new: `boom page` shows each origin as text, and a kept file as the command that prints it |
| Boom groups each waiting version with one correlation id into one batch | boom's judge | new |
| `boom page --correlation <id>`: one review, left and right from claim to claim | boom | new |
| `boom accept --correlation <id>`: one `Accepted` entry for every version | boom | new option; `Accepted` already lists `versions` |
| `boom wait --correlation <id>` ends the step; a send back resumes it with the notes | flume and boom | built with `--origin`, moves to `--correlation` |

Boom's store takes one new version, for the `Proposed` event's
`correlation` and `intents`. No other store's schema changes.

## What the person accepted in Boom

The researcher proposed the talk's design to Boom on 2026-12-15 as new
versions of the six chapters of the design book that own its topics.
The person accepted all six with their claims, 26 versions, in one
signed entry, 5695, on 2026-12-15:

```console
$ boom accept rollway-the-familys-planning-tool@e536d0b51425 how-an-intent-enters-inception-and-which-path-it-takes@8b3a44e4ce59 how-a-member-gets-work-from-rollway-and-a-crew-drive-moves-into-it@5aad335ba2bb the-design-book-and-its-context-map@5c7f26646d7c a-proposals-round@06f672f1f39a flumes-hibernation-and-telemetry@61576b70554d --drive 32eaa027-ca86-8bc8-aaa8-f77481c0a7c1
```

| Chapter | The talk's claims it includes |
|---|---|
| `rollway-the-familys-planning-tool@e536d0b51425` | `a-planning-run-plans-new-work-by-reasoning-and-changed-work-by-cheap-packets@d65d32e41037` (supersedes `a-planning-run-is-one-kind-whose-stages-climb-the-ladder`), `a-planning-runs-code-writes-each-act-and-a-clash-reaches-the-larger-model@37bab4e96358`, `a-claim-becomes-any-number-of-units-and-a-unit-makes-any-number-of-claims-hold@9c602e3345b5`, `a-planning-run-gives-each-due-claim-work-or-says-why-it-needs-none@cc7348a8c12b`, `a-member-shapes-a-waiting-proposal-before-answering-it@1d88a172b504`, `an-accept-of-an-elaborations-findings-asks-for-work@299ef317ed98`, `rollway-keeps-each-elaborations-life-and-the-place-that-runs-it@3f52cc4f9625` |
| `how-an-intent-enters-inception-and-which-path-it-takes@8b3a44e4ce59` | `an-elaboration-covers-one-or-more-intents-and-curation-gathers-them@35ade8b1152e`, `an-elaboration-stacks-on-the-elaborations-before-it@fe9811ddd637`, `a-version-names-the-intents-it-serves-beside-its-correlation-id@38c21bf3d7f7`, the accept, the planner and the Rollway record decisions |
| `how-a-member-gets-work-from-rollway-and-a-crew-drive-moves-into-it@5aad335ba2bb` | `a-waiting-rollway-proposal-is-a-rail-card-and-a-bolt-plan-card@b343f4035a7d`, the accept and the planner decisions |
| `the-design-book-and-its-context-map@5c7f26646d7c` | `each-repository-has-a-default-context@569c64997c92`, `a-claims-page-opens-the-elaboration-and-each-artifact-it-came-from@cb24407be0a0` |
| `a-proposals-round@06f672f1f39a` | `a-version-carries-the-correlation-id-of-the-place-that-proposed-it@bdeefb107c5f`, `proposals-reach-the-person-in-batches-a-narrative-a-ruling-or-a-revision@5a14d2cb34ad`, `an-elaboration-amends-the-narrative-that-owns-each-topic@6dd2f8bd2dc1`, `a-claim-links-to-its-origin@ed05d8b9ce1d`, `origin-and-source-name-the-links-of-a-claim@a33893655e6d`, `an-elaboration-is-a-flume-kind-that-proposes-claims-to-boom@7ea5206fdf38` |
| `flumes-hibernation-and-telemetry@61576b70554d` | `an-elaborations-talk-hibernates-once-idle-past-its-prompt-caches-lifetime@5af3791738ef` |

The planner decision changes
`a-planning-launch-reads-the-drive-only-through-its-brief`: the session
also reads Boom's accepted claims on its host by version. That rule's
revision is owed, and goes to the design agent.

## The path

```mermaid
flowchart TD
  e["an elaboration runs on a host"]:::built --> p["it proposes decisions and rules to Boom"]:::built
  p --> a["you accept them"]:::built
  a --> d["each repository they cover is due"]:::proposed
  d --> r["a planning run starts with its brief"]:::proposed
  r --> w["one planning session writes the work; code checks it"]:::proposed
  w --> c["Rollway's store copies to Boomdrive Cloud"]:::built
  c --> s["a rail card and a Bolt plan card"]:::proposed
  s --> y["you answer at the terminal"]:::built
  classDef built fill:#e6efe1,stroke:#3d6b35,color:#0e1116
  classDef proposed fill:#fdf1dc,stroke:#9a6a12,color:#0e1116
```

## Where `/chore`, `/fix` and intents join

```mermaid
flowchart LR
  chore["/chore or /fix<br/>in the palette"] --> launch["launched at once<br/>on one repository"] --> board["the board's Construction column"]
  intent["/intent"] --> cur["curation proposes an intent"] --> acc["you accept it in Boom"] --> due["its next elaboration is due"]
  due --> plan["the planning session proposes the elaboration"] --> yes["your yes"] --> elab["the elaboration runs"]
  elab --> acc2["you accept its rules"] --> work["the planning session proposes the work"]
```

- `/chore` and `/fix` sit beside the path. They launch at once, as the
  person chose on 2026-12-15 (the proposed version of
  `work-starts-from-an-accepted-intent`), and no proposal holds them.
- Intents join in front of the path, in the second slice. The same
  planning session proposes an intent's next elaboration and, after
  the elaboration's accept, its work, so the person sees both as
  proposals in the same two places.

## The pieces of the first slice, in order

My proposal. Each piece names its repository and any change to a
store's schema.

| # | Piece | Repository | What already stands | Schema change |
|---|---|---|---|---|
| 1 | The research elaboration kind, packaged with Boomdrive's own kinds: its talk hibernates past the prompt cache's lifetime, and its last step declares `proposes`, so each finding carries the place's correlation id | boomdrive-cloud | flume's wait on a proposing step (built); elaborations run from a kind each launch carries | Boom's store: the `Proposed` event's `correlation` |
| 2 | An accept of an elaboration's versions makes each repository they cover due, with the reason `asked` linked to the elaboration, and the cloud launches the planning run with its brief | boomdrive-cloud | the cloud's copy of Boom's store (built); the queued unit that launches each planning run with a brief | the cloud's drive store keeps each due repository and the ask behind it |
| 3 | The planning run's new-work step: one reasoning session, on Opus, reads the constitution, the context map, the elaboration's explanation, the plan and the code, and writes the work whole; code checks that every due rule has work or says why not | rollway | the brief, the walk's finding of what is due, the checks of Rollway's rules, the draft form and the store (built) | Rollway's store keeps, with a proposal, each due rule that needs no work and why |
| 4 | The host holds Rollway and its plan kind, and takes the planning launch | boomdrive | the broker's launches (built); the release of every tool before the trial drive | none |
| 5 | The drive page draws each waiting proposal as a rail card and a Bolt plan card that open one drawer with the sheet, each unit's outcome among it | boomdrive-cloud | the page's copy of Rollway's store (built); the design system's proposal card | none |

The person answers the proposal at the terminal with `rollway approve`
and their security key, which is built.

## The later slices

My proposal, in order. The plan sets the order; the page names what
each slice adds.

1. **Intents in front, gathered and stacked.** Rollway's elaboration
   record, with its intents, what it stacks on, its place and its end;
   `/intent`, curation's proposal and its gatherings, the person's
   accept in Boom, the planning session proposing the intent's next
   elaboration, and the person's yes launching it.
2. **Each repository is a context by default.** Boom gives each
   repository it holds a context that owns every path no narrower
   context of that repository owns. The context map then always has a
   context for each repository, and a relationship between two
   repositories is a relationship between their contexts. The drive's
   store holds no context today.
3. **Changed work by the packets of 2026-11-15.** Code walks the graph
   from a changed rule to each bolt that covers it, and a cheap model
   answers one packet for each bolt, in that design's layout. It takes
   the place of the built walk's question for each queued unit.
4. **Boom's check of each rule in each repository,** as the research
   `2026-12-07-where-each-claim-stands-in-each-repository` designs it,
   which adds "does not hold here" as a reason a repository is due.
5. **Shaping a proposal before the answer:** drop a unit, move a unit
   to another bolt, or make a new bolt and move units into it, at the
   terminal and in the drawer. Rollway's store and rules hold each
   change already.
6. **The one-tap answer on the drive page,** as accepted in
   `a-member-answers-a-proposal-on-the-drive-page-in-one-act`.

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
- The planning design of 2026-11-15: boom
  `design/research/2026-11-15-planning-and-boom-storage/`, its files
  `01-planning-pipeline.md`, `02-decision-graph.md` and
  `03-agent-context-packets.md`; boom `interview.md`, "Reconciliation
  across repositories"; boom `design/narrative.md`, sections 3 and 5.
  Boom holds it as `code-finds-a-cheap-model-answers-and-a-larger-model-takes-what-clashes`.
  The research of 2026-12-10 gave the cheap model the question of new
  work as well: `2026-12-10-how-a-planning-tool-plans-bolts-and-owns-the-planning-store.md`,
  its section on the ladder.
- The drive's store holds no context and no relationship: `boom query
  --repository boom` on 2026-12-15 gives 108 invariants, 203 decisions,
  21 terms, 2 assumptions, 41 narratives and 1 outline. No rule on
  Boom's, the cloud's or Rollway's main makes a repository a context.
- Boom's reading of each rule in each repository is designed in the
  research `2026-12-07-where-each-claim-stands-in-each-repository`
  (not landed) and not built.
