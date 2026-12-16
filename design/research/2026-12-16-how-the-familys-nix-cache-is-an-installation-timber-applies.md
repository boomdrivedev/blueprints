# How the family's Nix cache is an installation timber applies

The family's Nix cache, `boomdrive` on Cachix, holds the set's
binaries, so a host gets each tool without building it. Today two of
boomdrive's own workflows fill it. This page shows what runs now, and a
design in which the cache is one more installation of the flake in
`.config/timber.toml`. Each tool's merge checks build its binaries once,
timber keeps those bytes, and timber's apply puts the same bytes in the
cache, in the one `timber.yml` that every merge and every deploy runs.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **proposed** (a claim
that waits in Boom), **the person's** (decided in this talk) or **my
design** (this page's, for the person to take or change).

## What the talk decided

Each decision is the person's, on 2026-12-16.

1. **The cache takes beta, stable and each bolt's version.** Each
   system has three installations of the cache: one follows `beta`, one
   `stable`, and one `alpha/*`. A host that installs any version a
   channel names, a bolt's among them, finds its binaries in the cache.
2. **The cache's token stays in 1Password, as now.** How timber reads a
   credential, this one among them, is for an elaboration of its own on
   timber and secrets.

Open: where the set's bytes come from, below.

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
| Each tool in the set | built from its source at its release tag, through the tool's own flake; Rex and Boomdrive's closed binary are taken as archives by their digest | built; decided (`the-flakes-set-is-each-tool-at-a-release-tag`) |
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
- A cache keeps no mark of what was pushed, so the apply's report says
  that it cannot read what the cache runs, and an apply of a version
  already pushed uploads nothing.

timber's store on GitHub's registry keeps each file of a version as one
blob, named by the digest of its bytes (built,
`crates/timber/src/profiles/store/registry`, `oci.rs`). So any reader
that ghcr.io lets pull can fetch one file by its digest.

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
- Every tool of the family has a command line built for each system by
  its merge checks, on a bolt as on main (decided,
  `every-family-tool-has-a-command-line-for-each-system-and-a-site`,
  `a-bolts-merge-builds-the-same-files-as-a-merge-into-main`). Today
  only sluice declares its three archives.

## Why a machine of each system pushes its set

A Nix cache takes a store path only from a Nix store that holds it.
`cachix push` and `attic push` read each path from the pushing
machine's own `/nix/store`, pack it and send it. Nix puts a path in a
store only by making it on that machine, from its recipe, or by fetching
it from a cache. A path for macOS is made only on a Mac.

So the machine that pushes a system's set first makes that set in its
own store. What it costs to make depends on where the bytes inside come
from:

| The flake's package of a tool | Making the set's paths | The bytes in the cache |
|---|---|---|
| built from the tool's source at its release tag (today) | compiles each tool: 3 to 9 minutes for each system | a second build, after the tool's own merge checks built it |
| the archive that the tool's merge checks built, fetched from timber's store by its digest (my design) | fetches and unpacks each archive; compiles no tool | the bytes the tool's merge checks built, the same digest |

## The design

The bytes of each tool are built once, by its own merge checks. timber
keeps them. The flake takes them by their digest, and the cache's apply
puts them in the cache unchanged.

```mermaid
flowchart LR
  subgraph tool["flume"]
    fc["merge checks<br/>build flume for each system"] --> fp["publish<br/>three archives in timber's store"]
  end
  subgraph flake["boomdrive"]
    pin["the flake names flume's<br/>archives by digest"] --> bc["merge checks on deneb<br/>list each system's store paths"]
    bc --> bp["publish<br/>the three lists"]
  end
  fp -.digest.-> pin
  bp --> ch["beta, stable, alpha/*"]
  ch --> ap["apply on each system's machine<br/>fetch, unpack, check, push"]
  fp -.same bytes.-> ap
  ap --> cachix[("boomdrive<br/>on Cachix")]
```

1. **Each tool's merge checks build its command line for each system,
   and its publish keeps the archives in timber's store.** Decided;
   built for sluice alone.
2. **The flake takes each tool's command line as those archives, by
   their digest** (my design). A pin's move names the new version's
   digests, as the flake's lock names a tool's release now. Nix fetches
   each archive from timber's store with `oras`, which nixpkgs packages
   and which asks ghcr.io for a reader's token, and checks the bytes
   against the digest. A tool that publishes no archives yet stays
   built from its source at its release tag, until it does.
3. **boomdrive's merge checks list each system's store paths** (my
   design). A check on deneb evaluates the flake and builds nothing. The
   version carries three lists, `set-x86_64-linux`,
   `set-aarch64-linux` and `set-aarch64-darwin`, which the publish
   takes from the checks as it takes `install.sh` and `versions.json`.
4. **The cache's apply makes the list's paths on a machine of the
   list's system, then pushes them** (my design). timber's action
   installs Nix, since the job builds Nix packages. The apply checks
   out the version's revision and makes every package of the flake for
   its system. It refuses unless the paths it made are the version's
   list. A tool's archive is fetched and unpacked; only the flake's own
   small files, such as the launcher, are built. Then it pushes the
   paths.
5. **Each installation names its machine** (my design). The cloud's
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

# A check on deneb writes each list by evaluating the flake.
[build.outputs."set-x86_64-linux"]
task = "nix:set-x86_64-linux"

# Three installations for each system: beta, stable and every bolt's.
[installations.flake.cache-x86_64-linux-beta]
channel = "beta"
runs = { ci = "github-actions", machine = "ubuntu-24.04" }
setup = "nix"
target.nix_cache = { cachix = "boomdrive", credential = "cachix-boomdrive", closures = ["set-x86_64-linux"], build = "packages" }

[installations.flake.cache-x86_64-linux-stable]
channel = "stable"
# the rest as beta's

[installations.flake.cache-x86_64-linux-alpha]
channel = "alpha/*"
# the rest as beta's

# The same three for aarch64-linux on ubuntu-24.04-arm, and for
# aarch64-darwin on macos-15, each with its own list.
```

```nix
# boomdrive/flake.nix: flume's package for one system
flume = boomdrive.lib.fromTimber {
  registry = "ghcr.io/boomdrivedev/timber/boomdrivedev/flume";
  file = "flume-aarch64-darwin.tar.gz";
  digest = "sha256:<the version's digest>";
};
```

### What changes in each tool

| Tool | Change | State |
|---|---|---|
| each family tool | declares its command line's archives for each system, as sluice does | decided; built for sluice |
| boomdrive's flake | takes each tool's archives from timber's store by their digest | my design; changes `the-flakes-set-is-each-tool-at-a-release-tag`, under which a prebuilt binary in place of the flake's own recipe breaks the rule |
| boomdrive | the three lists as checks on deneb; nine installations; `publish.yml` and `cache.yml` go | my design; the installations' channels are the person's |
| boomdrive | the boot runs in the flake's merge checks | decided, not built (`the-boot-starts-a-place-before-a-set-reaches-a-box`) |
| timber | `nix_cache` makes the list's paths at the version's revision, checks them against the list, then pushes | my design; today it makes nothing |
| timber | `runs` names its `machine`, and timber writes `timber.yml` with the job on the dispatch's machine | my design |
| timber-action | knows the setup `nix`: installs Nix's own release, checked by its digest, on Linux and on macOS | my design; today it knows `proto` alone (`timbers-action-installs-the-installations-setup-from-its-own-pins`, proposed) |
| sluice | its setup list, which timber takes, holds `nix` | decided for pools (`a-pool-names-the-setup-of-its-machines`); the list is not built |
| timber and timber-action | the cache's apply reads Cachix's token from 1Password | the person's: kept as now; how is the secrets elaboration's |

`cache.yml` goes only once the boot runs in the merge checks, since
`cache.yml` holds the only boot today. The cache's apply moves into
`timber.yml` once the secrets elaboration says how timber's one step
reads a token from 1Password.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: boomdrive
`0d11dd46e` (`.github/workflows/cache.yml`, `publish.yml`,
`.config/timber.toml`, `.config/sluice.toml`, `flake.nix`), timber
`5438db195` (`crates/timber/src/profiles/target/nix_cache`,
`crates/timber/src/profiles/store`), timber-action `b086a8d76`
(`README.md`), sluice `cfd0e10e9` (`.config/timber.toml`). The run
times and failures are GitHub's records of `cache.yml`'s last 40 runs.
Boom's claims were read with `boom show` and `boom search` in the
boomdrive drive at entry 6160.
