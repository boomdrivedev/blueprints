# Risk tiers and the test policy for agents

A research talk with the person, held by the design agent's researcher.
It opened on 2026-12-09 and continued on 2026-12-13.

## What this designs

You set a risk tier on each repository: `low`, `standard` or
`critical`. Later, you can also set one on a bounded context inside a
repository. The tier picks the required checks and the policy at every
gate a change passes through: the agent's own run, the merge into a
bolt, the merge onto main, beta, stable and the deploy. It is the same
gate you approved on 2026-12-11, with a preset for each tier. Boom
gives an agent the tests its change needs at the first edit. Boom also
judges whether each repository's gates match its tier, and planning
plans each gap like any other rule that does not hold. The design also
says which tests leave deneb and where they run. A new developer can
set up the first version in an afternoon.

Each step below is marked **built**, **decided** (accepted in Boom or
ruled by you, not built) or **my proposal**. The last section says
where each fact was read.

## Terms

The page uses the words of software delivery and testing. Each is
defined once here.

| Term | Meaning | The family's name for it today |
|---|---|---|
| **Risk tier** | How much harm a fault can do: `low`, `standard`, `critical` | nothing |
| **Bounded context** | A named set of folders and files with one model | Boom's context |
| **Gate** | What a promotion requires: required checks, a policy, approvers | sluice's branch policy; timber's acceptance, channel and installation policy |
| **Required checks** | Checks that must pass on the artifact | sluice `required`; timber `require` |
| **Policy** | `auto`: promoted once its checks pass. `manual`: an approval is needed as well | timber's channels and installations |
| **Pre-submit checks** | The checks an agent runs in its own worktree before it submits | the gate's checks, run in the worktree, signed by the host |
| **Test layer** | What a test touches: static, unit, contract, end-to-end, UI, smoke | Boom's "tier" in its test claims; moon's `check-*` tags |
| **Canary** | One installation takes a version before the rest | timber's `after` between installations |
| **Soak** | A version runs on an environment for a time with nothing sent back | timber's "an environment ran the version for a time" |
| **Quarantine** | A flaky test leaves the required checks until its fix lands | nothing |
| **Signer** | Whose signature makes a result count at a gate, and for which systems | sluice's `[signers]`; deneb signs as `sessions` |
| **Pool** | Machines outside the hosts that take a gate's runs | sluice's `[pools]`: GitHub's runners, CodeBuild |

### The test layers

| Layer | What it touches | Boom's word | moon tag today |
|---|---|---|---|
| static | nothing runs: format, lint, types | none | `check-static` |
| unit | one crate's logic, through fakes; no process, no network, a paused clock | unit | `check-fast` |
| contract | one adapter's suite, run against its fake and the real thing | seam | `check-fast` |
| end-to-end | the shipped binary with its real local tools; outside services faked | binary | `check-tools`, `check-e2e`, `check-binary` |
| UI | a person's journey in a real browser | none | `ui:test`, `ui:paint` |
| smoke | a deployed installation or a real outside service | live | `check-live`, `check-site-live` |

"Tier" stays for risk. Boom's test claims change their word "tier" to
"layer", and seam, binary and live to contract, end-to-end and smoke.
Their names stay, since a claim's name is for life.

## Where it stands

Read on main of each repository and in Boom on 2026-12-13.

