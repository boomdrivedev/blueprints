# How every merge runs one timber workflow

A unit merged into a bolt and a bolt merged into main run the same
timber workflow: timber publishes the merged commit as a version, moves
each channel that follows it, and the cloud then applies that version
wherever something follows the channel. A bolt's merge gets a
prerelease version that can be deployed. This page shows what runs
today, the one workflow, and the choices the talk settles.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **proposed** (a claim
that waits in Boom, or this page's design).

## What runs today

```mermaid
flowchart LR
  unit["unit"] -->|sluice| bolt["bolt"]
  bolt -->|sluice| main["main"]
  main --> release["release.yml<br/>publish, follow"]
  cloud["the cloud"] -.dispatch.-> timberyml["timber.yml<br/>apply"]
  bolt -.-> nothing["nothing runs"]
```

| Step | What runs it | State |
|---|---|---|
| A unit merges into a bolt, and a bolt into main | sluice, by a push to GitHub; main and `bolt/*` move only through sluice | built (each repository's `.config/sluice.toml`) |
| Main's merge is published and its channels follow | `release.yml`, one step of `boomdrivedev/timber-action`, in boom, flume, millpond, rollway and weir | built (`mains-ci-job-runs-timber-follow-after-its-publish`, `timber-action-publishes-and-follows-a-push-of-the-default-branch`, proposed) |
| sluice's main is published | the `publish` job of sluice's `ci.yml`, 45 lines of its own shell and Nix | built; the odd one out |
| A version is applied where something follows its channel | `timber.yml`, which the cloud starts by dispatch, one step of the same action | decided (`timber-runs-in-a-ci-job-by-its-own-action`); no repository has one yet |
| A bolt's merge is published | nothing: the action refuses a push of any branch but main | built (timber-action's README, "The push") |

Two files hold one job. `release.yml` runs the action on a push of
main, and `timber.yml` runs the same action on the cloud's dispatch.
The action already chooses what to do from the event that started it.

## The one workflow

**Decided by the person, 2026-12-16:** one file, `timber.yml`, with one
job of one step. It runs on a merge into main or into any bolt, and on
the cloud's dispatch. timber writes it, as sluice writes its own
workflows, and no repository keeps a `release.yml`.

```mermaid
flowchart LR
  u["unit"] -->|merged| b["bolt"]
  b -->|merged| m["main"]
  b --> t(["timber.yml"])
  m --> t
  c["the cloud"] -->|dispatch| t
  t --> p["publish"]
  p --> f["follow"]
  f -.channel moved.-> c
  t --> a["apply"]
```

```yaml
# .github/workflows/timber.yml, written by timber
name: timber
on:
  push:
    branches: [main, 'bolt/**']
  delete:
  workflow_dispatch:
    inputs:
      drive: {required: true}
      component: {}
      environment: {}
      after: {}
permissions: {}
jobs:
  timber:
    runs-on: ubuntu-latest
    environment: ${{ inputs.environment }}
    concurrency:
      group: timber-${{ inputs.environment || inputs.after || github.ref }}
      cancel-in-progress: false
    permissions:
      contents: write
      id-token: write
      packages: write
    steps:
      - uses: boomdrivedev/timber-action@v1
        with:
          registry: ${{ vars.TIMBER_REGISTRY }}
          drive: ${{ vars.TIMBER_DRIVE }}
```

| Started by | The action runs | State |
|---|---|---|
| a merge into main | `timber publish`, then `timber follow` for each version | built for main (`timber-action-publishes-and-follows-a-push-of-the-default-branch`, proposed) |
| a merge into a bolt | the same two commands, naming the bolt's branch | proposed |
| the cloud's dispatch naming an environment | `timber apply` at the version's revision | decided (`timber-runs-in-a-ci-job-by-its-own-action`) |
| the cloud's dispatch naming an `after` channel | `timber follow` | decided (same claim) |
| a bolt's branch deleted | timber closes the bolt's channel and takes down each preview that followed it | proposed |

- Each branch publishes one merge at a time and cancels none, so each
  version is named from the one before it. Each environment applies one
  version at a time.
- The job is granted `contents: write` on a dispatch too, which only a
  publish needs to push its tag. That is the cost of one job.

## A bolt's version

**Decided by the person, 2026-12-16:** a version published from a bolt
is a prerelease named for the version main would give if the bolt were
merged now, then the bolt's name, then a count.

```text
main is at v0.30.2, and bolt/flume-reads-its-store holds a feature

v0.31.0-bolt.flume-reads-its-store.1   first unit merged into the bolt
v0.31.0-bolt.flume-reads-its-store.2   second unit
v0.31.0-bolt.flume-reads-its-store.3   main's newest merge taken into the bolt
v0.31.0                                the bolt merged into main
```

- timber tags each such version on the commit that sluice merged into
  the bolt. Main's own names do not change: `vX.Y.Z` for a feature or
  a fix, `vX.Y.Z-pre.N` for upkeep alone
  (`a-version-is-timbers-name-for-a-landing-and-beta-and-stable-share-it`).
- Every bolt version sorts before main's prereleases of the same
  version and before the release itself, so no bolt version is ever
  taken for a newer release.
- The count is the bolt's own, and starts again at 1 when the version
  main would give changes, as main's prerelease count does. That is my
  choice: it keeps one counting rule for every prerelease.
- When sluice takes main's newest merge into a bolt, the bolt's
  contents change, so that merge is published like any other. That is
  my choice, from the person's rule that a merge into a bolt and a merge
  into main run the same steps. Its cost is a version for each bolt at
  each of main's merges that touches the component.
- Each tag stays after the bolt is merged into main, so a record of what
  ran keeps its name.

## What a bolt's version carries

**Decided by the person, 2026-12-16:** a version carries the files that
its own merge built, and a bolt's merge builds the same files as main's.
Nothing in timber tells a bolt from main. The branch's checks in
`.config/sluice.toml` build a tool's archives, and every tool's bolts
require the same archive builds as its main. timber's publish builds a
site's archive, on a bolt as on main
(`a-site-is-a-component-that-timber-publishes-and-applies`, decided). So
every version, a bolt's or main's, can be installed or deployed.

```toml
# .config/sluice.toml
[branches."bolt/*"]
required = [
  "#check-static",
  "cli:dist-aarch64-darwin",
  "cli:dist-x86_64-linux",
  "cli:dist-aarch64-linux",
]
trust = ["sessions", "forge"]

[branches."bolt/*".systems_for]
"cli:dist-aarch64-darwin" = ["pool-macos-arm64"]
"cli:dist-x86_64-linux" = ["linux-x64"]
"cli:dist-aarch64-linux" = ["linux-arm64"]
```

| Component | What each version carries | How it reaches where it runs |
|---|---|---|
| a tool's command line, such as sluice's three archives | the archives the pool built for that merge, on a bolt as on main | a host installs it from `beta`, or from a bolt's `alpha/<bolt>` |
| a site | `site.tar.gz`, which timber's publish builds with the component's `setup = "proto"` | `timber apply` deploys the archive through `cloudflare_workers`, and builds nothing |

- The pool builds the archives on GitHub's machines, one of them macOS,
  so each unit merged into a bolt waits for those builds. deneb runs
  none of them.
- Today sluice's bolts require only `#check-static`. That line cites
  `a-bolts-gate-runs-the-unit-and-seam-tiers-and-mains-gate-adds-the-binary-tier`,
  which Boom holds with no accepted version.

Every tool of the family has a command line built for each processor
and system it runs on, and a site (the person, 2026-12-16). Today only
sluice's `timber.toml` declares its archives; boom, flume, millpond,
rollway and weir declare none, and a host takes each of them through
Boomdrive's flake (each repository's `.config/timber.toml`, built). So
the rule above reaches every tool once each declares its archives as
sluice does. The Boomdrive repository holds the flake and its site, and
will hold a tool that packs the cloud's pages for use on one machine.

