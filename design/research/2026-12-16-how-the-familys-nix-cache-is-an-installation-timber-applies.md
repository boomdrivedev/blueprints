# How the family's Nix cache is an installation timber applies

The family's Nix cache, `boomdrive` on Cachix, holds the set's
binaries, so a host gets each tool without building it. Today two of
boomdrive's own workflows fill it. This page shows what runs now, and a
design in which the cache is one more installation of the flake in
`.config/timber.toml`. timber's apply pushes each version to the cache,
in the one `timber.yml` that every merge and every deploy runs.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **proposed** (a claim
that waits in Boom) or **my design** (this page's, for the person to
take or change).

## What runs today

```mermaid
flowchart LR
  merge["merged into main"] --> publish["publish.yml<br/>Nix, then nix run timber"]
  publish -->|a release| cache["cache.yml"]
  publish -->|a prerelease| none["nothing"]
  cache --> b1["x86_64-linux<br/>build, push"]
  cache --> b2["aarch64-linux<br/>build, push"]
  cache --> b3["aarch64-darwin<br/>build, push"]
  cache --> boot["boot a NixOS box<br/>aarch64-linux"]
  b1 & b2 & b3 --> cachix[("boomdrive<br/>on Cachix")]
```

| Step | What runs it | State |
|---|---|---|
| Each merge into main is published and followed | boomdrive's `publish.yml`: installs Nix, then `nix run .#timber` publish and follow | built (boomdrive `0d11dd46e`) |
| A release calls the cache | `publish.yml`'s job `cache` calls `cache.yml` with the release's tag; a prerelease calls nothing | built |
| The set is built and pushed | `cache.yml`, one job for each system on GitHub's machine of that system: installs Nix, builds every package the flake gives, `cachix push boomdrive` | built |
| The cache's token | a 1Password service account's token is the one secret of the GitHub environment `cachix`; the job reads Cachix's token from the vault | built; decided (`the-set-reaches-a-host-from-the-familys-cache`) |
| A NixOS box boots with the set | `cache.yml`'s job `boot`, after the merge | built; the flake's merge checks should run it (`the-boot-starts-a-place-before-a-set-reaches-a-box`, decided, not built) |

The runs of 2026-12-12, for `v0.56.0` to `v0.57.1`, took these times:

| Job | Minutes |
|---|---|
| build x86_64-linux | 5.6 to 7.7 |
| build aarch64-linux | 2.9 to 3.0 |
| build aarch64-darwin | 5.1 to 8.4 |
| boot aarch64-linux | 4.7 to 8.0 |

Of the last 40 runs of `cache.yml`, the builds never failed. The boot
failed in 32, each after its version was merged and published.

### What timber already does

timber has a Nix cache target, `nix_cache` (built, timber `5438db19`,
`crates/timber/src/profiles/target/nix_cache`):

- A version names a Nix build by one small file of the store paths it
  holds, one path on each line. timber's store keeps that file and no
  store path. The paths are the cache's (decided,
  `a-nix-closure-is-one-artifact-naming-its-roots`).
- Apply reads the file, checks that every path is in the Nix store of
  the machine that applies, and pushes them with `cachix push`, or
  `attic push`. It builds nothing and fetches nothing, and refuses a
  path the machine does not hold (decided,
  `the-fleets-cache-holds-a-closures-paths`,
  `the-nix-cache-target-pushes-to-cachix-and-to-attic`).
- Cachix's token is a credential that the installation names, handed
  to that one run of `cachix` and written nowhere (decided,
  `timber-keeps-no-credential`).
- A cache keeps no mark of what was pushed, so the apply's report says
  that it cannot read what the cache runs, and an apply of a version
  already pushed uploads nothing.

### The rules the design must keep

- Every merge and each deploy run one workflow, `timber.yml`, of one job
  and one step, timber's action. No other workflow publishes or deploys
  (decided, `every-merge-and-each-deploy-runs-one-timber-workflow`).
  So `publish.yml` and `cache.yml` go.
