# How the family's tools run in GitHub Actions

An elaboration, 2026-12-15, held with the person by the design agent's
researcher. It answers how each of the family's tools runs in a GitHub
Actions workflow: what a repository writes, what each tool installs on
GitHub's machine, and what it never does. It started from the person's
comments on sluice's pool workflow, which `sluice init actions` writes.

Each fact below says whether it is **built**, **decided** (accepted in
Boom), or **my proposal**, and where it was read.

## What the elaboration settled

The person decided each of these on 2026-12-15, by picking it from the
researcher's options.

1. **Nix runs on GitHub's machines only in a job that builds Nix
   packages.** No tool's action, no workflow that a tool writes, and no
   job of checks, pages, a publish or a pool installs Nix. The flake's
   cache job keeps Nix, because only Nix builds the flake's packages.
   Every other job gets its tools without Nix.
2. **sluice runs in a workflow by its own action, in timber's action's
   shape.** The pool's workflow keeps two jobs, and each job is one
   step: `boomdrivedev/sluice-action@v1` runs the checks, and
   `boomdrivedev/sluice-action/sign@v1` signs the result. The action
   downloads sluice's own release and checks its digest. It carries the
   run's report from one job to the next, and frees the checkout after
   the repository's own steps. A repository never writes sluice's own
   commands in its workflow.
3. **The leading host records a pool run's signed result.** The sign
   job signs and leaves the result on the workflow run. The host that
   leads the branch sees the run end, checks the signature, and adds
   the result to sluice's store for the drive as one event, as it adds
   the claim. No repository keeps the Boomdrive App's id or key in
   GitHub, and the workflow names no `sluice` environment.
4. **Every tool's action runs the setup that the repository's policy
   names, and a job that runs a tool is that tool's one step.** This
   holds for every tool of the family, on every drive. A policy names
   the setup by name: a sluice pool by `[pools.<name>] setup = "proto"`,
   a timber environment applied in CI by `setup = "proto"` in its
   binding. The tool's action downloads that setup's own release, checks
   its digest, installs `.prototools`' pins, and then runs the tool. The
   repository's workflow holds no setup step. A fresh machine is not a
   host, so the hosts keep `[tests] toolchain`, devenv for the family's
   repositories, and both take moon and Rust from the one `.prototools`.
   For proto, sluice runs nothing to enter the shell: sluice keeps `PATH`
   and `PROTO_HOME` for every run (built: sluice
   `crates/sluice/src/profiles/checks.rs`, `KEEP`), and its moon step
   installs the pins (built: sluice `crates/sluice/src/profiles/moon.rs`).
   The job holding GitHub's identity token runs no step but timber's
   action (`timber-runs-in-a-ci-job-by-its-own-action`, point 8), and a
   pool's job restores no cache of an earlier run
   (`a-pools-runner-holds-the-sandbox-as-the-runs-own-machine`, point 4).
   Both hold, because no other setup step runs. timber's action keeps its
   checkout at the version's revision, and installs no Nix and no
   devenv.

The person approved the elaboration's visual page,
`2026-12-15-how-the-familys-tools-run-in-github-actions.html`, in Crit
on 2026-12-15 with no comments. That approved the researcher's two
proposals on it:

5. **The family's pool is named `github`.** Its policies name it
   `[pools.github]` and its signer `[signers.github]`, so a claim reads
   `pool/github/33` and says where its run goes.
6. **timber's action pushes a checks job's cache entries as
   `boomdrivedev/timber-action/push`.** It is the repository's own step
   after sluice's, in the checkout that sluice names, with the job's own
   token given write on the repository's cache packages alone. It
   replaces the `nix run` of timber.

After an adversarial review of sluice's host capacity, which found that
a fixed count of runs measures nothing physical, the person decided on
2026-12-15, picking from the researcher's options:

7. **A host's room is counted in cores and memory against each check's
   declared cost.** `[runs] cores` and `memory` in a host's sluice
   settings are the gate's allocation on that host, never the machine's
   size; agents and everything else keep the rest. A repository's
   policy declares what its heavy checks cost, `[costs]`, set from
   sluice's own measurements of each check's CPU time and peak memory,
   which sluice shows beside each declared cost. A check with no
   declared cost takes today's even share. A run starts while the costs
   that the host holds, with its own, fit the allocation. sluice reads
   no load. A full host makes a run wait, and the run goes to a pool
   only after it has waited longer than that pool's usual time from
   dispatch to start, read from sluice's records.
8. **A policy lists where a check may run.** `[place]` gives a check the
   places it may run: pool names from the policy, or `"hosts"`. A check
   with no entry runs anywhere, a host first and then the pools in
   order. The check keeps its real system name, so a system name made
   up to keep work off a host goes.

