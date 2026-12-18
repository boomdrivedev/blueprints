# How a drive's hosts run and share the builds and tests of many agents

An elaboration, 2026-12-17, held with the person by the design agent's
researcher. It answers how a drive runs many agents on several hosts
and keeps each one fast: which builds and tests run beside an agent,
which go to other machines, what crosses between machines, and what is
left for GitHub.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **the person's**
(decided in this elaboration) or **my design** (this page's, for the
person to take or change).

## What the elaboration decided

The person decided each of these on 2026-12-17, by picking it from the
researcher's options.

1. **A paid host takes only what waits.** A host that the drive pays
   for by the hour takes an agent's launch or a check only after the
   work has waited longer than that host's usual start time. The
   drive's own hosts fill first. It is the rule that sluice keeps for
   GitHub's machines, now for every paid machine and for agents too.
2. **Every build and test of an agent counts in its host's room.** An
   agent runs its builds and tests through sluice, which counts each in
   the host's one count of cores and memory. An agent waits for room to
   build, never for room to think.
3. **A machine that only builds and tests is an ordinary host.** It
   runs the same runner, holds no agents, and gives all its room to
   checks. Boomdrive adds no machine type for it.

## The design in one picture

An agent and its own builds and tests stay on one host. Three things
can cross between machines, and each crosses one way:

| What | Crosses between machines? | How |
|---|---|---|
| a check's result: passed or failed, for one fingerprint of its inputs, on one system | yes | sluice's signed records, which every host of the drive reads (built) |
| the files a check made | yes | timber's registry, by the digest of their bytes (built for a publish; my design for every machine) |
| the compiler's work below a check | no | each host's own compiler cache (decided, `timber-carries-no-compilation-cache-between-hosts`) |

```mermaid
flowchart LR
  subgraph A["host A"]
    a1["agents"]
    q1["sluice's checks"]
    cc1[("compiler cache")]
  end
  subgraph B["host B"]
    a2["agents"]
    q2["sluice's checks"]
    cc2[("compiler cache")]
  end
  gh["GitHub's machines"]
  rec[("signed results")]
  reg[("files by digest")]
  q1 & q2 & gh --> rec
  q1 & q2 & gh --> reg
  rec --> a1 & a2 & gh
  reg --> a1 & a2 & gh
```

So a test that passed on any machine of the drive, for the same inputs
on the same system, never runs again anywhere in the drive. A forge
works the other way: it builds every push on a fresh machine, keeps an
unsigned cache under keys that a workflow makes up, and shares nothing
with the hosts where the agents work.

## Where each piece of work runs

```mermaid
flowchart TD
  w["work"] --> own{"an agent's own<br/>build or test?"}
  own -->|yes| here["its own host,<br/>in its worktree"]
  own -->|no| chk{"a check that<br/>a merge needs?"}
  chk -->|yes| room{"a host of its system<br/>with room?"}
  room -->|yes| h["that host"]
  room -->|"none, or none for<br/>GitHub's usual start time"| g["GitHub's machine"]
  chk -->|"publish or deploy"| t["timber's GitHub job,<br/>or a host"]
```

| Work | Where it runs | State |
|---|---|---|
| An agent's edits, builds and tests | its own host, in its worktree, reading the host's caches | built (`a-places-checks-share-the-hosts-caches-with-the-merge-queue`, `the-set-keeps-the-hosts-check-caches`) |
| An agent's checks before it submits | its own host, through `sluice exec`, counted in the host's room | built (sluice `crates/sluice/src/exec.rs`) |
| The checks a merge needs | any host of the drive whose system matches and has room; GitHub's machines only for a system no host has, or once no host had room for GitHub's usual start time | decided (`a-pool-gets-a-run-only-when-no-live-host-has-room`, `a-policy-lists-where-a-check-may-run`); room counted in cores and memory is decided, not built |
| A publish and a deploy | timber's one GitHub job, or a host | decided (`every-merge-and-each-deploy-runs-one-timber-workflow`) |
| A host that only builds | the same runner, with no agents and all its room for checks | the person's |