| What | State | Where |
|---|---|---|
| Every promotion has one gate: required checks, a policy `auto` or `manual`, and approvers | decided, accepted | Boom: `every-promotion-passes-one-gate` |
| Each repository's beta takes each landing. A tool's stable follows once its slower suite passes. Where other people take stable, it waits for your approval | decided, accepted | Boom: `beta-takes-each-landing-and-stable-waits-where-others-take-it` |
| A channel's policy can require approvals, a suite passed on an environment, or a time run on an environment with nothing sent back | decided, accepted; the keys are settled on timber's draft docs | Boom: `stable-moves-once-every-requirement-of-its-policy-holds` |
| One installation can wait for another (`after`) | built | timber's `[installations]`; Boom: `a-pushed-machines-report-is-a-claim-beside-its-version` |
| A test's layer is what it touches. Few tests run the binary | decided, accepted | Boom: `logic-is-tested-as-units-and-few-tests-run-the-binary` |
| A bolt's gate runs unit and contract tests. Main's gate adds end-to-end. No gate runs smoke | decided, accepted | Boom: `a-bolts-gate-runs-the-unit-and-seam-tiers-and-mains-gate-adds-the-binary-tier` |
| No test runs in any merge gate | built, on your word of 2026-12-03 | `.config/sluice.toml` on main of sluice, timber, flume, boom and weir: `required = ["#check-static"]` |
| boomdrive-cloud's main gate also runs its end-to-end tests | built | `.config/sluice.toml` on boomdrive-cloud main: `["#check-static", "#check-binary"]` |
| A flaky test reads as the branch's policy says | built | sluice's `flaky = "fail"` on each branch; Boom: `a-flaky-key-reads-as-the-policy-says-whatever-came-first` |
| An agent's own signed pass counts at the gate when the task's key matches, while deneb's signer may claim the run's system | built | sluice's `trust = ["sessions"]`; Boom: `a-bolts-gate-runs-the-unit-and-seam-tiers-and-mains-gate-adds-the-binary-tier` |
| A signer with `systems = []` claims no run, and nothing it signs counts | built | Boom: `a-signer-with-no-systems-claims-no-run`; sluice `crates/sluice-core/src/policy.rs`, `may_claim` |
| A gate names the systems on which each required check must pass | built | Boom: `a-pass-on-one-system-never-stands-for-another` |
| The family's checks move to a pool, GitHub Actions first | decided, by you on 2026-11-16 | ops' review of the Actions pool, 2026-12-13 |
| The lead gives a run to a pool only when no live host has room for it | built | Boom: `a-pool-gets-a-run-only-when-no-live-host-has-room` |
| The flake's Linux checks run on GitHub's runners through sluice's pool | decided, by you on 2026-12-11 | blueprints: the release-gating page |
| Agents run every test layer by hand on deneb, browser runs among them | built; no gate requires a test, so a pool takes none of it | ops' review of the Actions pool, finding 1 |
| A failure under load in a test a change does not touch is filed for this policy, and fixed in the code that fails | decided, accepted | Boom: `a-known-failure-outside-a-change-does-not-block-its-archive`, `code-behaves-correctly-under-load` |
| A pattern lives in code that agents call, and no gate checks it | decided, accepted | Boom: `a-pattern-lives-in-code-that-agents-call` |
| Boom judges each claim in each repository it binds. Planning plans each repository from what does not hold there | decided, accepted | Boom: `planning-plans-each-repository-from-what-does-not-hold-there` |
| A rule is proven by the tests named for it | decided, accepted; no test names a rule | Boom: `a-rule-is-proven-by-the-tests-named-for-it` |
| Boom gives an agent a context's rules at its first edit in that context | built | `boom hook` |
| Bounded contexts in Boom | built; only sluice has any, three of them | `boom query` for each repository |
| Test tasks carry a tag for their layer, named differently in each repository | built | each repository's `moon.yml` files |
| Automatic rollback | nothing in the family; the cloud keeps each release readable by the one before it | Boom: `a-release-never-drops-what-the-one-before-reads` |
| Risk tiers, their presets and the reading of gaps | my proposal | this page |

So every Boomdrive repository is at `low` in effect, apart from
boomdrive-cloud's main. And each tier below is a shape the family has
already decided: `low` is your rule of 2026-12-03, `standard` is the
release path of 2026-12-11 with unit tests at merge, and `critical` is
the full test design of 2026-12-03.

## 1. A risk tier is a preset over the one gate

```mermaid
flowchart LR
  pre["pre-submit"] --> bolt["merge<br/>bolt"] --> main["merge<br/>main"] --> beta["beta"] --> stable["stable"] --> deploy["deploy"]
  classDef g fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class bolt,main,stable,deploy g
```

The tier fills in each gate (my proposal):

| Gate | `low` | `standard` | `critical` |
|---|---|---|---|
| Pre-submit, in the agent's worktree | static; unit of affected projects | the same | static; unit and contract of affected projects |
| Merge into a bolt | static | static, unit | static, unit, contract |
| Merge onto main | static | static, unit | static, unit, contract, end-to-end |
| beta | `auto` on each landing | the same | the same |
| stable | `auto` | `auto`, once contract and end-to-end pass in CI on the beta version | `manual`: your approval, once UI passes and beta has soaked on your machines |
| Deploy | `auto` | `auto` | canary: one installation first, the rest `after` it; a smoke test on each |
| A flaky test reads as | pass | fail | fail |

