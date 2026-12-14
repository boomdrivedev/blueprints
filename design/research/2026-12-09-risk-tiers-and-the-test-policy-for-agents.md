# A test and release policy for agents

A research talk with the person, held by the design agent's researcher.
It opened on 2026-12-09 and continued on 2026-12-13. The diagrams, the
example screens and the configuration are on the companion page,
`2026-12-09-risk-tiers-and-the-test-policy-for-agents.html`.

## What this designs

A framework and a library of shared policies for testing and release,
for any team and any repository:

- A **policy library** says what each risk tier requires at each gate.
  A team uses a policy as it is, or extends it.
- A tier comes from **two places, each for its own part**: the
  repository's file holds its default and a tier for any path, and Boom
  holds the tier of each context. Boom merges them, and the higher tier
  wins.
- **Which test a change needs** comes from its tier and its kind: a
  fix, a refactor, a new command, a new outside service.
- **Agents run the narrow tests of their work.** Each heavy suite runs
  once for each merge onto main, on the host or a pool.
- A **flaky test is quarantined** by the gate, and a fix is planned.
- **Decisions reach the rail**, **results show in the Operation
  column**, and the **context map** shows each context's policy live.

Each part is marked **built**, **decided** (accepted in Boom or ruled
by the person, not built) or **my proposal**. The examples use a
sample repository, `acme/orders`.

## Terms

| Term | Meaning |
|---|---|
| **Risk tier** | How much harm a fault in a path or a context can do: `low`, `standard`, `critical` |
| **Policy** | What each tier requires at each gate; a released, versioned file |
| **Gate** | What a promotion requires: required checks, a policy `auto` or `manual`, approvers (accepted 2026-12-11) |
| **Test layer** | What a test touches: static, unit, subcutaneous, contract, end-to-end, UI, smoke |
| **Subcutaneous test** | A whole command run through the app's own entry point, in process, with fakes for outside services |
| **Heavy layer** | A layer whose tests start the real program, its real tools, a browser or a real service |
| **Quarantine** | A flaky test leaves the required checks, keeps running, and returns once its fix holds |
| **Canary** | One installation takes a version before the rest |
| **Soak** | A version runs on an environment for a time with nothing sent back |

## The framework

```mermaid
flowchart LR
  lib["library<br/>policies"] --> file["repository<br/>policy.toml"]
  file --> boom["Boom<br/>+ contexts' tiers"]
  boom --> tools["agent's runs · merge gate · release gate"]
  tools --> ui["rail · Operation · map"]
  boom --> ui
```

## 1. The test portfolio

The policy follows xUnit Test Patterns: test through fakes, so that
most tests stay fast and stable. The best value per cost is the
subcutaneous test. The expensive layers keep one test for each path
that a person relies on, because they are slow, cost the most, and
break most often.

| Layer | What it touches | How many | Boom's word today |
|---|---|---|---|
| unit | one rule of a piece of logic, in milliseconds | one for each rule | unit |
| subcutaneous | a whole command through the app's entry point, in process, with fakes | one for each command's cases, as rows of a table | unit |
| contract | one fake and the real service, by one suite | one suite for each fake | seam |
| end-to-end | the real program and its real tools | one for each command's main path | binary |
| UI | a journey in a real browser | one for each journey a person relies on | none |
| smoke | a deployed copy | a few for each copy | live |

The test kit is code that agents call, as Boom's
`a-pattern-lives-in-code-that-agents-call` decides (decided):

| xUnit pattern | In each repository's kit |
|---|---|
| Test Double: Fake | an in-memory store, gateway or forge, proved by its contract suite |
| Creation Method | one line of setup, such as `app.given().paid_order(…)` |
| Fresh Fixture | each test builds its own app, and no test shares one |
| Humble Object | logic kept out of the shells that do I/O, so the logic gets unit tests |
| Four-Phase Test | set up, act, verify and tear down, in that order |

The kit removes the smells that the book names: Slow Tests, Erratic
Test, Fragile Test and Obscure Test.

```rust
// A subcutaneous test: the real RefundService, in process, with fakes.
#[test]
fn a_refund_over_the_charge_is_refused() {
    let app = TestApp::new()
        .with_gateway(FakeGateway::default())   // proved by the gateway's contract suite
        .with_clock(PausedClock::at("2026-12-13T10:00Z"));
    let order = app.given().paid_order(usd!(40.00));

    let result = app.refunds().request(order.id, usd!(50.00));

    assert_eq!(result, Err(RefundError::OverCharge));
    assert!(app.gateway().refunds().is_empty());
}
```

