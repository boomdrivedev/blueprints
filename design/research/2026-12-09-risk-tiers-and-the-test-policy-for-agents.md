# Risk tiers and the test policy for agents

A research talk, 2026-12-09, held with the person by the design agent's
researcher.

## What this designs

You say how much each part of a repository matters: `low`, `standard` or
`critical`. That one choice tells agents which test each change needs,
and which checks run before merge, before release and after it. Boom
reads, part by part, whether those checks exist, and each gap becomes
a signal the planner turns into a proposal. The first version is one
you or a new developer set up in an afternoon.

## Where things stand

Read on main of each repository and in Boom on 2026-12-09.

| What | State | Where it was read |
|---|---|---|
| A test is sorted by what it touches: logic alone, a contract with a stand-in and the real thing, the shipped program, or a real service | decided, accepted | Boom: `logic-is-tested-as-units-and-few-tests-run-the-binary` |
| A bolt's checks before merge run the logic and contract tests; main's add the program tests; no merge check reaches a real service | decided, accepted | Boom: `a-bolts-gate-runs-the-unit-and-seam-tiers-and-mains-gate-adds-the-binary-tier` |
| Every branch of every Boomdrive repository requires format, lint and type checks alone, and no test runs at merge | built, on your word of 2026-12-03 | `.config/sluice.toml` on main of sluice, timber, flume, boom and boomdrive-cloud |
| Each test task carries a tag for its layer, run by hand; the names differ by repository (`check-fast`, `check-tools`, `check-e2e`, `check-host`, `check-live`) | built | `.moon/workspace.yml` on main of the same repositories |
| A test names the rule it proves, and the rule shows whether its tests passed where it merged | decided, accepted; not built: no test names a rule, and Boom has no command that reads one | Boom: `a-rule-is-proven-by-the-tests-named-for-it`; `boom --help` |
| A pattern lives in code that agents call, such as a test kit, stand-ins and libraries, and no merge check holds it | decided, accepted | Boom: `a-pattern-lives-in-code-that-agents-call` |
| Boom gives an agent the rules of a part the first time it edits a file in that part | built | Boom: `the-first-edit-in-a-context-gives-its-rules`; `boom hook` |
| A part of a repository is a named set of folders and files in Boom; only sluice has any, three of them | built | `boom query --repository` for each repository |
| timber's release policy can ask for a test's signed result before a version moves to a channel | decided | blueprints `design/timber/requirements.md`, clauses 116 and 134 |
| A release rolled out a step at a time, with an automatic step back | nothing in the family; the cloud keeps each release readable by the one before it, so a step back works | Boom: `a-release-never-drops-what-the-one-before-reads` |
| A fix of a failure under load is proven by a test that forces the order the load made | decided, accepted; a newer version waits on you | Boom: `code-behaves-correctly-under-load` |
| Risk tiers, a policy for each tier, and a reading of gaps | proposed only | your notes of 2026-12-09 |
| In this place, Boom gives the agent nothing: its drive setting names a store that does not exist | read | this place's environment; `boom show` answered "no store" |

Two things in the table shape the design. First, most of "which test
each change needs" is already decided in Boom, for Boomdrive's own
tools; the policy below generalises it and adds the tiers. Second, no
test runs at merge today, by your word, so every Boomdrive repository
is, in effect, at `low`.

## The words

Your notes and the family use different words for the same things.
This page uses the third column.

| Your notes | The family today | This page |
|---|---|---|
| risk tier | nothing | risk tier: `low`, `standard`, `critical` |
| bounded context | Boom's context: a named set of folders and files | part |
| agent loop | the checks an agent runs in its own copy before it sends work | the agent's own checks |
| merge (sluice) | sluice's checks on a bolt's branch and on main | checks before merge |
| deploy (timber) | timber's release policy: what a version carries before it moves from beta to stable | checks before release |
| production | nothing | after release |
| unit test | Boom's "unit tier"; the `check-fast` tag | logic test |
| (none) | Boom's "seam tier" | contract test |
| subcutaneous end-to-end with fakes | Boom's "binary tier"; `check-e2e` or `check-tools` | program test |
| Playwright UI | nothing | browser test |
| post-deploy | Boom's "live tier", which no merge check runs | release test |

Boom's accepted test claims already say "tier" for the sorts of test.
With risk tiers beside them, one word would mean two things. The
repositories' own files already call them layers, so the test claims'
words change from "tier" to "layer"; their names stay, since a claim's
name is for life.

## 1. Two questions

How much a part matters is yours to say. How well it is protected is
read from what runs.

```mermaid
flowchart LR
  you["you: how much it matters"] --> boom["Boom keeps it"]
  boom --> agent["agent: the test this change needs"]
  agent --> checks["checks run what the tier asks"]
  checks --> read["Boom reads each part"]
  read --> signal["a gap: a signal"]
  signal --> plan["proposal"]
  plan --> you
```

## 2. Where a risk tier is set

| Option | How | What it costs |
|---|---|---|
| **A. In Boom (recommended)** | the tier is a word on a part and on a repository; it counts once you accept it | Boom: parts and repositories carry the word |
| B. In a file of the repository | a tag on each project in the task runner's files | an agent can lower a tier in a commit |
| C. On Boomdrive Cloud | a setting of the drive | Boom then depends on the cloud |

A tier is a decision about how much something matters, which is
yours. Boom keeps decisions, only you accept them, and it already
holds each part with its folders. Boom stays useful with no flume and
no cloud, so the tier works there too.

Three rules make every file have exactly one tier:

- A repository that names no tier is `standard`.
- A file in no part takes its repository's tier.
- A file in two parts takes the higher tier.