Merge stays fast at every tier. An agent runs the unit tests of what it
changed before it submits, and sluice counts that signed pass when the
key matches, while deneb's signer may claim deneb's system (section 2).
So unit tests at merge cost the host almost nothing. The
slower layers gate stable, where the release path you approved on
2026-12-11 already puts a tool's slower suite.

### timber at `standard`, as configuration

```toml
# timber/.config/sluice.toml
[branches."bolt/*"]
required = ["#check-static", "#check-unit"]   # built key; check-unit is the renamed tag
flaky    = "fail"                             # built
trust    = ["sessions"]                       # built: the agent's signed pass counts

[branches.main]
required = ["#check-static", "#check-unit"]
flaky    = "fail"
trust    = ["sessions"]
```

```toml
# timber/.config/timber.toml (my proposal; the keys follow the 2026-12-11 examples)
[acceptance]                        # beta: each landing, with sluice's verdicts
require = [
  { kind = "verdict", check = "#check-static", signers = ["sluice"] },
  { kind = "verdict", check = "#check-unit",   signers = ["sluice"] },
]

[channels.timber.stable]
policy  = "auto"
require = [
  { kind = "verdict", check = "#check-contract", signers = ["ci"] },
  { kind = "verdict", check = "#check-e2e",      signers = ["ci"] },
]
```

At `critical`, stable's policy is `manual` with you as approver, its
`require` adds `#check-ui`, and it adds the soak requirement, a time
that beta ran on deneb with no failed deploy and no move back. Its key
is settled on timber's draft docs, as the accepted decision says.

```console
$ timber follow                                       # built; output illustrative
stable → v0.17.0 waits: #check-e2e by ci: missing
```

## 2. What leaves deneb, and where it runs

No gate requires a test today, so agents run every test layer by hand
on deneb, browser runs among them. A pool that takes only the gates'
runs moves none of that. The load to move is the slow layers, run
whole, not the static checks.

```mermaid
flowchart LR
  subgraph D["deneb"]
    agent["agent<br/>static · unit"] --> gate["gate<br/>replays"]
  end
  subgraph G["GitHub's runners"]
    ci["main's CI<br/>contract · end-to-end · UI"]
  end
  gate --> merged["merged"] --> ci --> stable["stable"]
  classDef g fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class ci g
```

| Layer | Where it runs | When |
|---|---|---|
| static, unit, of the projects a change touches | deneb, in the agent's worktree; the gate counts that pass | before submit |
| one slow test the agent wrote or changed | deneb, that test alone | before submit |
| contract, end-to-end and UI, whole | GitHub's runners, in main's CI after the merge | before stable |
| end-to-end at `critical` | GitHub's runners, through sluice's pool, as a required check | at merge onto main |
| smoke | each installation, after its deploy | after deploy |

No agent runs a whole slow layer on deneb.

| Option | What leaves deneb | Cost |
|---|---|---|
| **A. Slow layers to main's CI (my recommendation)** | every whole run of contract, end-to-end and UI | the slow layers answer after the merge, before stable |
| B. Every gate run to the pool, deneb's signer at `systems = []` | the gates' static checks alone | nothing deneb signs counts, so the pool runs each agent's checks again; the slow layers stay on deneb |
| C. Slow layers into the merge gate, through the pool | the slow layers, at merge | tests return to merge, against your rule of 2026-12-03; each merge waits on GitHub's queue, five macOS jobs at once on Free and Team |

A runs each check once, where its cache is warm, and keeps your rule
of no slow tests at merge. GitHub's Linux runners cost nothing on a
public repository. The pool keeps the work it was decided for: runs on
a system deneb is not, such as the flake's Linux builds, and the
`critical` end-to-end check.

```toml
# timber/.config/sluice.toml
[signers.sessions]                  # deneb
ssh     = "deneb ssh-ed25519 AAAA… sluice deneb"
systems = ["macos-arm64"]           # built key: deneb's passes count; never []
```

```yaml
# timber/.github/workflows/release.yml (my proposal; the 2026-12-11 examples call its signer `ci`)
on:
  push:
    branches: [main]
jobs:
  slow:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
      - run: devenv shell -- moon run '#check-contract' '#check-e2e'
      # then the verdicts, signed by this job's GitHub identity, which stable requires
```

