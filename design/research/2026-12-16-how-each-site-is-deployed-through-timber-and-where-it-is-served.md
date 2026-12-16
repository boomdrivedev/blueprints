# How each site is deployed through timber, and where it is served

The family keeps ten public sites: the two product sites, seven tool
sites and the design books. This page shows how each one reaches its
readers now, and a design in which a site is a component like any
other: sluice checks it, timber's publish records its version, and
timber's apply deploys that version to each place it is served. It
says plainly where timber's publish and apply cannot do that today.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **in flight** (a
change on a bolt that is not merged) or **proposed** (this page's
design, which the person rules on).

## Each site today

| Site | Repository | Served at | Its address in the site's own settings |
|---|---|---|---|
| Boomdrive | boomdrive | `boomdrive.dev` | `https://boomdrive.dev` |
| timber | timber | `timber.dev` | `https://timber.dev` |
| flume | flume | `boomdrivedev.github.io/flume/` | same |
| sluice | sluice | `boomdrivedev.github.io/sluice/` | same |
| Boom | boom | `boomdrivedev.github.io/boom/` | `agentplot.github.io/boom`, which answers 404 |
| headwater | headwater | `boomdrivedev.github.io/headwater/` | `agentplot.github.io/headwater`, which answers 404 |
| millpond | millpond | `boomdrivedev.github.io/millpond/` | `agentplot.github.io/millpond`, which answers 404 |
| eddy | eddy | `boomdrivedev.github.io/eddy/` | `agentplot.github.io/eddy`, which answers 404 |
| sounding | sounding | `boomdrivedev.github.io/sounding/` | not read |
| the design books | blueprints | `boomdrivedev.github.io/blueprints/` | `agentplot.github.io/blueprints`, which answers 404 |

**Built.** Every site is served by GitHub Pages. Each repository has
its own workflow, `pages.yml`, which runs on each push to main that
changes the site, builds the site again on GitHub's machine by steps
of its own, and deploys it with GitHub's own Pages actions. timber
takes no part: no site is a version, and nothing records which build
is live.

```mermaid
flowchart LR
  merge["merged into main"] --> job["pages.yml<br/>its own build steps"]
  job --> pages["GitHub Pages"]
```

## The design: a site is a component like any other

**Proposed.** A site is a component of its repository's timber policy,
with its own paths, so a change to the site alone makes a site version
and no version of the tool. It follows the same path as every other
component:

```mermaid
flowchart LR
  gate["sluice<br/>checks the merge"] --> publish["timber publish<br/>records the site version"]
  publish --> beta["beta moves<br/>signed by main's job"]
  beta --> cloud["the cloud starts<br/>the repository's timber job"]
  cloud --> apply["timber apply<br/>in timber's action,<br/>setup = proto"]
  apply --> served["where the site is served:<br/>GitHub Pages or Cloudflare"]
  apply --> report["signed report:<br/>this version is live"]
```

| Step | What does it | State |
|---|---|---|
| The merge is checked | sluice's gate, which runs the site's tasks | built |
| The site's version is recorded | `timber publish`, in the one step of timber's action on each push to main | built (`timber-runs-in-a-ci-job-by-its-own-action`) |
| `beta` moves to it | main's job, by `timber follow` after the publish | built (`mains-ci-job-runs-timber-follow-after-its-publish`) |
| The repository's timber job starts | the cloud, when `beta` is ahead of what the site last reported | built in the cloud's GitHub client; decided (`an-apply-runs-wherever-the-operator-binds-it`) |
| The job gets the tree's tools | timber's action installs proto and the version's `.prototools` pins | decided (`an-installation-applied-in-ci-names-its-setup`); in flight |
| The version is deployed | `timber apply` through the installation's target, at the version's revision | see the gaps below |

Where the site is served is only the installation's target. A tool's
site in its repository's `.config/timber.toml`:

```toml
# The site: a component of its own. Its version is the merged commit,
# as each version of flume, Boom and millpond is now.
[[component]]
name = "site"
outputs = []
paths = ["site/**"]
prefix = "site-v"

# Served by GitHub Pages, deployed by the repository's timber job.
[installations.site.pages]
channel = "beta"
runs = { ci = "github-actions" }
setup = "proto"
target.github_pages = {}       # proposed: no such target is built
```

Served by Cloudflare in its place, only the installation changes:

```toml
[installations.site.cloudflare]
channel = "beta"
runs = { ci = "github-actions" }
setup = "proto"
target.wrangler = {}           # proposed: an adapter definition, below
```

No workflow builds the site by steps of its own, and none names a
tool's version: `pages.yml` goes, and the job that deploys the site is
the timber job, whose one step is timber's action.

## Where timber's publish and apply cannot do it today

1. **The tree's tools in the job.** timber reading `setup` beside the
   installation's binding, and timber's action installing proto and the
   version's pins before the apply, are decided and not merged. The
   bolts `an-environment-names-the-setup-its-ci-runs` (timber) and
   `timbers-action-applies-at-the-versions-revision` (timber-action)
   carry them. Until both merge, an apply in a GitHub job has no bun
   and no moon to build a site with.