## 3. Which test each change needs

| The change | The test it needs | Tiers |
|---|---|---|
| Logic added or changed | a logic test of what it does, through its public call, never of its insides | all |
| A rule that holds for every input | one test that generates the inputs | all |
| A new input, or a new way to refuse one | one more case in that input's table | all |
| A fix | a test that fails before the fix and passes after it | all |
| A failure that shows only under load | a test that forces the order the load made | all |
| A new outside service, or its stand-in | that service's contract tests, run against the stand-in and the real one | `standard`, `critical` |
| A new command or endpoint | one program test of its main path | `standard`, `critical` |
| A new journey a person relies on in a page | one browser test | `critical` |
| Upkeep that changes no behaviour | no new test | all |
| A page of text | no test, ever | all |

One test proves each behaviour. A test that proves what another test
proves goes.

## 4. What runs at each step, by tier

```mermaid
flowchart LR
  own["agent's own checks"] --> merge["before merge"]
  merge --> release["before release"]
  release --> after["after release"]
  low(["low"]) -.-> merge
  std(["standard"]) -.-> release
  crit(["critical"]) -.-> after
```

| Step | `low` | `standard` | `critical` |
|---|---|---|---|
| The agent's own checks, before it sends work | format, lint, types, and the logic tests of what it changed | the same | the same |
| Before merge, by sluice | format, lint, types | a bolt adds logic and contract tests; main adds program tests | as `standard`, and main adds browser tests |
| Before release, by timber | none | stable waits for a release test passed where beta runs | the same |
| After release | none | none | the release rolls out a step at a time and steps back on its own when a health check fails |

The release test reaches a real running copy. The accepted rule says
no check runs one, so its words narrow to "no merge check runs one".

## 5. How an agent gets the policy

| Option | How | What it costs |
|---|---|---|
| **A. Boom, at the first edit (recommended)** | the hook already gives a part's rules at the first edit in it; it also gives the rules of that file's tier | Boom: a rule can bind a tier, and the hook picks by the file's tier |
| B. flume, in each brief | flume adds the policy to each stage's prompt | every agent gets every tier's policy; an agent outside flume gets none |
| C. The planner, in each unit | the planner writes the tests a unit needs into its outcome | a fix or a chore with no plan gets nothing |

The first edit is where an agent decides which test to write, so A
puts the policy there. C adds to A later, once the planner reads the
tiers.

## 6. How Boom reads whether a part is protected

| Option | What happens on a gap | What it costs |
|---|---|---|
| **A. A reading (recommended)** | Boom shows each part yes or no; each no is a signal, and nothing waits on it | Boom: one reading, run after each merge |
| B. A merge check | the merge is refused until the gap is closed | a check of patterns, which your rules refuse |

A matches two rules you hold: no merge check holds a pattern, and no
test runs at merge today. What Boom reads is setup, which checks run
where, so a gap is work to plan rather than an agent's mistake to
catch.

For each part, the reading asks two things:

1. **Each step its tier asks for has its checks.** Boom reads sluice's
   policy file, the layer tags of the part's test tasks, and timber's
   policy file.
2. **Each rule of the part has a test that names it.** A test names
   its rule on one comment line above it, `proves: <rule name>`, in
   the language's own comment form.

Your notes asked that each new test carry its layer and its rule.
A test's layer is the task it lives in already, so a second tag
repeats it. And rules with no test say how well a part is protected,
where tests with no tag only say that tags were written.

One reading needs the layer tags named the same in every repository.
The names follow the layers: `check-static`, `check-logic`,
`check-contract`, `check-program`, `check-live`.

## 7. Starting on Boomdrive's own repositories

No test runs at merge in any Boomdrive repository, by your word of
2026-12-03. Any part set above `low` shows a gap.

| Option | How | What it costs |
|---|---|---|
| **A. One repository first (recommended)** | timber, whose tests were cut down first, at its real tiers; its gaps become one proposal to bring its tests back at merge, which you approve or refuse | one repository's tests return, on your yes |
| B. Every repository at its real tiers | the planner holds every gap until you bring tests back | many held signals |
| C. Every repository at `low` | raising a part's tier is how you bring its tests back | the tier then says what runs, not how much a part matters |

A has the same shape as a new developer's start: one repository, two
or three parts, and each set of tests that returns is one you approved.

## 8. The first version

The policy is off until a person turns it on for a drive. Turning it
on is two acts: accepting the policy's rules in Boom, and setting the
tiers.

```mermaid
flowchart LR
  on["accept the policy"] --> tiers["set two or three tiers"]
  tiers --> weeks["agents follow it for two weeks"]
  weeks --> reading["turn on the reading"]
  reading --> signals["gaps become signals"]
```

The work, by repository:

| Repository | Work |
|---|---|
| boom | a part and a repository carry a risk tier; `standard` where none is set; each file gets one tier by the three rules in section 2 |
| boom | a rule can bind a tier; the hook gives a file's tier rules with its part's rules at the first edit, and the repository's tier rules at session start |
| boom | the reading of section 6, run after each merge, each no a signal |
| Boom's claims | the policy of sections 3 and 4 as rules, the words "tier" to "layer" in the test claims, and the narrowed rule on real services |
| each repository | the layer tags renamed to the five names in section 6 |
| timber | its tiers set, then its gaps planned like any signal |

Later: Boom proposing parts and tiers on a first run, measures of speed
and flaky tests at each step, a map of parts coloured by their gaps,
export of the readings to Datadog first and then other catalogues
(your decision), tests written apart from the code and kept from the
agent that changes it in a `critical` part, and mutation testing.

## Decided in this talk

Nothing yet.