## 2. Where a tier lives: in the file and in Boom

My recommendation is both, each for its own part, with no copying:

```mermaid
flowchart LR
  file["the file<br/>default · paths"] --> merge(("higher<br/>wins"))
  boom["Boom<br/>each context's tier"] --> merge
  merge --> hook["agent's hook"]
  merge --> judge["the judge"]
  merge --> map["context map"]
```

| To change the tier of | It is | A lower tier needs |
|---|---|---|
| The repository's default, or a path | a change to the file, in a bolt | an owner's approval of the merge |
| A context, a named part in Boom | a new version of the context in Boom, at once, with no merge | a person's accept, as for every version in Boom |

Boom reads the file at each merge onto main. When an agent asks on
the rail for a tier on an area, the area decides the route. If the
area is a context, the request is a Boom proposal. If it is only a
path, the request is a change to the file.

```toml
# acme/orders/.config/policy.toml: read by Boom, sluice and timber (my proposal)
extends = "boomdrive/recommended@1"   # the library's policy
tier    = "standard"                  # every path not named below

[[paths]]
match = ["crates/payments/**"]
tier  = "critical"

[[paths]]
match = ["site/**", "docs/**"]
tier  = "low"
```

```console
$ boom show ledger-store
context ledger-store, accepted: 3f1c09a2e7b4
owns: acme/orders:crates/ledger-store/**
tier: critical                       # my proposal: the tier line
binds: 14 rules
```

| Option | Cost |
|---|---|
| **A. Each holds its own part, and Boom merges them (my recommendation)** | nothing is copied, so nothing drifts |
| B. The file holds every tier, and Boom copies it at each merge | the file must repeat each context's globs, which Boom already holds |
| C. Boom holds every tier, and the file is written from Boom | a tool writes another tool's file, and a developer cannot change a default in a commit |

## 3. The context map shows each context's policy

An overlay on the design book's map, beside the narrative's path and
the work in flight (the map is decided). Each context shows its tier
and whether its gates hold, with the rules that have a test and its
quarantined tests. It moves with Boom's log, so an accept or a merge
shows at once (my proposal).

## 4. Which test a change needs: its tier, and its kind

The tier says how much protection applies. The change's kind says
which test to touch. Many changes need no new test.

| The change's kind | What to do with tests | From |
|---|---|---|
| Fix | one regression test that fails before the fix, at the lowest layer that shows the bug; if a test was wrong, correct it and say why in the commit | all tiers |
| Changed behavior | change the rows of the test that holds the old behavior; add none | all |
| Refactor | no test changes; a test that has to change shows that it was not a refactor | all |
| New rule | a unit test; property-based if it holds for every input | all |
| New or changed command | rows in its subcutaneous table; a new command also gets one end-to-end test of its main path | `standard` |
| New outside service | a fake in the kit, and its contract suite | `standard` |
| Stored data or a schema | a test that the data the release before wrote still reads | `standard` |
| A failure under load | a test that forces the order of events the load made | all |
| New journey in a page | one UI test | `critical` |
| Chore, dependency, text | none | all |

| Signal | Gives | State |
|---|---|---|
| The file's globs | a path's tier | my proposal |
| Boom's contexts | a named part's tier | built: contexts |
| moon's project and its layer tags | which tests exist, and which are heavy | built |
| The unit's kind: fix, chore or work | the kind, before the first edit | built in planning |
| The commit's type: `fix`, `feat`, `refactor`, `perf`, `chore` | the kind, at submit | built: conventional commits |
| What the diff touches: a new public command, a new adapter, a schema | a kind the commit did not name | my proposal |

```console
Boom crates/payments/src/refund.rs is critical (path glob · boomdrive/recommended@1)
  This unit is a fix. A fix needs one regression test that fails before the fix,
  at the lowest layer that shows the bug. If an existing test was wrong, correct it
  and say why in the commit; add no test of another layer.
  While you work:  sluice exec main -- moon run payments:test
  One test:        sluice exec main -- moon run payments:test-files -- --test refunds over_the_charge
  Before submit:   sluice exec main   (the gate's checks, once)
```

## 5. The library: what each tier requires at each gate