## Where a bolt's version goes

**Decided by the person, 2026-12-16:** timber takes branches by a
wildcard. Each bolt gets an alpha channel of its own, named from its
branch and made at its first merge, `alpha/<bolt>`. An installation is
written once, for `alpha/*`, and timber deploys each bolt's channel
through it; no repository keeps settings for each bolt. Each publish
stays in timber's store with its prerelease version, where it can be
moved like any other version, and the apply's variables from timber
give each bolt an address of its own.

```mermaid
flowchart LR
  bm["merged into<br/>bolt/flume-reads-its-store"] --> pub["publish<br/>v0.31.0-bolt.flume-reads-its-store.2"]
  pub --> ch["alpha/flume-reads-its-store"]
  ch --> ap["apply"]
  ap --> url["alpha-flume-reads-its-store-eddy<br/>.workers.dev"]
  mm["merged into main"] --> pub2["publish v0.31.0"]
  pub2 --> beta["beta"]
  beta --> ap2["apply"]
  ap2 --> live["eddy.boomdrive.dev"]
```

How timber holds it (my design, from the person's rule):

```toml
# .config/timber.toml
# Each bolt's merges move a channel of its own, made at its first merge.
# In a repository of more than one component, each component writes its
# own, as [channels.sluice."alpha/*"].
[channels."alpha/*"]
branches = "bolt/*"
prereleases = true

# Main's merges move beta, as now.
[installations.site.live]
channel = "beta"
runs = { ci = "github-actions" }
setup = "proto"
target.cloudflare_workers = { account = "<production's account id>", credentials = { CLOUDFLARE_API_TOKEN = "cloudflare-sites" } }

# One preview for every alpha channel, each at its own address. With
# preview set, the adapter uploads the version under that preview name
# and leaves the live Worker as it is.
[installations.site.preview]
channel = "alpha/*"
runs = { ci = "github-actions" }
setup = "proto"
target.cloudflare_workers = { account = "<production's account id>", preview = "{{channel}}", credentials = { CLOUDFLARE_API_TOKEN = "cloudflare-sites" } }
```

| Piece | What it does | State |
|---|---|---|
| `{{version}}`, `{{tag}}`, `TIMBER_VERSION`, `TIMBER_TAG` | name the applied version in an apply's runs and variables | built (timber's adapter definitions) |
| `[channels."alpha/*"]` with `branches` | each branch the pattern matches moves the channel of the same name under `alpha/` | proposed |
| `channel = "alpha/*"` on an installation | one installation applied for each channel the pattern matches, each reported on its own | proposed |
| `{{channel}}` and `TIMBER_CHANNEL` | name the channel an apply deploys, so each bolt gets its own address | proposed |
| `preview` of `cloudflare_workers` | uploads the version as a preview of the site's Worker, `wrangler versions upload --preview-alias`, and deploys nothing live | proposed |
| the cloud's dispatch names the channel | so the job applies the preview of one bolt | proposed |

