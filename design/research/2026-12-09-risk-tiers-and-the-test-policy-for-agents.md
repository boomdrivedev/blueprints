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
- Each **repository's file** picks a policy, names its default tier,
  and gives a tier to any glob. A part of the system defined in Boom
  can carry a tier too.
- **Cheap tests run where the agents work.** Expensive tests take one
  of the host's few heavy slots, or go to a remote runner.
- A **flaky test is quarantined** by the gate, and a fix is planned.
- **Decisions reach the rail**, and **results show in the Operation
  column**. Boom judges each repository against its policy, and
  planning proposes what is missing.

Each part is marked **built**, **decided** (accepted in Boom or ruled
by the person, not built) or **my proposal**. The examples use a
sample repository, `acme/orders`.

## Terms

| Term | Meaning |
|---|---|
| **Risk tier** | How much harm a fault in a path can do: `low`, `standard`, `critical` |
| **Policy** | What each tier requires at each gate; a released, versioned file |
| **Gate** | What a promotion requires: required checks, a policy `auto` or `manual`, approvers (accepted 2026-12-11) |
| **Test layer** | What a test touches: static, unit, subcutaneous, contract, end-to-end, UI, smoke |
| **Subcutaneous test** | A whole command run through the app's own entry point, in process, with fakes for outside services |
| **Heavy slot** | One of the few runs of a heavy layer that a host takes at once |
| **Quarantine** | A flaky test leaves the required checks, keeps running, and returns once its fix holds |
| **Canary** | One installation takes a version before the rest |
| **Soak** | A version runs on an environment for a time with nothing sent back |

## The framework

```mermaid
flowchart LR
  lib["library<br/>policies"] --> file["repository<br/>policy.toml"]
  file --> tools["agent's checks · merge gate · release gate"]
  tools --> ui["rail · Operation"]
  file --> judge["Boom judges"]
  judge --> ui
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

## 2. Each path gets one tier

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

- A file in no glob takes the default.
- A part of the system defined in Boom can carry a tier.
- A file in two globs or parts takes the higher tier.
- A change that lowers a tier merges only with an owner's approval,
  asked on the rail: "Merge with crates/payments at standard?"
- Boom reads the file. It gives an agent the tier at the first edit,
  and it judges the gates against the tier.

| Option | Cost |
|---|---|
| **A. The repository's file, protected by an approval (my recommendation)** | a reader sees the tier beside the code; lowering it waits for an owner |
| B. Boom alone | the tier is a decision in Boom, but a developer cannot see it in the repository |
| C. The file with no approval | an agent can lower a tier in a commit, and nothing notices |

## 3. The library: what each tier requires at each gate

| Gate | `low` | `standard` | `critical` |
|---|---|---|---|
| Before submit, on the agents' host | static, unit | static, unit, subcutaneous | the same |
| Merge into a bolt | static | static, unit, subcutaneous | + contract, remote |
| Merge onto main | static | the same | + end-to-end, remote |
| beta | `auto` | `auto` | `auto` |
| stable | `auto` | `auto` once contract and end-to-end pass in main's CI, remote | `manual`: approval, once UI passes, remote, and beta has soaked |
| Deploy | `auto` | `auto` | canary, then smoke tests |
| A flaky test | reported | quarantined | quarantined on an approval |

```toml
# boomdrive/policies: recommended.toml, version 1, released by timber (my proposal)
[layers]                   # each layer's moon tag, and where it runs
unit         = { tag = "check-unit",         runs = "host" }
subcutaneous = { tag = "check-subcutaneous", runs = "host" }
contract     = { tag = "check-contract",     runs = "remote" }
end-to-end   = { tag = "check-e2e",          runs = "remote" }
ui           = { tag = "check-ui",           runs = "remote" }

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
policy reaches it as a pin bump through its gate.

## 4. Where a test runs

The aim is to run as many tests as possible where the agents work,
without one suite filling the host's CPU once for each agent.

```mermaid
flowchart LR
  run["a test run<br/>sluice exec"] -->|"already passed"| replay["replay"]
  run -->|"cheap, or a slot"| host["this host"]
  run -->|"heavy, no slot"| remote["remote runner"]
```

| Piece | State |
|---|---|
| A run whose inputs already passed on this host, in any worktree, replays from the shared cache | built: moon's output cache, which worktrees share |
| One count of runs on a host, shared by the gate and the agents' `sluice exec`; a session's run waits for room | built: Boom `a-candidates-run-starts-first-and-takes-turns-with-sessions-runs` |
| A gate's run goes to a remote pool only when no host has room | built: Boom `a-pool-gets-a-run-only-when-no-live-host-has-room` |
| A pass that the host signs counts at the gate; a signer with `systems = []` counts for nothing, so that setting is never used | built: Boom `a-signer-with-no-systems-claims-no-run` |
| A heavy layer takes one of a few slots; cheap layers do not count against them | my proposal |
| An agent's heavy run with no free slot goes to the remote pool, as a gate's run does | my proposal |
| Agents run tests only through `sluice exec`, so the host decides every run | my proposal, given at the first edit |