- Nix is installed on GitHub's machines only in a job that builds Nix
  packages (decided,
  `nix-is-installed-on-a-github-hosted-runner-only-to-build-nix-packages`).
- A publish takes each output from what sluice's checks built, and
  builds none of it (decided,
  `publish-offers-only-what-the-verdicts-name-and-moves-nothing`).
- beta takes each release, and a prerelease of main waits for the next
  release. Each bolt moves `alpha/<bolt>` (decided,
  `a-version-is-timbers-name-for-a-landing-and-beta-and-stable-share-it`,
  `each-bolt-moves-an-alpha-channel-of-its-own`).

These leave one problem. timber's cache target pushes only what the
machine that applies holds, and that machine is a fresh GitHub machine
with no Nix store. Something must build the set on a machine of each
system, and the same machine must push it.

## The design

```mermaid
flowchart LR
  subgraph checks["sluice's checks on deneb"]
    eval["list each system's<br/>store paths"]
  end
  checks -->|merged| pub["timber.yml: publish<br/>takes the three lists"]
  pub --> beta["beta moves"]
  beta --> a1["timber.yml: apply<br/>cache-x86_64-linux<br/>ubuntu-24.04"]
  beta --> a2["timber.yml: apply<br/>cache-aarch64-linux<br/>ubuntu-24.04-arm"]
  beta --> a3["timber.yml: apply<br/>cache-aarch64-darwin<br/>macos-15"]
  a1 & a2 & a3 --> cachix[("boomdrive<br/>on Cachix")]
```

1. **Each version carries a list for each system** (my design).
   The flake's component gains three outputs, `set-x86_64-linux`,
   `set-aarch64-linux` and `set-aarch64-darwin`. Each is the file of
   store paths of every package that the flake gives for that system.
   A check on deneb makes the three lists by evaluating the flake, and
   builds nothing. So the publish takes them from what the checks made,
   as it takes `install.sh` and `versions.json`.
2. **The cache is three installations of the flake** (my design), one
   for each system, each applied in `timber.yml` on GitHub's machine of
   that system.
3. **The apply builds the set on its machine, then pushes it** (my
   design; choice 1 below). timber's action installs Nix, because the
   job builds Nix packages. The apply checks out the version's revision
   and builds every package that the flake gives for the machine's
   system. It refuses unless the store paths it built are the version's
   list for that system. Then it pushes them. A path that the cache or
   nixpkgs' cache holds is fetched, and nothing else is.
4. **The installation names its machine** (my design). The cloud's
   dispatch passes it to `timber.yml`, whose job runs on it.

```toml
# boomdrive/.config/timber.toml

[[component]]
name = "flake"
outputs = [
  "install.sh", "versions.json",
  "set-x86_64-linux", "set-aarch64-linux", "set-aarch64-darwin",
]
# paths, prefix and the two files' projections as now
projections = {
  "install.sh" = "file", "versions.json" = "file",
  "set-x86_64-linux" = "file", "set-aarch64-linux" = "file",
  "set-aarch64-darwin" = "file",
}

# A check of sluice's on deneb writes each list by evaluating the flake.
[build.outputs."set-x86_64-linux"]
task = "nix:set-x86_64-linux"

# The cache follows beta: each release that a host takes.
[installations.flake.cache-x86_64-linux]
channel = "beta"
runs = { ci = "github-actions", machine = "ubuntu-24.04" }
setup = "nix"

[installations.flake.cache-x86_64-linux.target.nix_cache]
cachix = "boomdrive"
credential = "cachix-boomdrive"
closures = ["set-x86_64-linux"]
build = "packages"

# cache-aarch64-linux on ubuntu-24.04-arm, and cache-aarch64-darwin on
# macos-15, the same with their own lists.
```

```yaml
# .github/workflows/timber.yml, written by timber: the one change is
# the job's machine, which the cloud's dispatch names
jobs:
  timber:
    runs-on: ${{ inputs.machine || 'ubuntu-latest' }}
    environment: ${{ inputs.environment }}
    steps:
      - uses: boomdrivedev/timber-action@v1
        with:
          registry: ${{ vars.TIMBER_REGISTRY }}
          drive: ${{ vars.TIMBER_DRIVE }}
          credentials: |
            cachix-boomdrive=${{ secrets.CACHIX_BOOMDRIVE }}
```

