# Delivery framework examples

Example configuration and command sessions for the framework in
`2026-12-11-how-a-release-is-gated-from-each-tool-through-the-flake-to-the-hosts-and-the-cloud.md`.
Each use case shows the files a repository holds and a session in which
a gate passes, refuses or waits.

Labels: a command marked **built** exists today; **proposed** is new. All
output is illustrative. Keys follow the specs of timber v0.16.0, sluice
and headwater where they exist; a key marked *sketch* is settled by the
change that builds it.

## The gate, in every file

| File | Required checks | Policy | Approvers |
|---|---|---|---|
| `.config/sluice.toml`, a branch | `require` | `policy` (proposed) | `approvers` (proposed) |
| `.config/timber.toml`, acceptance | `require` | always `auto` | none |
| `.config/timber.toml`, a channel | `require` | `policy` (proposed; `approvers` implies `manual` today) | `approvers` |
| `.config/timber.toml`, an installation | the channel's | `policy` | `approvers` |
| Rollway, a bolt | the branch's | `policy` (proposed) | the drive's members |
| `.config/headwater.toml`, a binding | none | none | none: it names the dependency channel |

## Who pins what

Each repository pins only its own dependencies, in its own lockfile.
headwater reads that repository's lockfiles and its
`.config/headwater.toml`.

| Repository | Its lockfile pins | From which channel |
|---|---|---|
| boomdrivedev/flume, and each tool alike | weir's crates (`Cargo.toml`); the schema set (`devenv.yaml`) | weir's stable; the schemas' `stable` branch |
| boomdrivedev/boomdrive, the Boomdrive flake | every tool: flume, sluice, timber, … (`flake.lock`) | each tool's stable |
| boomdrivedev/crew | the Boomdrive flake (`flake.lock`) | the flake's beta |
| the machines' repository | crew (`flake.lock`) | crew's beta |
| a member's host | crew, later the Boomdrive flake | stable |

## 1. A tool releases: flume

flume's merge gate runs its fast checks and `headwater:check`. Each
landing is a version on beta. Stable follows once the slower suite,
which runs in CI after the landing, signs its verdict.

Each file below is named for the tool that reads it, and none of them
is a dependency of flume:

| File in flume's repository | Read by | What it sets | Today |
|---|---|---|---|
| `.config/sluice.toml` | sluice, which runs flume's merge gate | the checks a bolt needs to land on flume's main | built, with `required = ["#check-static"]` |
| `.config/timber.toml` | timber, which releases flume | when a flume version goes on beta and on stable | none: flume releases on each merge |
| `.config/headwater.toml` | headwater, which keeps flume's pins | the channel each of flume's dependencies is taken from | none |

flume's own dependencies from the family are weir's crates, pinned by
commit in `Cargo.toml` (built), and the schema set, once flume pins it
as weir does (decided, not built).

```toml
# flume/.config/sluice.toml
[branches.main]
require   = ["#check-static", "headwater:check"]   # `require` and headwater:check proposed
policy    = "auto"                                 # proposed
approvers = ["chuck"]                              # proposed: who may approve a manual bolt
trust     = ["sessions"]
```

```toml
# flume/.config/timber.toml (proposed)
[[component]]
name    = "flume"
outputs = ["flume"]
prefix  = "v"

[signers.sluice]                    # sluice's signer on deneb: the merge gate's verdicts
ssh    = "ssh-ed25519 AAAA… sluice deneb"
kinds  = ["verdict"]
checks = ["#check-static", "headwater:check"]

[signers.ci]                        # main's CI job, by its GitHub identity
workflow = "boomdrivedev/flume/.github/workflows/release.yml@refs/heads/main"
kinds    = ["verdict", "promotion"]
checks   = ["test:full"]

[acceptance]                        # beta takes a version only with the gate's verdicts
require = [
  { kind = "verdict", check = "#check-static",   signers = ["sluice"] },
  { kind = "verdict", check = "headwater:check", signers = ["sluice"] },
]

[channels.flume.stable]
policy  = "auto"                    # stable follows beta once the slower suite passed
require = [{ kind = "verdict", check = "test:full", signers = ["ci"] }]
```