Two things from ops' review change the policy, and each waits on ops'
card, not on this talk:

- **boomdrive-cloud is private.** Its minutes are billed, and signing
  on a private repository needs a paid GitHub plan. Where its slow
  layers run waits on that choice: Enterprise Cloud, a public
  repository, or CodeBuild on Linux.
- **The tested code can write its own report.** A pass from a run is
  only as good as that run's report. At `critical`, your approval of
  stable stays the backstop until sluice signs a verdict that the
  tested code cannot write.

## 3. Where a tier is set

| Option | How | Cost |
|---|---|---|
| **A. In Boom (my recommendation)** | a repository's tier is one of its settings, which an owner signs, as `--session` is today; a context's tier is part of the context, which you accept | Boom: one setting and one field |
| B. In the repository's files | a tag in each `moon.yml` | an agent can lower a tier in a commit, and nothing notices |
| C. On Boomdrive Cloud | a setting of the drive | Boom then needs the cloud |

A tier says how much something matters, which is your call. Boom keeps
your calls, and it works with no cloud. The gate files still say what
runs, since sluice and timber read them. Boom judges whether they match
the tier (section 6).

```console
$ boom repo set timber --tier standard --key …        # my proposal
timber: tier standard, signed by chuck
```

Each file gets one tier:

- A repository with no tier gets the test rules every tier shares
  (section 4), and no preset for its gates.
- A file in no context takes its repository's tier.
- A file in two contexts takes the higher tier.

### Contexts, after the first version

A merge gate covers a whole branch, but a tier can differ by context.
moon already selects tasks by tag, so a test task carries its layer
tag and the gate tag its context's tier asks for. The gate files then
require gate tags, the same in every repository:

```yaml
# sluice/crates/sluice-core/moon.yml, in a critical context (my proposal)
tasks:
  test:
    tags: [check-unit, gate-bolt]
  end_to_end:
    tags: [check-e2e, gate-main]
```

This needs no new syntax in sluice or timber. Only sluice has contexts
in Boom, so the first version sets tiers on repositories alone.

## 4. Which test each change needs

| The change | The test it needs | Tiers |
|---|---|---|
| Logic added or changed | a unit test of what it does, through its public call, never its insides | all |
| A rule that holds for every input | one property-based test | all |
| A new input, or a new way to refuse one | one more row in that input's table-driven test | all |
| A fix | a regression test that fails before the fix and passes after it | all |
| A failure that shows only under load | a test that forces the order the load made | all |
| A new outside service, or its fake | that adapter's contract suite, run against the fake and the real service | `standard`, `critical` |
| A new command or endpoint | one end-to-end test of its main path | `standard`, `critical` |
| A new journey a person relies on in a page | one UI test | `critical` |
| A chore | no new test | all |
| A page of text | no test, ever | all |

One test proves each behavior. A test that proves what another test
proves goes.

## 5. How an agent gets the policy

| Option | How | Cost |
|---|---|---|
| **A. Boom, at the first edit (my recommendation)** | the hook already gives a context's rules at the first edit; it also gives the rules of the file's tier | Boom: a rule can bind a tier; the hook picks by the file's tier |
| B. flume, in each brief | the policy goes into each stage's prompt | every agent gets every tier; an agent outside flume gets nothing |
| C. Planning, in each unit | the unit's outcome names the tests it needs | a fix or a chore with no plan gets nothing |

The first edit is where an agent picks its test, so A puts the policy
there. C adds to A once planning reads tiers.

## 6. How a gap becomes work

The presets of section 1 are rules in Boom, one for each tier. Boom
already judges each rule in each repository it binds (decided), and
planning plans each repository from what does not hold there
(decided). So a gap needs no new path:

```mermaid
flowchart LR
  tier["tier<br/>Boom"] --> rule["tier's rules"]
  rule --> judge["judged at<br/>each head"]
  judge -->|"holds"| ok["nothing"]
  judge -->|"does not hold"| plan["planning"]
  plan --> prop["proposal<br/>you approve"]
```

What Boom reads to judge, with no agent needed:

1. **The gates.** `.config/sluice.toml` and `.config/timber.toml`
   against the tier's preset.