```toml
# a host's sluice settings: the gate's allocation
[runs]
cores = 12
memory = "48G"

# a repository's policy
[costs]
"#check-static" = { cores = 1 }
"cli:dist-*" = { cores = 8, memory = "12G" }

[place]
"cli:dist-*" = ["github"]
"#check-static" = ["hosts"]
```

The review also found two defects in sluice against the accepted
`a-pool-gets-a-run-only-when-no-live-host-has-room`: the count of a
host's room ignores a host that declined the run, and ignores the
systems a host lists beside its own. The researcher sent both to
boomdrive's ops as main fixes on 2026-12-15.

## What waits in Boom

The researcher proposed the elaboration's claims to Boom on 2026-12-15,
in one batch: the narrative
`how-the-familys-tools-run-in-github-actions@e4cb51369690`, which
includes `a-tool-runs-in-a-workflow-only-as-one-step-of-its-own-action@12e7e66d6bbd`,
`nix-is-installed-on-a-github-hosted-runner-only-to-build-nix-packages@0d6f717edaec`,
`sluice-runs-in-a-workflow-by-its-own-action@fbaccfb06e52`,
`a-launched-run-runs-in-one-job-and-is-signed-in-another@f2ca38c4e15a`,
`the-leading-host-records-a-pools-signed-result@46f640ae22ba`,
`a-pool-names-the-setup-of-its-machines@51b44af9a58d`,
`a-pools-runner-holds-the-sandbox-as-the-runs-own-machine@0ca915b0a864`,
`timbers-action-pushes-a-checks-jobs-cache-entries@d03bba119e99`,
`timbers-action-is-a-github-marketplace-action@ce4e1f263377`,
`an-installation-applied-in-ci-names-its-setup@2d37ca07917f`,
`a-hosts-room-is-the-gates-allocation-less-the-costs-it-holds@ac139e14d944`,
`the-hosts-bound-is-one-count-that-sluice-host-keeps@ac1430f89f7b`,
`each-run-gets-the-cores-of-its-cost@8dc90c05b3bb`, which supersedes
`each-run-gets-the-cores-sluice-may-use-divided-by-the-bound`,
`a-pool-gets-a-run-only-when-no-live-host-has-room@1ae7e9f4251b` and
`a-policy-lists-where-a-check-may-run@45e88444965b`.

A pool whose checks build Nix packages, such as the Boomdrive flake's
gate, names `nix` among its setups, so sluice's action installs Nix
there and nowhere else. That applies the first and fourth decisions
together.

## How sluice chooses a pool

A pool is a job service, such as GitHub Actions, that starts a fresh
machine for each run (Boom: `pool`). Only a run of the merge gate goes
to a pool. `sluice submit` puts a head in the queue, and the host that
leads the branch opens the candidate's runs. `sluice exec` runs checks
on the machine it is called on, and never reaches a pool (built:
sluice `crates/sluice/src/exec.rs`).

```mermaid
flowchart LR
  submit["sluice submit"] --> lead["the leading host opens each run"]
  lead --> q1{"a live host of the run's system<br/>with room, whose key the branch trusts?"}
  q1 -- yes --> host["that host claims and runs it"]
  q1 -- no --> q2{"a pool in the policy with a machine<br/>of that system, whose signer the branch trusts?"}
  q2 -- yes --> pool["the lead writes the pool's claim,<br/>then starts the workflow"]
  q2 -- no --> open["the run stays open until a host has room"]
```

- The lead gives a run to a pool only when no live host that can take
  it has room. It tries the pools in the order the policy lists them.
  Decided and built: `a-pool-gets-a-run-only-when-no-live-host-has-room`.
- A host can take a run only when it is of the run's system and the
  branch trusts its key. A system that no host has, such as Linux for a
  repository whose only host is a Mac, always goes to the pool. Built:
  sluice's `[branches.<name>.systems_for]`.
- The lead writes the claim first, then starts the workflow by
  `workflow_dispatch`, naming the claim, the branch, the combination,
  the system and GitHub's machine for that system. The job's start is
  its claim and its end is its report. Decided and built:
  `a-pools-job-start-is-its-claim-and-a-lost-job-lapses`.
- One job runs the checks and holds no key. A second job, which runs
  none of the checked code, signs the result with the workflow's own
  identity and records it. Decided and built:
  `a-launched-run-runs-in-one-job-and-is-signed-in-another`.

### How a pool differs from CI that runs on each push

A pool gives the merge queue more machines. It is not a second CI. Each
row is built in sluice.