```toml
# flume/.config/headwater.toml: the channel of each of flume's family dependencies (proposed)
[[timber]]                          # weir's crates in Cargo.toml; weir publishes through timber first
identity = "pkg:github/boomdrivedev/weir"
channel  = "stable"

[[git]]                             # the schema set: a commit of the schemas repository's stable branch
identity = "pkg:github/boomdrivedev/schemas"
branch   = "stable"
input    = "schemas"                # the input in devenv.yaml it moves
```

```console
$ sluice submit main                                  # built
bolt/flume-retry-on-lapsed-token → main
  #check-static      pass   macos-arm64
  headwater:check    pass   weir 47487cc is on weir's stable
                            schemas 5c0d2e91 is on boomdrivedev/schemas stable
landed 8d41b7c

# main's CI job, after the landing
$ timber publish && timber follow                     # built
published flume v0.31.0 (index sha256:3f9a…)
beta → v0.31.0, signed by ci

# the slower suite's job, once it passes
$ timber follow                                       # built
stable → v0.31.0 (requires test:full by ci: present), signed by ci
```

## 2. A tool's main refuses a beta schema pin

A bolt that moved flume's schema pin to the `beta` branch, to write
flume's store v5 before production speaks it, cannot merge.

```console
$ headwater check                                     # proposed
schemas    9f2c1a07   refused: boomdrivedev/schemas stable never held 9f2c1a07; it is on beta

$ sluice submit main                                  # built
bolt/flume-store-v5 → main
  #check-static      pass
  headwater:check    fail   schemas 9f2c1a07 is not on boomdrivedev/schemas stable
refused: a required check failed
```

The bolt waits for the cloud. Once production runs a version with v5,
the `schemas-stable` installation publishes it, and headwater moves the
pin:

```console
$ headwater bump                                      # built; the git lookup is proposed
schemas   9f2c1a07 (beta) → 1a77e0c4 (stable: control-plane-v1.9.0)

$ sluice submit main
  headwater:check    pass   schemas 1a77e0c4 is on boomdrivedev/schemas stable
landed 0be93f2
```

## 3. The Boomdrive flake: boomdrivedev/boomdrive

This is the repository that holds the set: its `flake.lock` pins every
tool. The merge gate builds every package on three systems and boots NixOS
(decided). The Linux checks run on GitHub's runners through sluice's
Actions pool. Stable waits for your approval; GitHub's latest release,
which `install.sh` reads, follows stable.

```toml
# boomdrive/.config/sluice.toml
[systems]
linux-x64   = { os = "linux", arch = "x64" }
linux-arm64 = { os = "linux", arch = "arm64" }
macos-arm64 = { os = "macos", arch = "arm64" }

[pools.forge]                                   # sketch: sluice's Actions pool
runners = { linux-x64 = "ubuntu-24.04", linux-arm64 = "ubuntu-24.04-arm" }

[branches.main]
require = ["#check-static", "set:build", "set:boot", "headwater:check"]
systems_for."set:build" = ["linux-x64", "linux-arm64", "macos-arm64"]
systems_for."set:boot"  = ["linux-arm64"]
policy  = "auto"
```

```toml
# boomdrive/.config/timber.toml (proposed)
[[component]]
name    = "flake"
outputs = ["install.sh"]
prefix  = "v"

[signers.sluice]
ssh    = "ssh-ed25519 AAAA… sluice deneb"
kinds  = ["verdict"]
checks = ["set:build", "set:boot", "headwater:check"]

[signers.chuck]                                 # your passkey
kinds = ["promotion"]

[acceptance]
require = [
  { kind = "verdict", check = "set:build",       signers = ["sluice"] },
  { kind = "verdict", check = "set:boot",        signers = ["sluice"] },
  { kind = "verdict", check = "headwater:check", signers = ["sluice"] },
]

[channels.flake.stable]
policy    = "manual"
approvers = ["chuck"]

[installations.flake.github]
channel = "stable"
target.github_release = { credential = "github", assets = ["install.sh"] }
```