2. **The layers.** Each test task's layer tag, from `moon.yml`.
3. **The rules' tests.** Each rule of the repository has a test that
   names it, on one comment line above it: `proves: <rule name>`, in
   the language's own comment form.

Nothing waits on a gap, and no merge is refused. A gap is setup to
plan, not an agent's mistake to catch, and your rules refuse checks of
patterns.

## 7. A flaky test

A flaky test passes and fails on the same inputs. Under your rule of
2026-12-10, it gets no one-off fix inside an unrelated change.

```mermaid
flowchart LR
  f["fails, then passes"] --> q["quarantine<br/>check-quarantine"]
  q --> plan["planning: a fix<br/>of the code"]
  plan --> proof["forced-order<br/>test passes"]
  proof --> back["back in<br/>its layer"]
```

| | `low` | `standard` | `critical` |
|---|---|---|---|
| The gate reads a flaky result as | pass | fail | fail |
| Quarantine | the agent that meets it moves it | the same | your approval, since it lowers protection |

A quarantined test moves to the tag `check-quarantine`, which no gate
requires. Its fix is a fix of main under
`code-behaves-correctly-under-load`, with a test that forces the order
the load made. Then the test goes back to its layer.

## 8. Starting on Boomdrive's own repositories

| Option | How | Cost |
|---|---|---|
| **A. timber first (my recommendation)** | timber at its real tier, `standard`; its gaps become one proposal that brings its unit tests back at merge and its slower suite before stable | one repository's tests return, on your yes |
| B. Every repository at its real tier | planning holds every gap until you bring tests back | many held gaps |
| C. Every repository at `low` | raising a tier is how tests come back | the tier then says what runs, not how much a repository matters |

timber's tests were cut down first, and its release path is the one
the 2026-12-11 design changes first. A has the same shape as a new
developer's first day: one repository, its tier, and each set of tests
that returns is one you approved.

## 9. The first version

```mermaid
flowchart LR
  rules["accept the<br/>tier rules"] --> set["set timber's tier"]
  set --> follow["agents follow it<br/>two weeks"]
  follow --> judge["Boom judges<br/>the gaps"]
  judge --> plan["planning"]
```

| Repository | Work |
|---|---|
| boom | a repository's tier as a setting an owner signs |
| boom | a rule can bind a tier; the hook gives a file's tier rules at the first edit, and the repository's at session start |
| boom | judging the tier rules from the gate files, the layer tags and the `proves:` lines |
| Boom's claims | the presets of section 1, where each layer runs from section 2, the changes of section 4, and the flaky rule, as rules; "tier" to "layer" in the test claims |
| each repository | the layer tags renamed: `check-static`, `check-unit`, `check-contract`, `check-e2e`, `check-ui`, `check-smoke`, `check-quarantine` |
| timber | its tier set, then its gaps planned like any rule that does not hold |

Later: a tier on a context, with gate tags; automatic rollback when a
smoke test fails after a deploy; Boom proposing contexts and tiers on a
first run; measures of speed and flaky rate at each gate from timber's
measurements; a map of contexts colored by their gaps; tests in a
`critical` context written apart from the code they prove; and
mutation testing.

## Decided in this talk

Nothing yet.

## Where I read it, 2026-12-13

- Boom, the drive's store, at entry 4763: each claim named above, with
  `boom show` and `boom search --all`.
- `.config/sluice.toml` on main of sluice, timber, flume, boom, weir and
  boomdrive-cloud, through GitHub.
- `.config/timber.toml` on main of boomdrive-cloud; no other repository
  has one.
- `moon.yml` and `.moon/workspace.yml` on main of sluice, timber,
  flume, boom, weir, headwater and boomdrive-cloud.
- ops' review of sluice's Actions pool, with ops' notes, 2026-12-13:
  `~/Code/boomdrive/trackers/actions-pool-design-review.md`.
- sluice main: `crates/sluice-core/src/policy.rs`, `may_claim`.
- `boom --help`, `boom repo set --help` and `boom propose --help`,
  boom 0.39.0.
- blueprints main: `design/research/2026-12-11-how-a-release-is-gated-from-each-tool-through-the-flake-to-the-hosts-and-the-cloud.md`
  and `2026-12-11-delivery-framework-examples.md`.