An agent's inner loop stays beside it. Its builds are incremental in
its own worktree, and a build sent to another machine would wait for
the copy, the setup and a cold compile there. A host that builds for
others is the same host with a different share, and Boomdrive needs no
new machine type for it.

### How Boomdrive Cloud chooses a host

Boomdrive Cloud offers each launch to the drive's connected hosts, and
the first host that takes it runs it (decided,
`each-drive-has-one-broker-that-hands-its-work-to-its-machines`). A host
takes a launch only when it holds the repository and has room for one
more agent (built, flume's bounds by stream).

Cost follows the rule that sluice already keeps for GitHub's machines
(the person's): a host the drive pays for by the hour takes a launch
only after the launch has waited longer than that host's usual start
time. So a drive's own hosts fill first, and paid hosts take only what
waits. The same rule holds for agents and for checks.

## How a machine finds a result before it runs

moon decides whether to run a check from the fingerprint of the check's
inputs, and it learns that fingerprint only as it starts the check. It
skips the check when it finds a saved result under that fingerprint,
in its own cache folder on the machine or in a remote cache that it
asks over HTTP or gRPC (read 2026-12-17, moon v2.6.1). moon's remote
cache speaks Bazel's remote cache protocol, so a Bazel cache server
answers it.

So a result that another machine made reaches moon in one of two ways.
Both read the same signed results and the same registry, and both use
a file only by the digest that a trusted pass names.

```mermaid
flowchart LR
  rec[("signed results")] & reg[("files by digest")] --> t["timber"]
  t -->|"ahead of time:<br/>writes moon's own cache files"| f[("moon's cache<br/>on the machine")]
  f --> m1["moon"]
  t -->|"at the moment moon asks:<br/>answers as a Bazel cache server"| m2["moon"]
```

| | timber copies ahead of time | timber answers as moon asks |
|---|---|---|
| What runs | `timber sync` writes moon's own cache files on the machine. On a host it follows the drive's signed results as they arrive; on GitHub's machine it runs once, before the checks. | timber's one process on the machine answers moon's questions, as a Bazel cache server does. |
| What moon needs | nothing new: it reads its own folder, as each worktree on a host reads the host's shared cache today (built) | moon's remote cache turned on, with timber's address |
| A result made a minute ago on another host | seen at the next copy | seen at once |
| What it copies | every result the rule names for the machine's system, used or not | only what moon asks for |
| What is built | `timber sync` fills a worktree from a merge's passes (built, timber `crates/timber-core/src/cache.rs`), through moon's layout (built, the moon cache projection) | none: timber speaks no remote cache protocol |
| Trouble the review found | none of it: no second server and no protocol | moon drops an upload that fails or takes over 300 seconds; moon's form of a saved result differs from timber's; the process must run on every GitHub machine |

In both:

- A test that makes no files needs no saved bytes: the signed pass is
  its whole result, and timber writes it in moon's form.
- Files reach the registry only by timber's push after a run, which a
  merge's signing waits on (decided,
  `a-launched-run-runs-in-one-job-and-is-signed-in-another`,
  `timbers-action-pushes-a-checks-jobs-cache-entries`).
- What counts for a merge stays sluice's rule: a result taken from a
  cache counts only through a trusted pass for its fingerprint, system
  and executor (decided,
  `a-replay-counts-only-through-a-trusted-pass-for-its-key`).

## A passed check names the files it made

Today a signed result names the fingerprint and the system of each
check, and nothing of the files the check made (built: sluice's run
record, `a-run-record-is-an-in-toto-statement-in-a-dsse-envelope`). A
saved file is found by the fingerprint alone. So whoever writes a file
under a fingerprint first, before the trusted run, decides the bytes
that a later publish ships under that run's pass. The adversarial
review of the first draft found this path.

My design: **each pass names the digest of every file its check made,
and whoever takes a file takes it by that digest.** A file can then sit
in the registry under any name, written by anyone with access, and only
the bytes that a trusted pass names are ever used. Trust lives in the
signed result, and the registry only keeps bytes.

## One registry for releases and saved files

timber's registry holds both (decided):

- saved files of checks, under a name for each fingerprint, kept while
  the newest merge of a branch still names them, and removed after the
  keeping time otherwise (`each-cache-entry-a-branchs-newest-landing-names-stays-in-timbers-store`,
  `prune-removes-each-cache-entry-once-its-keeping-time-has-passed`);
- releases, under versions and channels, which a publish makes from
  saved files and nothing else (`only-a-publish-makes-an-artifact-of-a-cache-entry`).

A release is a saved file that a publish named, the same bytes under a
second name. A second product for the cache would keep a second copy of
every release's bytes, with its own sign-in and its own keeping rules.

## What is left for GitHub

| GitHub's part | Why |
|---|---|
| Its machines run timber's publish and deploy job | the job signs with GitHub's own identity (decided, `timber-runs-in-a-ci-job-by-its-own-action`) |
| Its machines run checks for a system that no host has, such as Linux for a drive of Macs | decided, the pool |
| Its machines take checks that waited past their usual start time | decided |
| Its cache | no part. It is reachable only from GitHub's machines, keeps unsigned bytes under names a workflow makes up, keeps each branch's entries apart, and removes them by size and age. No host can read it. |

A drive that runs Linux checks every day adds a Linux host, and
GitHub's machines then take only overflow.

## How many agents a host holds

On deneb, 2026-12-17: an Apple M5 Max with 18 cores (6 fast, 12
efficient) and 128 GB of memory. 25 agent programs held 18 GB, about
0.7 GB each, and used a third of one core in total at that moment.
sluice's settings give its checks 12 cores, 3 runs at once. flume's
stream bounds add up to 42 agents.

An agent that is thinking costs memory and almost no processor. Its
builds and tests are what cost the host. So:

- a host's agents are bounded by its memory, less what its checks may
  take;
- a host's cores go to builds and tests, counted in one count that
  sluice keeps for the host (decided,
  `the-hosts-bound-is-one-count-that-sluice-host-keeps`, by each
  check's declared cost, `each-run-gets-the-cores-of-its-cost`);
- every build and test of an agent goes through sluice and counts in
  that count, so an agent waits for room to build, never for room to
  think (the person's).

Today only `sluice exec` counts (built); an agent's own `cargo build` or
`moon run` counts nowhere, so twenty agents that build at once can each
take every core. `sluice exec -- <command>` runs any command under the
host's count (built), and each repository's agent instructions name it
for builds and tests.

## What this changes in queued work

| Work | State | What changes |
|---|---|---|
| GitHub's machines for checks, the pool, and its bolts (`sluice-proves-its-actions-pool-live`, `millpond-writes-a-pool-as-sluices-action`) | planned | They stand. A run on GitHub's machine reads the drive's results like every machine, so `a-pools-runner-holds-the-sandbox-as-the-runs-own-machine` takes a new version: its run restores nothing that no trusted pass names. |
| The cleanup chores `<repo>-runs-only-its-pool-and-timber-workflow`, 12 repositories | planned | No change. |
| The push of saved files after a run on GitHub's machine (`timbers-action-pushes-a-checks-jobs-cache-entries`) | decided | It stays the one way files reach the registry, and the signed pass names each file's digest. |

## Choices for the person

This waits on the person's word in the elaboration: how a machine finds
the drive's results before it runs, copied ahead of time or answered as
moon asks.

## Where each fact was read

On 2026-12-17: sluice main `d38a011a8` (`crates/sluice/src/exec.rs`,
`crates/sluice/src/profiles/moon.rs`, `crates/sluice-core/src/records.rs`),
timber main `2bf1d7928` (`crates/timber-core/src/cache.rs`,
`crates/timber/src/profiles/projection/`), deneb's sluice settings
(`~/.config/sluice/config.toml`), flume's status of deneb, and Boom's
claims in the boomdrive drive at entry 6487. moon's remote cache from
the moon v2.6.1 source. GitHub's cache from GitHub's changelog of
2025-11-20 and its limits page. The adversarial review of the first
draft is at `trackers/moon-remote-cache/review.md`.