```toml
# boomdrive/.config/headwater.toml: the flake's dependency channels (proposed)
[[timber]]
identity = "pkg:github/boomdrivedev/flume"
channel  = "stable"

[[timber]]
identity = "pkg:github/boomdrivedev/sluice"
channel  = "stable"
# … one binding per tool
```

A pin set by hand to a version flume's stable never held:

```console
$ sluice submit main
bolt/the-set-takes-flume-v0-32-0 → main
  headwater:check    fail   flume v0.32.0 is on flume's beta; stable holds v0.31.0
refused: a required check failed
```

A pin bump that passes, and its way to stable:

```console
$ sluice submit main
bolt/the-set-takes-flume-v0-31-0 → main
  #check-static      pass
  headwater:check    pass   each tool is on its stable
  set:build          pass   linux-x64 · linux-arm64 · macos-arm64
  set:boot           pass   linux-arm64 (NixOS under QEMU, 4m34s)
landed 41aa09e

$ timber follow                                       # built, in main's CI job
beta → v0.57.0, signed by ci

$ timber promote v0.57.0 --to stable                  # built: you ask
stable waits for an approver: sign on the drive's page with your passkey
$ timber promote --signed yes.sigstore.json           # built: the signed yes is recorded
stable v0.56.2 → v0.57.0, signed by chuck (passkey)

$ timber apply github                                 # built
github  flake  stable  v0.57.0: release published, marked latest
```

A version whose boot failed never lands, so no channel or host sees it:

```console
$ sluice submit main
  set:boot           fail   linux-arm64: nixos-boot timed out waiting for multi-user.target
refused: a required check failed
```

## 4. Your machines

deneb takes each beta version; the NixOS box takes it once deneb
reports it runs it; srv waits for your approval (decided).

```toml
# machines/.config/timber.toml (proposed)
[installations.machines.deneb]
channel = "beta"

[installations.machines.box]
channel = "beta"
after   = ["deneb"]

[installations.machines.srv]
channel   = "beta"
policy    = "manual"
approvers = ["chuck"]
```

```console
$ timber apply deneb                                  # built, on deneb
deneb  machines  beta  v2.14.0 → v2.15.0  checked: acceptance, promotion by ci
switched; reported

$ timber apply box                      # built, on the box
box  waits: after deneb, which has not reported v2.16.0
$ timber apply box                      # after deneb's report
box  machines  v2.15.0 → v2.16.0  switched; reported

$ timber apply srv
srv  waits: manual; no approval of v2.16.0
$ timber promote v2.16.0 --to srv           # built: your approval
$ timber promote --signed yes.sigstore.json
srv  v2.15.0 → v2.16.0, signed by chuck (passkey)
```

## 5. The cloud and its schema sets

Staging follows beta, production follows stable on your approval
(decided). Two more installations publish each schema set once the
environment that speaks it reports.

```toml
# boomdrive-cloud/.config/sluice.toml
[branches.main]
require = ["#check-static", "control-plane:build-check", "control-plane:schemas-unchanged"]
policy  = "auto"
```

```toml
# boomdrive-cloud/.config/timber.toml
[installations.control-plane.staging]           # built as [environments…]; the target is proposed
channel = "beta"
target.cloud = { stage = "staging" }

[installations.control-plane.production]
channel = "stable"
target.cloud = { stage = "production" }

[installations.control-plane.schemas-beta]      # proposed
channel = "beta"
after   = ["staging"]
target.schemas = { branch = "beta" }

[installations.control-plane.schemas-stable]    # proposed
channel = "stable"
after   = ["production"]
target.schemas = { branch = "stable" }

[channels.control-plane.stable]
policy    = "manual"
approvers = ["chuck"]
```

```toml
# boomdrive-cloud/.config/timber/adapters/cloud.toml (proposed; sketch)
settings = { stage = { required = true } }
apply = [
  ["weir", "schema", "compare", "--stable", "boomdrivedev/schemas@stable", "{files}/schemas"],
  ["alchemy", "deploy", "workers/control-plane/alchemy.run.ts", "--stage", "{stage}", "--yes"],
]
read = [["alchemy", "state", "read", "control-plane/{stage}/output"]]

# boomdrive-cloud/.config/timber/adapters/schemas.toml (proposed; sketch)
settings    = { branch = { required = true } }
credentials = ["boomdrivedev-app"]
apply = [["weir", "schema", "publish", "--repository", "boomdrivedev/schemas",
          "--branch", "{branch}", "--version", "{version}", "{files}/schemas"]]
read  = [["weir", "schema", "published", "--repository", "boomdrivedev/schemas", "--branch", "{branch}"]]
```

