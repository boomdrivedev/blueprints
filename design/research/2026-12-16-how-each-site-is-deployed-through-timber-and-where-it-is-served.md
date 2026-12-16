# How each site is deployed through timber, and where it is served

The family keeps ten public sites: the two product sites, seven tool
sites and the design books. This page shows how each one reaches its
readers now, what Boom already decides about sites and deploys, and a
design in which timber publishes every site and puts it live.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name) or **proposed** (this
page's design, which the person rules on).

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
changes the site, builds the site again on GitHub's machine, and
deploys it with GitHub's own Pages actions. timber takes no part: no
site is a version, nothing records which build is live, and the bytes
served are a second build made after the merge, never the build that
the gate checked.

```mermaid
flowchart LR
  merge["merged into main"] --> job["pages.yml<br/>builds the site again"]
  job --> pages["GitHub Pages"]
  pages --> reader["reader"]
```

Where the four tool sites and the books name `agentplot.github.io` as
their own address, their canonical links and sitemaps point at a
dead address. The repositories moved to the boomdrivedev organization,
and GitHub serves them at `boomdrivedev.github.io` with no redirect
from the old one.

## What Boom already decides

- **Decided.** `boomdrive.dev` serves Boomdrive's site at its apex
  from GitHub Pages; the cloud's production program declares the
  zone's records, and the Pages site keeps its custom domain as a
  setting (`boomdrive-dev-serves-the-site-at-its-apex-and-production-at-app`).
  **Built:** `workers/control-plane/stages.ts` in boomdrive-cloud
  declares the four A, four AAAA and the `www` records for
  `boomdrive.dev` and for `timber.dev`.
- **Decided.** `boomdrive.dev` and `timber.dev` each serve their
  product's site from its public repository, with no price
  (`each-products-site-holds-no-price-and-the-cloud-serves-its-pricing`).
- **Decided.** timber deploys an environment by three answers in the
  repository's `.config/timber.toml`: the channel it follows, the
  adapter that puts a version into the system, and what runs the
  apply (`how-timber-applies-an-environment`,
  `timber-meets-each-system-through-an-adapter`,
  `an-apply-runs-wherever-the-operator-binds-it`).
- **Decided.** In a GitHub job, the apply is one step of timber's own
  action, in the job that timber's setup writes, which the cloud
  starts (`timber-runs-in-a-ci-job-by-its-own-action`). **Built:**
  timber-action applies an environment on a dispatch, and the cloud's
  GitHub client starts a repository's timber job.
- **Decided, in timber's statement.** A static site is a target whose
  apply puts the version's files where they are served, and whose
  current version is a marker that the apply writes
  (`design/timber/requirements.md`, C.12). **Built:** no timber target
  or adapter for a static site exists. Built targets are `alchemy`,
  `github_release`, `nix_cache`, `dash0` and the Nix fleet, and any
  repository may define an adapter of its own in TOML.
- **Decided.** Every component has `beta`, which each passing publish
  moves, and `stable`, which only a person's yes moves (timber's given
  channels). A channel bound across two components is refused.

## The design

**Proposed.** Each site is a component of its own repository's timber
policy. A merge that changes the site makes a site version; `beta`
takes it; the cloud starts the repository's timber job, and timber's
action checks the move and puts that version on GitHub Pages. The bytes
served are the bytes timber published, and timber's store records
which version each site serves and since when.

```mermaid
flowchart LR
  merge["merged into main<br/>site/ changed"] --> publish["timber publish<br/>site version"]
  publish --> beta["beta moves<br/>signed by main's job"]
  beta --> cloud["the cloud sees<br/>beta ahead of the site"]
  cloud --> job["the repository's timber job<br/>checks the move"]
  job --> pages["GitHub Pages"]
  job --> report["signed report:<br/>this version is live"]
  report --> cloud
```

A tool's site in its repository's `.config/timber.toml`:

