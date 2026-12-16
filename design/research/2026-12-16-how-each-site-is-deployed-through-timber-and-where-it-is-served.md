# How each site is deployed through timber, and where it is served

The family keeps ten public sites: the two product sites, seven tool
sites and the design books. This page shows how each one reaches its
readers now, and the design that the person settled on 2026-12-16: a
product's or a tool's site is a component like any other. sluice checks
it, timber's publish builds it into one archive and stores it, and
timber's apply deploys that archive to a Cloudflare Worker of the
site's own. The page says plainly where timber cannot do this today.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **in flight** (a
change on a bolt that is not merged) or **settled here** (the person's
decision in this talk, proposed to Boom).

## What the talk decided

Each decision is the person's, on 2026-12-16. timber's design holds for
any repository's site, and Boomdrive's own sites are one use of it.

**timber's design, for any site:**

1. A site is a component like any other. timber's publish builds it
   and packages it into an artifact, and timber's apply deploys it, in
   timber's action. No workflow writes a tool version or a build step
   of its own. Where a site is served is only the installation's
   deploy.
2. The component names its setup, `setup = "proto"`, and timber's
   action installs it before the publish, as it does before an apply.
3. timber keeps a library of apply adapters, one for each place a site
   is served. `cloudflare_workers` is the first, a definition in TOML.
   `github_pages` needs code in timber.

**Boomdrive's own sites:**

4. Every site moves to Cloudflare now, and none moves to a GitHub Pages
   adapter first.
5. Each site is a Worker with static files, chosen over Cloudflare
   Pages.
6. Each tool's site is served at a name of its own under
   `boomdrive.dev`.
7. Each site follows `beta`, so a change goes live when it is merged.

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

**Built.** GitHub Pages serves every site. Each repository has its own
workflow, `pages.yml`, which runs on each push to main that changes the
site, builds the site again on GitHub's machine by steps of its own,
and deploys it with GitHub's own Pages actions. timber takes no part:
no site is a version, and nothing records which build is live.

## timber's design: the flow for any site

**Settled here.** A site follows the same path as every other
component. This part names no host, account or domain of Boomdrive's:
an installation's adapter and its settings say where a site is served.

```mermaid
flowchart LR
  gate["sluice<br/>checks the merge"] --> publish["timber publish<br/>builds site.tar.gz"]
  publish --> registry[("timber's store<br/>in the registry")]
  publish --> beta["beta moves"]
  beta --> cloud["the cloud starts<br/>the timber job"]
  cloud --> apply["timber apply<br/>cloudflare_workers"]
  registry -->|"site.tar.gz"| apply
  apply --> worker["the site's Worker"]
  apply --> report["signed report"]
```