A merge that edits a stable version:

```console
$ weir schema compare --stable boomdrivedev/schemas@stable workers/control-plane/schemas   # proposed
stores/flume  v4  changed: MoveMade.schema.json differs from stable 1a77e0c4
refused: a stable version never changes; add v5

$ sluice submit main
  control-plane:schemas-unchanged   fail   stores/flume v4 differs from the stable set
refused: a required check failed
```

A release reaching production, then its set reaching the tools:

```console
$ timber promote control-plane-v1.9.0 --to stable     # built
$ timber promote --signed yes.sigstore.json
stable control-plane-v1.8.3 → v1.9.0, signed by chuck (passkey)

$ timber apply production                             # built, on your Mac
production  1/2  weir schema compare   pass   every stable version unchanged
production  2/2  alchemy deploy        done
reported control-plane-v1.9.0

$ timber apply schemas-stable                         # proposed installation
schemas-stable  after production: reported v1.9.0
committed 1a77e0c4 on boomdrivedev/schemas stable: control-plane-v1.9.0 (archive sha256:dba0…)

$ git log --oneline origin/stable                     # in boomdrivedev/schemas
1a77e0c4 control-plane-v1.9.0  stores/flume v5
3713d313 control-plane-v1.8.3
```

The case the merge gate cannot see: v1.9.1 changed beta-only v5, and you
then promoted v1.9.0, which made v5 stable in its earlier form.
Production's deploy of v1.9.1 refuses:

```console
$ timber apply production
production  1/2  weir schema compare   fail   stores/flume v5 differs from stable 1a77e0c4
refused; production runs control-plane-v1.9.0
```

## 6. A bolt that requires approval

A member sets a bolt's policy to `manual` so it does not land while
work is added. Only a signed approval naming its head lands it.

```console
$ rollway bolt policy flume-store-v5 manual           # proposed; unsigned
bolt flume-store-v5: policy manual

$ sluice submit main
bolt/flume-store-v5 → main
  #check-static      pass
  headwater:check    pass
waits: bolt flume-store-v5 is manual and holds no approval of 4e1f0a2

$ rollway approve --bolt flume-store-v5               # proposed; your passkey
approve bolt flume-store-v5 at 4e1f0a2? sign on the drive's page
approved at 4e1f0a2, signed by chuck (passkey)
landed 4e1f0a2

# a commit pushed after the approval
waits: the approval names 4e1f0a2; the head is 7aa0c11
```

Rollway's events for it, in the newest version of its schema that no stable set holds (proposed):

```json
{ "type": "BoltPolicySet", "bolt": "b_91c", "policy": "manual", "by": "chuck", "at": "2026-12-11T21:04:00Z" }
{ "type": "BoltApproved",  "bolt": "b_91c", "head": "4e1f0a2", "by": "chuck",
  "at": "2026-12-11T21:40:00Z", "signature": "-----BEGIN SSH SIGNATURE-----…" }
```

## 7. A member's Mac (the goal)

The Mac follows stable once a day, checks the version, switches and
reports (decided as the goal; not built).

```toml
# crew/.config/timber.toml, later the flake's (proposed)
[installations.crew.member-mac]
channel = "stable"
roster  = true                      # each member's Mac joins by itself
target.darwin_flake = { input = "crew", flake = "~/.config/nix-darwin" }
```

```console
# launchd, once a day on a member's Mac
$ timber apply member-mac
member-mac  crew  stable  v1.8.0 → v1.9.0
checked: provenance, acceptance, promotion by chuck (passkey)
darwin-rebuild switch: done
reported

$ timber apply member-mac                             # the next day, no move
member-mac  runs v1.9.0, the head of stable: nothing to apply
```