### What changes in each tool

| Tool | Change | State |
|---|---|---|
| timber | `nix_cache` builds the flake's packages the table's `build` names, at the version's revision, checks them against the list, then pushes | my design; today it builds nothing |
| timber | `runs` names its `machine`; timber writes `timber.yml` with the job on the dispatch's machine, and a `credentials` line for each credential a CI installation names | my design |
| timber-action | knows the setup `nix`: installs Nix's own release, checked by its digest, on Linux and on macOS | my design; today it knows `proto` alone (`timbers-action-installs-the-installations-setup-from-its-own-pins`, proposed) |
| sluice | its setup list, which timber takes, holds `nix` | decided for pools (`a-pool-names-the-setup-of-its-machines`); the list is not built |
| the cloud | starts each cache installation's apply on beta's move, naming its machine | decided for every CI installation (`an-apply-runs-wherever-the-operator-binds-it`); the machine is my design |
| boomdrive | the three lists as checks on deneb; the three installations; `publish.yml` and `cache.yml` go | my design |
| boomdrive | the boot runs in the flake's merge checks | decided, not built (`the-boot-starts-a-place-before-a-set-reaches-a-box`) |

`cache.yml` goes only once the boot runs in the merge checks, since
`cache.yml` holds the only boot today.

## The choices

### 1. Where the set is built for the cache

| | Who builds | Merge waits | A broken build | Cost |
|---|---|---|---|---|
| **A.** The apply builds it, after the merge (my recommendation) | the cache's apply, on GitHub's machine of each system | no longer than now | found after the merge, as now | 3 to 9 minutes on each machine for each release, as now |
| **B.** sluice's checks build it before the merge, and the apply builds again | a check on GitHub's machine of each system, then the apply | each merge into main or a bolt that changes the flake waits for the slowest system, about 8 minutes, more when GitHub's macOS machines queue | never merged | twice the minutes of A; the minutes are free on a public repository |
| **C.** The checks build it and push it to a second cache, and the apply copies it across | a check, then a copy | as B | never merged | the copy installs Nix in a job that builds nothing, which the rule forbids, and code that is not yet merged writes a cache that the apply then trusts |

I recommend A. In 40 runs the builds never failed, so B adds about 8
minutes to each merge and stops nothing. The boot is what failed, and it
moves into the merge checks under its own decided rule.

### 2. Which versions the cache takes

| | Installations | Cost |
|---|---|---|
| **beta only** | three | as now: each release |
| **beta and each bolt's `alpha/<bolt>`** (my recommendation) | six: three for `beta`, three for `alpha/*` | three builds for each merge into a bolt that changes the flake, and the cache grows with each bolt's version |

I recommend both. A bolt's version can be installed on a host
(`a-bolts-merge-builds-the-same-files-as-a-merge-into-main`), and a
host that installs one without the cache builds each changed tool from
source.

### 3. Where the cache's token is kept

| | What the job holds | Change |
|---|---|---|
| **A secret of the GitHub environment that the cache's apply runs in** (my recommendation) | Cachix's token, which writes this cache alone | the decided rule that the token is never a GitHub secret changes |
| **1Password, through a service account, as now** | a service account's token that reads every item of its vault | timber learns to read a credential from 1Password |

I recommend the GitHub environment's secret. It is how a site's deploy
key reaches its apply, and the job then holds one token that writes one
cache, where the service account reads a whole vault.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: boomdrive
`0d11dd46e` (`.github/workflows/cache.yml`, `publish.yml`,
`.config/timber.toml`, `.config/sluice.toml`), timber `5438db195`
(`crates/timber/src/profiles/target/nix_cache`), timber-action
`b086a8d76` (`README.md`), sluice `cfd0e10e9`. The run times and
failures are GitHub's records of `cache.yml`'s last 40 runs. Boom's
claims were read with `boom show` and `boom search` in the boomdrive
drive at entry 6160.
