# How sluice runs checks on CodeBuild and Actions

sluice can hand a change's checks to a machine it borrows for one run:
one of GitHub's, through Actions, or one of a CodeBuild fleet in an AWS
account of your own. This page shows how that works, what each way
takes to set up and what it costs, where each stands today, and what
the talk settles.

It rests on sluice's main at `5d7d1c3` and its release v0.97.2, read on
2026-11-18: records 0034, 0111, 0119 and 0122, rule core.55, the specs
`actions-pool` and `codebuild-pool`, the workflow and stack templates
under `crates/sluice/src/profiles/`, and the guide
`site/src/content/docs/guides/pools.md`. Clause numbers in parentheses
are sluice's statement, `design/sluice/requirements.md`. Each step below
says whether it is **built**, **decided** (written in a record, not yet
built), or **proposed** (this page's own suggestion).

## The one idea: the code and the key never meet

```
          the change's code                        the signing key
                 │                                        │
                 ▼                                        ▼
      ┌────────────────────┐   results    ┌────────────────────┐
      │        RUN         │ ───────────▶ │        SIGN        │
      │  borrowed machine  │   handed     │  runs none of the  │
      │  holds no key      │    over      │  change's code     │
      └────────────────────┘              └────────────────────┘
                 ▲                                        │
                 │ 1. marks the run taken,                │ 3. signed results,
                 │    then starts the machine             │    written on GitHub
      ┌──────────┴────────────────────────────────────────▼─────┐
      │   HOST IN CHARGE of the branch: picks what runs,        │
      │   4. reads the signed results and merges on a pass      │
      └─────────────────────────────────────────────────────────┘
```

**Built** on both (record 0119 and its amendments of 2026-11-16).

- The machine that runs the change's checks holds no key, no secret and
  no identity, so nothing a check does can sign a pass.
- The step that holds the key runs none of the change's code. It signs
  only the results the change's own files account for.
- Every host checks a signature from what GitHub holds alone, with no
  call to GitHub's or AWS's services, so any host can merge (78, 109).
- A borrowed run is a run like any other. Its start is written before
  the machine starts, and its end when the sign step finishes (record
  0122). A machine that dies before it reports leaves a run with no
  result, and its checks run again on their own (77, 88).

## When a borrowed machine gets a run

```
   a run is ready
     │
     ├── a host of that system has room? ─────── yes ──▶ the host runs it
     │   (and the branch trusts what it signs)
     no
     ├── a borrowed machine listed for that system? ─ yes ──▶ the first one listed
     no
     └── it waits; once the branch's time limit passes, it is
         not passed and nobody is blamed (66, 87)
```

**Built** (107; record 0119). A borrowed run takes no room from any
host. A branch can also send every run to the borrowed machines: its
hosts still pick what runs and merge, and run none of its checks. That
is the CodeBuild way for a branch whose checks no host has room for.

## Actions and CodeBuild side by side

```
              start ───────────────────────────────────────────▶ end
   Actions    │ new machine │ install Nix, sluice │ checks, nothing cached │ sign │
   CodeBuild  │ checks, images and caches already on the machine │ sign │
              └ a warm machine, waiting for work, paid while it waits
```

| | GitHub Actions | CodeBuild fleet |
|---|---|---|
| Whose machines | GitHub's, a fresh one for each run | yours, in your AWS account, kept warm between runs |
| The run step | `sluice.yml`'s run job, on the GitHub machine named for the system | the run build, on that system's fleet |
| The sign step | the same workflow's sign job, in a GitHub environment only main may use | a second build, started by AWS when the run build ends |
| How results are signed | GitHub's own identity for that workflow on main, checked against roots sluice carries | a key in AWS's key service that only the sign build may use; its public half is in the repository's settings |
| Systems | Linux x64 and arm64, macOS arm64 | Linux x64 and arm64 |
| What a run pays before its checks | a new machine, Nix, the toolchain, and no task cache | nothing it already holds |
| Many runs at once | as many as GitHub gives the account | as many as the fleet holds |
| Fits | Linux or macOS runs no host of yours does, and runs past your hosts' room | a branch whose checks are long and many, such as Docker end-to-end tests |

## What each takes to set up

**Built:** both `sluice init` commands and both checks below.

### GitHub Actions

```console
$ sluice init actions        # writes .github/workflows/sluice.yml and sluice-pr.yml
$ sluice forge check main    # reads it all back from GitHub
```

```toml
[signers.forge]
github = { workflow = ".github/workflows/sluice.yml", ref = "refs/heads/main" }
systems = ["linux-x64", "macos-arm64"]

[pools.forge]
github = { workflow = ".github/workflows/sluice.yml" }
signer = "forge"
runners = { linux-x64 = "ubuntu-24.04", macos-arm64 = "macos-15" }

[branches.main]
remote = "origin"
trust = ["box", "forge"]     # your hosts first, GitHub after
```

On GitHub: sluice's app gets **Actions: read and write**, and an
environment named `sluice`, usable from main alone, holds the app's key.

### CodeBuild

```console
$ sluice init codebuild                 # writes .config/sluice-codebuild.yml
$ aws cloudformation deploy ...         # the command it prints
$ sluice init codebuild --stack sluice  # names the key and the fleet in the settings
$ sluice pool check main                # reads it all back from AWS
```

```toml
[signers.lead]
ssh = ".config/sluice.leads"   # the hosts in charge of the branch
systems = []                   # they run none of its checks

[signers.codebuild]
kms = { key = "arn:aws:kms:<region>:<account>:key/<id>", public = "MFkw..." }
systems = ["linux-x64"]

[pools.codebuild]
codebuild = { region = "us-east-1", sign = "sluice-sign" }
signer = "codebuild"
runners = { linux-x64 = "sluice-run-linux-x64" }

[branches.main]
remote = "origin"
trust = ["lead", "codebuild"]
batch = false
parallel = 8                   # the fleet's largest size
```

The stack holds a fleet and a run project for each system, the sign
project, the bucket a run hands its results over in, the key, a secret
for the app's key, the rule that starts the sign build, and a role the
hosts in charge take on to start runs. That role can start a run build
with five named values and nothing else, so it can't change what a
build runs.

## Where each stands

| | State | Where it is read |
|---|---|---|
| Both ways, as above | **built**, in every release since v0.97.0 | record 0119's amendments of 2026-11-16; the specs `actions-pool`, `codebuild-pool` |
| Actions, run live | **failed** on 2026-11-18, on v0.97.1: the release's programs needed Nix to start, so neither job ran | record 0111's amendment; core.55 |
| The fix for that | **merged**, in v0.97.2 | sluice main `5d7d1c3` |
| `sluice forge check` reading the settings right | **being built** | the fix `forge-check-reads-the-pool` |
| Actions trial run again | **decided**, not yet run; its two signed results become the test that every host counts them | the change `sluices-actions-pool-is-proven-live`, D2 and D6 |
| CodeBuild, run live | **never run**; the first deploy, on an account for trials, is the trial | record 0119's amendment, last point |
| Room in each run for the repository's own steps after the checks, such as timber's push | **built** on the bolt `sluices-pools-run-a-repositorys-own-steps`, not merged into main | record 0119's amendment of 2026-11-18 |
| The merge itself running on GitHub with every host off | **decided**, not built | statement C.8 and (137); the guide's last section |
| A family repository using either | **none does**. Only sluice's own settings keep its branches' records on GitHub, which a borrowed machine needs | each repository's `.config/sluice.toml` on main |

## What it costs

| | Actions | CodeBuild |
|---|---|---|
| A public repository | GitHub's standard machines cost nothing | as below |
| A private repository | by the minute: Linux about $0.006, macOS about $0.062 | as below |
| What is billed | each run's minutes, setup included | each warm machine, every minute it is up, busy or idle, an hour at least each time one starts |
| An example | | one small x86 machine for a month: 43,200 minutes at $0.003, $129.60 (AWS's own example) |
| The sign step | a minute of a Linux machine | an on-demand build of a minute or two, at $0.005 a minute on the small size |

Every family repository but `boomdrive-cloud` and `strategy` is public.
Actions' rates are third-party readings of GitHub's table and AWS's
are its pricing page; read both before sizing anything.

## Reading the code turned up

- **Both templates fetch sluice from `github.com/agentplot/sluice`.**
  The repository is `boomdrivedev/sluice` now, so every Actions run and
  every CodeBuild build depends on GitHub's redirect from the old name.
  (`crates/sluice/src/profiles/github/workflows/sluice.yml` and
  `sluice-pr.yml`; `profiles/codebuild/templates/stack.yml`.)
- **An Actions run starts from nothing each time.** The run job installs
  Nix and sluice and runs with no task cache, so a Rust repository
  builds from scratch every run.
- **A warm CodeBuild machine keeping Nix and Docker images between
  builds is decided and unproven.** The build installs Nix only when it
  is missing; the trial is the first reading of whether it stays.

## What the talk settles

Nothing is decided yet. The page's recommendations:

1. **Which repositories borrow which machines.** *Proposed:*
   Switchboard sends every run to a CodeBuild fleet in Willdan's AWS
   account, for record 0119's reason: Docker tests of 20 to 40 minutes,
   about ten at once, and waits of days on one box. The family's public
   repositories keep their checks on deneb and let Actions take what
   deneb can't: Linux runs, since deneb is a Mac, and runs past deneb's
   room. Actions costs them nothing, and keeping deneb first keeps the
   cache that makes most runs quick. The plan of the Actions trial says
   a card answer of 2026-11-16 moves the family's checks to GitHub; the
   planner later withdrew the proposal resting on that answer, saying
   the card had asked it the wrong way. The person's word here settles
   which holds.
2. **The CodeBuild trial.** *Proposed:* a scratch repository in
   Willdan's dev account, with one warm machine and room for two,
   before Switchboard. Its run times then size Switchboard's fleet.
3. **The merge running on GitHub with every host off.** *Proposed:*
   left for later; every repository here has a host in charge.