Each site is a Worker of its own in production's Cloudflare account,
deployed by `cloudflare_workers`, and follows `beta`
(`boomdrives-own-sites-deploy-to-cloudflare-workers-through-timber`,
`timber-ships-an-adapter-for-each-place-a-site-is-served`, decided). The
key that deploys a site is in the GitHub environment of the
repository's timber job, which only the job on main reads. The cloud's
dispatch runs that job on main for a bolt's preview too, so no run on a
bolt reads the key.

## A deployed preview or a preview on a host

**Decided by the person, 2026-12-16:** a repository chooses, for each
preview of a bolt, whether timber's apply deploys it to a target or
sluice runs it as a preview on a host. Until now one way held for every
bolt: sluice's preview on a host the member picks, started from the
bolt's drawer in the cloud
(`a-preview-starts-from-the-drawer-of-landed-work-or-a-bolt`, decided).
That way stays, as one of the two.

The choice is the preview's own `runs` (my design, from the person's
rule):

```toml
# a site: timber deploys each bolt to its own address
[installations.site.preview]
channel = "alpha/*"
runs = { ci = "github-actions" }
setup = "proto"
target.cloudflare_workers = { account = "<production's account id>", preview = "{{channel}}", credentials = { CLOUDFLARE_API_TOKEN = "cloudflare-sites" } }

# the cloud's control plane: sluice runs each bolt on a host the member
# picks, from the bolt's drawer, with a stand-in sign-in and no key
[installations.control-plane.preview]
channel = "alpha/*"
runs = { sluice = "preview" }
```