| Gate | `low` | `standard` | `critical` |
|---|---|---|---|
| Before submit, by the agent | static, unit | static, unit, subcutaneous | the same |
| Merge into a bolt | static | static, unit, subcutaneous | + contract |
| Merge onto main | static | the same | + end-to-end |
| beta | `auto` | `auto` | `auto` |
| stable | `auto` | `auto`, once contract and end-to-end pass after the merge in CI; on one host, they run in main's gate | `manual`: approval, once UI passes and beta has soaked |
| Deploy | `auto` | `auto` | canary, then smoke tests |
| A flaky test | reported | quarantined | quarantined on an approval |

Each heavy layer in the grid runs once for each merge onto main, on
the host or a pool (section 6).

```toml
# boomdrive/policies: recommended.toml, version 1, released by timber (my proposal)
[layers]                   # each layer's moon tag, and whether it is heavy
unit         = { tag = "check-unit",         heavy = false }
subcutaneous = { tag = "check-subcutaneous", heavy = false }
contract     = { tag = "check-contract",     heavy = true }
end-to-end   = { tag = "check-e2e",          heavy = true }
ui           = { tag = "check-ui",           heavy = true }

[tier.standard.merge]      # the gate's own keys, accepted 2026-12-11
require = ["static", "unit", "subcutaneous"]
policy  = "auto"

[tier.standard.stable]
require = ["contract", "end-to-end"]
policy  = "auto"

[tier.critical.stable]
require   = ["ui"]         # and a soak, in timber's own requirement
policy    = "manual"
approvers = ["owners"]
```

```toml
# acme/policies: regulated.toml, a team's own policy (example)
extends = "boomdrive/recommended@1"

[tier.standard.stable]
require   = ["contract", "end-to-end"]
policy    = "manual"
approvers = ["release-managers"]
```

A repository pins a policy like any dependency. A new version of the
policy reaches it as a pin bump through its gate. A policy says which
layers a tier requires and whether each layer is heavy. It never says
where a test runs: the branch's sluice settings do (section 6).

### How the library changes, and plugins that ship policies

- A policy is a file in a released package: the recommended library, a
  team's own package, or a Boomdrive plugin.
- A released version never changes. A repository takes a new version
  only by a pin bump through its gate, and the bump says what each tier
  gains or loses. A bump that requires less waits for an approval, like
  a lower tier.
- A repository's file extends one policy. A policy that extends another
  replaces each gate of a tier that it names, and may add a tier or a
  layer, never remove one.
- A Boomdrive plugin is one flake that gives each tool its addition
  (accepted). Its policies are one more addition, at the plugin's
  version. A plugin's policy only adds: its own check, as a layer,
  required at the tiers it names. The chore that turns the plugin on
  adds its policy.
- Each policy names its format version, and each tool reads every
  released format, so an older policy keeps its meaning.

```toml
# the acme-accessibility plugin's policy (example)
[layers]
accessibility = { tag = "check-accessibility", heavy = true }

[tier.critical.stable]
require = ["accessibility"]
```

## 6. Who runs which tests, and how often

The load comes from how often a heavy suite runs, not from where it
runs. So nothing balances load between the host and remote runners.

| When | Who | What | How often | Where |
|---|---|---|---|---|
| While working | the agent | one project's tests, or one test | many times, seconds each | the agents' host |
| Before submit | the agent | the gate's checks: the tier's cheap layers | once; the gate counts its pass | the agents' host |
| Each merge onto main | the gate, or main's CI | the heavy layers | once; bolts merged together share it | the host, or a pool |

This works the same with one host and no remote runner.

| Piece | State |
|---|---|
| Agents run tests through `sluice exec <base> -- <command>`, under the host's one count of runs, which the gate shares | built: Boom `a-candidates-run-starts-first-and-takes-turns-with-sessions-runs` |
| `sluice exec <base>` runs the gate's required checks for what the worktree's change touches, once, before submit | built |
| A run whose inputs already passed on this host, in any worktree, replays from the shared cache | built: moon's cache |
| A pass that the host signs counts at the gate; a signer with `systems = []` counts for nothing, so it is never used | built: Boom `a-signer-with-no-systems-claims-no-run` |
| A gate's run goes to a pool only when no host has room | built: Boom `a-pool-gets-a-run-only-when-no-live-host-has-room` |
| A heavy layer is one that starts the real program, its real tools, a browser or a real service; its moon tag says so, and nobody measures it | decided: layers by what a test touches |
| The gate's checks are the tier's merge layers, so `sluice exec <base>` runs the right ones for each path | my proposal |
| Boom's hook gives the exact commands for the file's project, so no agent works them out from prose | my proposal |