```console
$ sluice exec main                                   # my proposal: the output
  #check-static         pass     3s   this host
  #check-unit           replay        passed in another worktree
  #check-subcutaneous   pass     8s   this host
  #check-e2e            remote        heavy slots 2 of 2 busy
                        pass  3m12s   github · ubuntu-24.04
every check passed · signed by this host · counts at the gate
```

```toml
# the host's sluice configuration
[host]
heavy_runs_at_once = 2     # my proposal: the rest go remote

[pools.forge]              # built: sluice init actions writes it
github  = { workflow = ".github/workflows/sluice.yml" }
signer  = "forge"
runners = { linux-x64 = "ubuntu-24.04" }
```

## 5. A flaky test

The test keeps running while it is quarantined. Its failure no longer
fails a required check, and its results keep coming, so a reader sees
whether the fix worked. Datadog, Buildkite and Trunk run quarantine
the same way.

```mermaid
flowchart LR
  pass["passing<br/>required"] --> flaky["flaky<br/>failed, then passed"]
  flaky --> q["quarantined<br/>not required"]
  q --> fixed["fixed<br/>clean runs on main"]
  fixed --> pass
```

| Step | Who | State |
|---|---|---|
| **Detect.** The test runner tries a failed test again, marks it flaky, and writes a JUnit report | nextest, Playwright, Vitest | built in the runners |
| **Record.** The gate reads each task's report and records each flaky test, signed, in the drive's store | sluice | my proposal |
| **Quarantine.** A promotion through the one gate: `auto` at `standard`, `manual` at `critical` | sluice, the rail | decided gate, my proposal for its use |
| **Plan the fix.** A flaky test in a required check is a rule that does not hold, so planning plans a fix of the code, with a test that forces the order | Boom, planning | decided: `planning-plans-each-repository-from-what-does-not-hold-there`, `code-behaves-correctly-under-load` |
| **Release.** Once the fix merges and the test passes the policy's number of runs on main, the entry closes by itself | sluice | my proposal |

```toml
# .config/nextest.toml: built keys of nextest
[profile.gate]
retries = 2                 # a test that fails, then passes, is flaky

[profile.gate.junit]
path = "junit.xml"          # the report the gate reads
```

| Option | Cost |
|---|---|
| **A. Quarantine in the gate (my recommendation)** | sluice reads JUnit reports and keeps a list; no commit is needed, and the test keeps reporting |
| B. `#[ignore]` or `test.fixme`, added by a chore | nothing new to build; each quarantine and each release is a commit, and the test stops reporting |

## 6. One change, step by step

An agent changes the refund rules of `acme/orders`, in
`crates/payments`, which is `critical`.

1. **The agent opens the file.** Boom's hook (built) gives the tier
   and the tests that the change needs (my proposal), before the
   first edit.
2. **The agent runs its own checks** with `sluice exec main`. The
   cheap layers run on the host, and the contract suite goes remote
   when the heavy slots are full.
3. **The merge gate counts those passes** (built), so nothing runs
   again.
4. **Merged, on beta.** The slow suites run in main's CI on remote
   runners. The Operation column shows stable waiting: "UI passed ·
   soak on beta 18h of 24h · then your approval" (decided: beta and
   stable).
5. **The owner approves stable** on the rail: "Move acme/orders stable
   to 1.5.0?". The card lists every requirement, met or waiting
   (decided).
6. **A gap becomes a proposal.** Boom finds that `crates/ledger-store`
   is `critical`, but main's gate does not require its end-to-end tests.
   Planning proposes one bolt (decided).

## 7. How it starts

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

1. Tiers by path in the repository's file, which extends a policy from
   the library. A part in Boom can carry a tier. Lowering a tier needs
   an owner's approval. Boom reads the file.
2. The portfolio: unit and subcutaneous tests with fakes in bulk, one
   end-to-end test for each command, one UI test for each journey.
3. Where tests run: the agents' host first, with replays and a few
   heavy slots, and remote runners when the slots are full.
4. Quarantine in the gate: automatic at `standard`, on an approval at
   `critical`, with a fix planned each time.
5. The grid in section 3.
6. Start: build it, then turn it on for timber alone.

Held on ops' card, not in this talk: running a private repository's
tests on GitHub's runners, and a test run that can write its own pass.

## Decided in this talk

Nothing yet.

## Where I read it, 2026-12-13

- Boom, the drive's store: each claim named above, with `boom show` and
  `boom search --all`.
- `.config/sluice.toml` and `.moon/workspace.yml` on main of sluice,
  timber, flume, boom, weir, headwater and boomdrive-cloud.
- sluice main: `crates/sluice-core/src/policy.rs`, `may_claim`.
- ops' review of sluice's Actions pool, with ops' notes, 2026-12-13:
  `~/Code/boomdrive/trackers/actions-pool-design-review.md`.
- blueprints main: the release-gating page of 2026-12-11 and its
  examples.
- The Operation column and rail mockups of 2026-12-07, for the example
  screens.