```toml
# The site: its own component, so a change to the site alone makes a
# site version and no version of the tool.
[[component]]
name = "site"
outputs = ["site.tar"]
paths = ["site/**"]
prefix = "site-v"
projections = { "site.tar" = "file" }

[build.outputs."site.tar"]
task = "site:release"          # packs site/dist under dist/

# The site follows beta, the given auto channel, so each merge that
# changes the site goes live, as it does now. GitHub Pages serves it,
# put there by the repository's timber job.
[installations.site.pages]
channel = "beta"
runs = { ci = "github-actions" }
target.github_pages = {}
```

The workflow `pages.yml` goes. The publish workflow each repository
already runs publishes the site with the rest. The timber job, which
timber's setup writes, applies the site and holds the two permissions
GitHub Pages asks for:

```yaml
permissions:
  pages: write
  id-token: write
environment: github-pages
steps:
  - uses: boomdrivedev/timber-action@v1
```

A broken site goes back by moving `beta` back to the version before
it, which the next job puts on Pages.

## Choice 1: where each site is served

| Option | Addresses | What it takes | Cost |
|---|---|---|---|
| **A. each tool at a name under `boomdrive.dev`** (recommended) | `flume.boomdrive.dev`, `sluice.boomdrive.dev`, and so on | one CNAME record each in production's program, beside the records it declares now; each Pages site's custom domain set once, as for `boomdrive.dev` | a production deploy, on the person's yes, to add the records; GitHub redirects each `github.io` address on its own |
| B. each tool under a path, `boomdrive.dev/flume/` | one address for every site | GitHub serves project sites under a path only beneath the organization's own site, a repository named `boomdrivedev.github.io`, so Boomdrive's site moves out of the boomdrive repository | Boomdrive's site leaves its repository; every Pages site of the organization appears under `boomdrive.dev`, wanted or not |
| C. keep `boomdrivedev.github.io/<tool>/` | as now | the four sites and the books that name `agentplot.github.io` correct their address | the tools' addresses read as GitHub's, not Boomdrive's |

**Recommended: A.** Each site stays its own repository's Pages site,
the domain is held as the person already holds `boomdrive.dev` and
`timber.dev`, and production's program declares each record as it does
now. The design books stay at `boomdrivedev.github.io/blueprints/`,
since they are the design's working copy, not a product page.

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

## Choice 2: how timber puts a version on GitHub Pages

GitHub Pages takes a deploy only as a file that a GitHub job uploads,
with that job's own identity token. So an apply that puts a site on
Pages runs in a GitHub job, or it pushes the files to a branch that
Pages serves.

| Option | How | Runs where | Cost |
|---|---|---|---|
| **A. timber's own `github_pages` target** (recommended) | timber uploads the version's files as the job's Pages file, with a marker naming the version, and asks GitHub to deploy it | the repository's timber job only | code in timber, beside `github_release`; an apply on a host is refused, naming the job's token it lacks |
| B. an adapter that pushes a branch | an adapter definition in TOML copies the version's files to a `gh-pages` branch, which Pages serves | anywhere | a branch of built files in every repository; the job needs write access to the repository's branches |
| C. Cloudflare in place of GitHub Pages | `wrangler deploy` of the files as a Worker, routed at the site's name | anywhere | a Cloudflare key for each site; a Worker serves `boomdrive.dev` only from the account that holds the zone, production's, and a Workers key there can change the cloud's own Worker |

**Recommended: A.** It keeps the least access: the job holds no key at
all, only GitHub's own token for its own Pages site. It is GitHub's
supported way to deploy Pages, and it keeps built files out of every
repository.

## Choice 3: which channel a site follows

| Option | When a site change goes live | Cost |
|---|---|---|
| **A. `beta`** (recommended) | when it is merged, as now | none beyond today |
| B. `stable` | on a person's yes in the cloud | a yes for each wording fix on ten sites |

**Recommended: A.** A change to what a site shows is content work
(`a-change-to-what-the-site-shows-is-content-work`), and the merge is
its yes. A tool's site cannot wait for its tool's `stable`, since timber
refuses a channel bound across two components.

## What the talk decided

Nothing yet: the three choices wait on the person.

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
`5d7f2be`. Each Pages site's address, custom domain and source were
read from GitHub's Pages API, and each address was fetched, the same
day. Boom's claims were read with `boom show` and `boom search` in the
boomdrive drive at entry 5838.