| Step | What does it | State |
|---|---|---|
| The merge is checked | sluice's gate | built |
| The publish job gets bun and moon | timber's action installs the component's `setup` | settled here; not built |
| The site is built and packed | `timber publish` runs the site's release task once, in a checkout of the merged commit, and packs `site.tar.gz` as a `file` artifact | built in timber's publish (Boomdrive's `install.sh` and `versions.json` go this way) |
| The archive is stored | timber's store, in GitHub's registry | built (`the-registry-store-on-githubs-registry-asks-to-pull-and-push`) |
| `beta` moves to it | main's job, by `timber follow` | built (`mains-ci-job-runs-timber-follow-after-its-publish`) |
| The timber job starts | the cloud, when `beta` is ahead of the site's last report | built in the cloud's GitHub client; decided (`an-apply-runs-wherever-the-operator-binds-it`) |
| The apply job gets bun | timber's action installs the installation's `setup` | decided (`an-installation-applied-in-ci-names-its-setup`); in flight |
| The archive is deployed | `timber apply` through `cloudflare_workers` | settled here; not built |

A tool's site in its repository's `.config/timber.toml`:

```toml
# The site: a component of its own, so a change to the site alone
# makes a site version and no version of the tool.
[[component]]
name = "site"
outputs = ["site.tar.gz"]
paths = ["site/**"]
prefix = "site-v"
projections = { "site.tar.gz" = "file" }
setup = "proto"

# The task that builds the site and packs its folder under dist/.
[build.outputs."site.tar.gz"]
task = "site:release"

# The site follows beta, so each merge that changes it goes live.
[installations.site.live]
channel = "beta"
runs = { ci = "github-actions" }
setup = "proto"

[installations.site.live.target.cloudflare_workers]
account = "<production's Cloudflare account id>"
credentials = { CLOUDFLARE_API_TOKEN = "cloudflare-sites" }
```

The site's Worker in `site/wrangler.jsonc`, which the apply reads at
the version's revision:

```jsonc
{
  "name": "flume-site",
  "compatibility_date": "2026-12-01",
  "routes": [{ "pattern": "flume.boomdrive.dev", "custom_domain": true }]
}
```

`pages.yml` goes. The publish job and the timber job each keep one
step, timber's action.

## timber's library of adapters

**Settled here.** timber ships an adapter for each place a site is
served, so a repository names the adapter and its settings and writes
no deploy of its own.

| Adapter | How it deploys | What timber needs |
|---|---|---|
| `cloudflare_workers` | installs the site's packages from its lockfile, unpacks the version's `site.tar.gz`, and runs `wrangler deploy --assets` with the version as the deploy's tag and its index as the message | a definition in TOML, and no code |
| `github_pages` | uploads the archive from inside the job and asks GitHub to deploy it | code in timber: GitHub's REST API has no call that uploads a file, and only a running job reaches the service that GitHub's own Pages action uploads through |

The `cloudflare_workers` definition, as timber ships it:

```toml
[adapters.cloudflare_workers]
at_revision = true
folder = "{{folder}}"
credentials = "value"
drop = ["CLOUDFLARE_*"]
env = { CLOUDFLARE_ACCOUNT_ID = "{{account}}" }
apply = [
  ["bun", "install", "--frozen-lockfile"],
  ["tar", "-xzf", "{{files}}/{{archive}}", "-C", "{{scratch}}"],
  ["bun", "x", "wrangler", "deploy", "--assets", "{{scratch}}",
   "--tag", "{{version}}", "--message", "{{index}}"],
]

[adapters.cloudflare_workers.settings]
account = {}
folder = { default = "site" }
archive = { default = "site.tar.gz" }
```

wrangler is the version that the site's lockfile fixes. bun is the
version that `.prototools` pins, which the installation's `setup`
installs. The apply builds nothing: it deploys the bytes that the
publish built.

## Boomdrive's own sites: where each is served

**Settled here.** Boomdrive's site, timber's site and each tool's site
use timber's design with Boomdrive's choices. This is Boomdrive's
binding, not timber's design. Each site is a Worker of its own, in
production's Cloudflare account, which holds both zones. Each Worker holds its
names as custom domains in its Wrangler configuration, and Cloudflare
writes each name's DNS record and certificate on the deploy.

```mermaid
flowchart TB
  zone["boomdrive.dev"]
  zone --> apex["boomdrive.dev, www → Boomdrive's site"]
  zone --> f["flume.boomdrive.dev → flume's site"]
  zone --> s["sluice.boomdrive.dev → sluice's site"]
  zone --> more["boom, headwater, millpond, eddy, sounding"]
  zone --> app["app.boomdrive.dev → Boomdrive Cloud"]
  tzone["timber.dev"] --> tapex["timber.dev, www → timber's site"]
  tzone --> tapp["app.timber.dev → timber's console"]
```

The sites' key is Cloudflare's Workers permission, which covers every
Worker of the account, Boomdrive Cloud's own too. Each repository's
GitHub environment for the timber job holds it, and only that job on
main reads it.

The design books keep their `pages.yml` at
`boomdrivedev.github.io/blueprints/`; they are the design's working
copy, and blueprints keeps no timber policy.

## Where timber cannot do it today

1. **The publish's setup.** timber reads no `setup` on a component, and
   timber's action installs none before a publish. Boomdrive's publish
   job installs moon by steps of its own.
2. **The apply's setup.** Decided and not merged: the bolts
   `an-environment-names-the-setup-its-ci-runs` (timber) and
   `timbers-action-applies-at-the-versions-revision` (timber-action).
3. **The adapter.** timber ships no `cloudflare_workers` definition.
4. **Each repository.** No site is a component, no repository has a
   `site:release` task, a `site/wrangler.jsonc` or a timber job for its
   site, and no GitHub environment holds the sites' key.
5. **The names.** Production's program declares GitHub's apex and `www`
   records for `boomdrive.dev` and `timber.dev`. Cloudflare makes no
   custom domain on a name that holds a CNAME record, so those records
   leave before each Worker takes its names, in an order that keeps
   each site answering.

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
Pages API, and each address was fetched, the same day. Cloudflare's
and GitHub's documentation was read the same day: wrangler's `deploy`
flags, assets-only Workers, Workers custom domains, the API token
permissions, and GitHub's Pages deployment and artifact calls. Boom's
claims were read with `boom show` and `boom search` in the boomdrive
drive at entry 5840.