Rust tests that are slow because of compiling are a setup cost, not a
test layer: one test binary for each crate (decided), and a compile
cache that worktrees share. The kit sets both up, and timber's
measurements show a slow task to planning.

```toml
# .config/sluice.toml, one host and no pool: built keys
[branches."bolt/*"]
required = ["#check-static", "#check-unit", "#check-subcutaneous"]
trust    = ["sessions"]          # the host's own passes count

[branches.main]
required = ["#check-static", "#check-unit", "#check-subcutaneous",
            "#check-contract", "#check-e2e"]
batch    = true                  # bolts that wait merge in one run
trust    = ["sessions"]
```

```toml
# .config/sluice.toml with a pool: built keys; a run with no room on a host goes to the pool
[pools.forge]
github  = { workflow = ".github/workflows/sluice.yml" }
signer  = "forge"
runners = { linux-x64 = "ubuntu-24.04" }

[branches.main]
trust = ["sessions", "forge"]
```

## 7. A flaky test

The test keeps running while it is quarantined. Its failure no longer
fails a required check, and its results keep coming, so a reader sees
whether the fix worked.

```mermaid
flowchart LR
  pass["passing<br/>required"] --> flaky["flaky<br/>failed, then passed"]
  flaky --> q["quarantined<br/>not required"]
  q --> fixed["fixed<br/>clean runs on main"]
  fixed --> pass
```

| Step | Who | State |
|---|---|---|
| **Detect.** The test runner tries a failed test again, marks it flaky, and writes a JUnit report | cargo-nextest, Playwright, Vitest | built in the runners |
| **Record.** The gate reads each task's report and records each flaky test, signed, in the drive's store | sluice | my proposal |
| **Quarantine.** A promotion through the one gate: `auto` at `standard`, `manual` at `critical` | sluice, the rail | decided gate, my proposal for its use |
| **Plan the fix.** A flaky test in a required check is a rule that does not hold, so planning plans a fix of the code, with a test that forces the order | Boom, planning | decided: `planning-plans-each-repository-from-what-does-not-hold-there`, `code-behaves-correctly-under-load` |
| **Release.** Once the fix merges and the test passes the policy's number of runs on main, the entry closes by itself | sluice | my proposal |

How three products run quarantine, read 2026-12-13:

| Product | How a test is quarantined | What a quarantined test does | How a fix is proven |
|---|---|---|---|
| Datadog Test Optimization | a rule moves a test to Quarantined on its own, by its failure rate over seven days, by branch or by time; a person can also move it | it still runs; its failures no longer break the pipeline; a second state, Disabled, skips it | "Attempt to Fix": the fix's commit names the test, and Datadog runs it many times on that commit |
| Buildkite Test Engine | its client, bktec, fetches each test's state at run time; a workflow changes a state on its own on the Enterprise plan, or a person does | Muted: it runs, and its failure does not fail the build; Skipped: it does not run, so nothing shows when it is reliable again | its results keep coming while it is muted |
| Trunk Flaky Tests | its CLI wraps the test command and uploads the JUnit report; the service quarantines on its own or on a person's word | after the run, the CLI asks which failures are quarantined, and sets the exit code to 0 when all are; if the service cannot be reached, the real exit code stands | its results keep coming until it is stable |

This design takes the same parts: the test still runs and reports, the
list lives outside the repository, quarantine follows the flaky rate,
a fix is proven by runs, and the real result stands if the list cannot
be read. Sources:
<https://docs.datadoghq.com/tests/flaky_management/>,
<https://buildkite.com/docs/test-engine/quarantine>,
<https://docs.trunk.io/flaky-tests/quarantining>.

```toml
# .config/nextest.toml: built keys of cargo-nextest, the Rust test runner sluice uses
[profile.gate]
retries = 2                 # a test that fails, then passes, is flaky

[profile.gate.junit]
path = "junit.xml"          # the report the gate reads
```

The rail card at `critical` says what each answer does. Quarantine:
the test still runs every time, but its failure stops blocking merges,
a fix is planned as a bolt, and the test is required again after 20
clean runs on main. Later: the gate keeps reading its flaky result as
a failure.