| `runs` | Who starts it | Where it runs | What it costs |
|---|---|---|---|
| `{ ci = "github-actions" }` with a target | the cloud, at each move of the bolt's channel | the target, at an address of the bolt's own | the target's key in the repository's job |
| `{ sluice = "preview" }` | a member, from the bolt's drawer | a host the member picks | nothing outside the host; the address opens only where the host is reached |

Either way the bolt's channel moves at each merge, so the drawer and
the deployed preview show the same version.

## When a bolt is gone

**Decided by the person, 2026-12-16:** when a bolt's branch is deleted,
timber closes the bolt's alpha channel and takes down each preview that
followed it. sluice deletes a bolt's branch once its work is merged
(sluice's branch lifecycle, built). The bolt's versions and their tags
stay in timber's store.

- `timber.yml` runs on GitHub's `delete` event too, and timber's action
  acts only on a deleted branch that a channel's `branches` pattern
  names.
- Each way of serving a site gains a removal step beside its apply.
  For a Worker's preview, that step removes the bolt's preview name.
  Whether Cloudflare removes a preview name by a command is not yet read.
- A bolt whose branch is never deleted keeps its preview.

## What the talk decided

Each choice was the person's, on 2026-12-16, from the options this page
shows. The story of sluice's and eddy's workflows and `timber.toml`,
before and after, was approved in Crit with no comments.

| Decision | In Boom |
|---|---|
| One `timber.yml`, one job of one step, runs every merge, every deploy and a bolt's deletion | `every-merge-and-each-deploy-runs-one-timber-workflow`; amends `timber-signs-in-a-ci-job-by-its-workflow-identity` and `a-ci-job-reaches-its-drives-timber-store-by-its-forge-identity` |
| A bolt's version is the coming version, the bolt's name and a count | `a-bolts-version-is-the-coming-version-the-bolts-name-and-a-count`; amends `a-version-is-timbers-name-for-a-landing-and-beta-and-stable-share-it` |
| A version carries the files its merge built, and a bolt builds the same files as main | `a-bolts-merge-builds-the-same-files-as-a-merge-into-main` |
| Every tool has a command line for each system, and a site | `every-family-tool-has-a-command-line-for-each-system-and-a-site` |
| Each bolt moves `alpha/<bolt>`, made by a pattern, closed with its branch | `each-bolt-moves-an-alpha-channel-of-its-own` |
| Each preview is deployed by timber or run by sluice, as its installation says | `a-bolts-preview-is-deployed-by-timber-or-run-by-sluice-as-its-installation-says` |

The narrative `how-every-merge-runs-one-timber-workflow` includes each.
The person accepted the narrative and its nine claims in Boom, entry
6130.
Its decisions change four claims whose text waits on a new version:
`a-versions-tag-names-the-commit-that-main-landed`,
`a-channel-is-its-component-and-its-name`,
`mains-ci-job-runs-timber-follow-after-its-publish` and
`timber-action-publishes-and-follows-a-push-of-the-default-branch`.
Each has a newer draft of the design agent's in Boom, and the design
agent folds the change into it. `a-preview-starts-from-the-drawer-of-landed-work-or-a-bolt`
stays true for a preview that sluice runs.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: sluice `cfd0e10e9`,
timber `5438db19`, timber-action `b086a8d`, boom `d11d67d2`, flume
`685dc02a5`, millpond `233a1d2`, rollway `b493fd9`, weir `47799db3`,
eddy `3f2e7f5`. Boom's claims were read with `boom show` in the
boomdrive drive at entry 5840, and the site talk's, which the person
accepted in entries 6103 and 6104, at entry 6113.