2. **The site's built files in the version.** A publish ships built
   files only from the gate's build: a cache entry that a passing
   verdict names (`a-publish-with-verdicts-asks-the-build-seam-for-nothing`).
   A pool's job pushes its cache entries through timber's action, which
   is in flight, and no gate on a host pushes its build to timber at
   all. A publish in timber's action has no setup of its own, so it
   cannot build the site either. So the site's version is its merged
   commit, and the apply builds the site at that commit, by the site's
   own build task, with the tools that `setup` gives.
3. **GitHub Pages.** timber has no target for it. An adapter
   definition cannot reach it either: GitHub takes a Pages deploy only
   as a file that a running job uploads, with that job's own token, and
   no command-line tool does that. It needs a `github_pages` target in
   timber, as `github_release` is a target in timber. It runs only in
   the repository's timber job, which is where its binding puts it.
4. **Cloudflare.** An adapter definition reaches it with nothing new in
   timber, since `wrangler deploy` is a command, once `setup` is
   merged. A Worker serves `boomdrive.dev` only from the account that
   holds the zone, production's, and a Workers key there can change
   the cloud's own Worker.

## Choice 1: where the site is deployed

| Option | What timber needs | Cost |
|---|---|---|
| **A. GitHub Pages** (recommended) | a `github_pages` target in timber | code in timber beside `github_release` |
| B. Cloudflare | an adapter definition | a Workers key in production's account, which reaches the cloud's own Worker |

**Recommended: A.** `boomdrive.dev` and `timber.dev` are decided on
GitHub Pages, the job holds no key at all, only GitHub's own token for
its own Pages site, and the one new piece is a target of the kind
timber already has.

## Choice 2: the address of each tool's site

| Option | Addresses | What it takes | Cost |
|---|---|---|---|
| **A. each tool's name under `boomdrive.dev`** (recommended) | `flume.boomdrive.dev`, `sluice.boomdrive.dev`, and so on | one CNAME record each in production's program, beside the records it declares now; each Pages site's custom domain set once, as for `boomdrive.dev` | a production deploy, on the person's yes, to add the records; GitHub redirects each `github.io` address on its own |
| B. a path, `boomdrive.dev/flume/` | one address for every site | GitHub serves project sites under a path only beneath the organization's own site, a repository named `boomdrivedev.github.io`, so Boomdrive's site moves out of the boomdrive repository | every Pages site of the organization appears under `boomdrive.dev`, wanted or not |
| C. `boomdrivedev.github.io/<tool>/` | as now | the four sites and the books that name `agentplot.github.io` correct their address | the tools' addresses read as GitHub's, not Boomdrive's |

**Recommended: A.** Each site stays its own repository's Pages site,
and production's program declares each record as it does now. The
design books stay at `boomdrivedev.github.io/blueprints/`, since they
are the design's working copy.

```mermaid
flowchart TB
  zone["boomdrive.dev<br/>production's program declares each record"]
  zone --> apex["boomdrive.dev → Boomdrive's site"]
  zone --> f["flume.boomdrive.dev → flume's site"]
  zone --> s["sluice.boomdrive.dev → sluice's site"]
  zone --> more["boom, headwater, millpond, eddy, sounding"]
  zone --> app["app.boomdrive.dev → Boomdrive Cloud"]
  tzone["timber.dev"] --> tapex["timber.dev → timber's site"]
  tzone --> tapp["app.timber.dev → timber's console"]
```

## Choice 3: which channel a site follows

| Option | When a site change goes live | Cost |
|---|---|---|
| **A. `beta`** (recommended) | when it is merged, as now | none beyond today |
| B. `stable` | on a person's yes in the cloud | a yes for each wording fix on ten sites |

**Recommended: A.** A change to what a site shows is content work
(`a-change-to-what-the-site-shows-is-content-work`), and the merge is
its yes. A broken site goes back by moving `beta` back one version.

## What the talk decided

- **The person, 2026-12-16:** a site is a component like any other.
  timber's publish records its version, and timber's apply deploys it
  to each installation in timber's action, with the installation's
  `setup = "proto"` giving the tree's pinned tools. No workflow writes
  a tool version or a build step of its own. Where a site is served,
  GitHub Pages or Cloudflare, is only the installation's deploy.
- Choices 1 to 3 wait on the person.

## Found while reading

- boom, headwater, millpond and eddy name `agentplot.github.io` as
  their site's address in `site/astro.config.mjs`, and blueprints in
  `scripts/books-site.sh`; that address answers 404.
- boomdrive's `pages.yml` says `site-address/` declares the custom
  domain, and `site-address/` is still on main, though
  `boomdrive-dev-serves-the-site-at-its-apex-and-production-at-app`
  keeps no program of boomdrive's own for its address.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: timber `5438db19`,
timber-action `c96c47e`, boomdrive `451be153`, boomdrive-cloud
`47a92b4cf`, flume `8030a68e7`, sluice `cfd0e10e9`, boom `58f77a25`,
headwater `8a5171d`, millpond `233a1d2`, eddy `86b19bb`, blueprints
`5d7f2be`; the bolts in flight from their branches on GitHub. Each
Pages site's address, custom domain and source were read from GitHub's
Pages API, and each address was fetched, the same day. Boom's claims
were read with `boom show` and `boom search` in the boomdrive drive at
entry 5838.