| Option | Cost |
|---|---|
| **A. Quarantine in the gate (my recommendation)** | sluice reads JUnit reports and keeps a list; no commit is needed, and the test keeps reporting |
| B. `#[ignore]` or `test.fixme`, added by a chore | nothing new to build; each quarantine and each release is a commit, and the test stops reporting |

## 8. One change, step by step

An agent changes the refund command of `acme/orders`, in
`crates/payments`, which is `critical`.

1. **The agent opens the file.** Boom's hook (built) gives the tier,
   the tests that a change of its kind needs, and the exact commands (my
   proposal).
2. **The agent works, then checks once.** It runs
   `sluice exec main -- moon run payments:test` while it works, and
   `sluice exec main` once before it submits (built). The unit layer
   replays from the run before, since its inputs are the same.
3. **The merge gate counts those passes** (built). The one heavy
   layer that a `critical` bolt needs runs once, on the host or a pool.
4. **Merged, on beta; stable waits.** The Operation column shows
   "UI passed · soak on beta 18h of 24h · then your approval" (decided:
   beta and stable).
5. **The owner approves stable** on the rail. The card lists every
   requirement and what each answer does (decided).
6. **A gap becomes a proposal.** Boom finds that `ledger-store` is
   `critical`, but main's gate does not require its end-to-end tests,
   and planning proposes one bolt (decided).

## 9. How it starts

```mermaid
flowchart LR
  build["build the policy<br/>library · file · kit"] --> one["one repository<br/>tests rebuilt · gates set"]
  one --> read["read its numbers<br/>speed · flaky rate · load"]
  read --> next["the next repository"]
```

The policy is built once, then turned on for one repository. Its tests
are rebuilt to the portfolio, and its gates are set. Its numbers are
read for two weeks before the next repository follows. For Boomdrive's
own repositories, I recommend timber first, because its tests were cut
down first.

## The person's calls

1. Where a tier lives: the file holds the repository's default and its
   paths, and Boom holds each context's tier. Boom merges the two, and
   the higher tier wins. An area's tier changes in Boom if the area is
   a context, and in the file if it is only a path.
2. The context map overlay: each context's tier and whether its gates
   hold, live.
3. Which test a change needs: from its tier and its kind.
4. Who runs tests: agents run one project or test while working, and
   the gate's checks once before submit; each heavy suite runs once for
   each merge onto main, on the host or a pool.
5. Quarantine in the gate: automatic at `standard`, on an approval at
   `critical`, with a fix planned each time.
6. The portfolio and the grid: sections 1 and 5.
7. Start: build it, then turn it on for timber alone.

Held on ops' card, not in this talk: running a private repository's
tests on GitHub's runners, and a test run that can write its own pass.

## Decided in this talk

The person approved this page in its review on 2026-12-13, with each
note resolved, and asked for the changes in Boom: "Now you need to put
together all of the Boom changes we need for this". The narrative
`a-test-and-release-policy-for-agents@f732a3e0ecde` holds the design,
with 17 claims, and waits for the person's accept in Boom. On the
person's question that day, it also covers how the library changes
over time and how a Boomdrive plugin ships its policies. Accepting it
supersedes `a-bolts-gate-runs-the-unit-and-seam-tiers-and-mains-gate-adds-the-binary-tier`
and amends `logic-is-tested-as-units-and-few-tests-run-the-binary`.

## Where I read it, 2026-12-13

- Boom, the drive's store: each claim named above, with `boom show` and
  `boom search --all`.
- `.config/sluice.toml`, `.moon/workspace.yml` and `CLAUDE.md` on main
  of sluice, timber, flume, boom, weir, headwater and boomdrive-cloud;
  sluice's `.config/nextest.toml`.
- `sluice exec --help`.
- sluice main: `crates/sluice-core/src/policy.rs`, `may_claim`.
- ops' review of sluice's Actions pool, with ops' notes, 2026-12-13:
  `~/Code/boomdrive/trackers/actions-pool-design-review.md`.
- blueprints main: the release-gating page of 2026-12-11 and its
  examples, and the design book's map mockup of 2026-12-12.
- The Operation column and rail mockups of 2026-12-07, for the example
  screens.
- Datadog, Buildkite and Trunk's documentation on quarantine, at the
  addresses in section 7.