| | CI on each push | sluice's pool |
|---|---|---|
| What is tested | the commit pushed, or a pull request merged with main as main stood then | the combination: main's head with the queued heads before it, which main becomes if it lands |
| Who starts it | GitHub, at each push | the leading host, by `workflow_dispatch`, for a run that no host can take |
| What runs | the commands the workflow lists | the checks the branch requires that the combination affects, read from the policy; the workflow lists none |
| A repeat | runs again at each push | a pass counts by its key, so a later combination with the same key runs nothing |
| What the result does | a status beside a merge button | a signed verdict on which the queue lands the branch, and from which timber publishes the build |

## What millpond writes to use a pool

Today millpond's gate runs on its hosts alone: its policy names no pool
(built: millpond `.config/sluice.toml`). Say millpond adds a task that
builds its Linux archive, `cli:dist-x86_64-linux`, and wants it built
on GitHub's Linux machine. millpond adds these tables to its policy and
one workflow. The tables are sluice's as built; the workflow's shape is
what this elaboration decides.

```toml
# .config/sluice.toml
[systems]
macos-arm64 = { os = "macos", arch = "aarch64" }
linux-x64   = { os = "linux", arch = "x86_64" }

# The workflow that signs the pool's runs, on main only.
[signers.forge]
github = { workflow = ".github/workflows/sluice.yml", ref = "refs/heads/main" }

# The pool: which workflow it starts, who signs, and GitHub's machine for
# each system.
[pools.forge]
github = { workflow = ".github/workflows/sluice.yml" }
signer = "forge"
runners = { linux-x64 = "ubuntu-24.04" }

[branches.main]
required = ["#check-static", "cli:dist-x86_64-linux"]
trust = ["sessions", "forge"]

# The Linux archive runs only where a Linux machine is.
[branches.main.systems_for]
"cli:dist-x86_64-linux" = ["linux-x64"]
```

The workflow also needs, once, the Boomdrive App's id as a repository
variable and its key as a secret of a GitHub environment named
`sluice`, so the sign job can record each run.

## Where Nix runs in the family's workflows today

Read on GitHub's main of each repository on 2026-12-15.

| Workflow | Repositories | What runs | Nix installed |
|---|---|---|---|
| publish on each merge to main | boom, flume, headwater, millpond, rollway, weir | one step: timber's action | no |
| the pool's run job and pull request run | sluice, timber | sluice's release binary, then the checks | yes, only to run timber's cache push with `nix run` |
| timber's own publish | timber | `nix run` of a timber release | yes |
| crew's publish | crew | Nix, proto, then `nix run` of the flake's timber | yes |
| boomdrive's publish | boomdrive | Nix, proto, then `nix run` of the flake's timber | yes |
| the flake's cache | boomdrive | builds the flake's packages into the family's cache | yes, it builds Nix packages |
| checks outside the gate | flume, headwater, sluice, timber | the devenv shell, `moon run`, `nix build` | yes |
| pages | boom, boomdrive, eddy, millpond, sluice, sounding | the devenv shell, then the site's build | yes |
| pages | flume, headwater, timber | `oven-sh/setup-bun`, then the site's build | no |

timber's action is the shape the person asked for. A repository's whole
publish job is one step, `uses: boomdrivedev/timber-action@v1`, and the
action downloads timber's own release, checks its digest, and runs it
with no Nix (built: timber-action `action/src/install.ts`; decided:
`timber-runs-in-a-ci-job-by-its-own-action`,
`a-timber-release-runs-on-a-runner-with-no-nix`).

Two decided rules point the other way:

- timber's action "may install whatever it needs under the hood, Nix
  included" (`timbers-action-is-a-github-marketplace-action`, point 4).
- A pool's run job installs "Nix always, and devenv where the toolchain
  runs devenv" (`a-pools-runner-holds-the-sandbox-as-the-runs-own-machine`,
  point 5).

The change merged into timber-action's bolt
`timbers-action-applies-at-the-versions-revision` installs Nix and
devenv on GitHub's machine for an apply, under point 4. The planner
holds that bolt until this elaboration rules.

## Where each fact was read

On 2026-12-15, at GitHub's main of each repository: sluice `e375c58`,
timber `c062e75`, timber-action `c96c47e` and its bolt branch at
`aaa6a0e6`, millpond `92d83c7`, boomdrive `80f5d60`, crew `58a8213`,
flume `8030a68`, headwater `8a5171d`, boom `82fa703`, weir `0c37963`,
rollway `8493bd5`, eddy `86b19bb`, sounding `88fd018`. Boom's claims
were read with `boom show` in the boomdrive drive the same day.
