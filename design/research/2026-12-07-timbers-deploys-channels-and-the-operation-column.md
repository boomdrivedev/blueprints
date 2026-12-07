# Deploys through timber, and the Operation column built around them

A research talk, 2026-12-07, held with the person by the design
agent's researcher. The mockups are on
[the Operation column, by channel](2026-12-07-the-operation-column-by-channel.html):
open it in a browser and switch between its four views.

## What this designs

Boomdrive Cloud gets a production cloud beside staging, and timber
deploys both: staging on every landing, production on your yes. The
Operation column of a drive's page shows each repository's channels, the
version on each, where that version runs, and the work that landed into
it, and a preview starts from any landed work or from a bolt still
being built.

## Where things stand

Read on main of each repository and in Boom on 2026-12-07.

| What | State | Where it was read |
|---|---|---|
| timber publishes a landing as a version, moves beta on each version, moves stable by a signed promotion, rolls back by a promotion back, deploys a Nix cache or one machine of a fleet, and shows each channel's history | built | timber `README.md` and its roadmap page |
| timber deploys by running any tool's own command line, as it would run Alchemy | decided, not built | timber's statement, its list of deploy targets (blueprints `design/timber/requirements.md`) |
| A deploy that waits for a named person's yes, the yes being a move of the channel | decided; the policy file reads it | timber's statement; timber's policy file code |
| No repository of the family has a timber policy file yet | read | main of each repository under boomdrivedev |
| The cloud is one Alchemy program; staging is deployed only by its apply task, from your Mac, with Alchemy asking first | built | boomdrive-cloud `openspec/specs/deploys/spec.md` |
| Production runs only what sluice landed, deployed by an automated step whose keys no person's machine holds | decided, accepted | Boom: `production-runs-only-landed-commits-by-an-automated-step` |
| Production keeps its Alchemy state in Cloudflare, read by a 1Password service account in a pipeline | decided, accepted | Boom: `production-keeps-its-alchemy-state-in-a-cloudflare-state-store-of-its-own` |
| Where production's pipeline runs | open: "chosen before the first customer" | boomdrive-cloud `design/roadmap.md` |
| Production at `app.boomdrive.dev`, staging at `staging.boomdrive.dev` | decided, accepted | Boom: `boomdrive-dev-serves-the-site-at-its-apex-and-each-live-stage-at-a-name-under-it` |
| No data crosses between staging and production | decided, accepted | Boom: `each-environment-is-a-sealed-alchemy-stage` |
| One host attached to several cloud accounts at once, with a key for each | built | `flume host attach --help` |
| The cloud and timber need nothing of each other; the cloud keeps timber's results by their digests | decided, accepted | Boom: `boomdrive-cloud-and-timber-need-no-part-of-each-other` |
| The Operation column holds what landed and what came back of it | built | boomdrive-cloud `packages/ui/src/components/board.tsx` |
| timber's records kept as a store, each publish shown under Operation | decided: your order of 2026-12-07 | boomdrive-cloud `design/from-crew-to-boomdrive.html`, step 3 |
| No move is made on the board: each move is an answer on the rail, in the drawer or in the palette | decided, accepted | Boom: `no-move-is-made-on-the-board` |
| sluice brings up a preview of any branch's merged revision on its host | built | `sluice preview --help`, sluice 0.116.8 |
| A preview of the cloud is the cloud on the host with a stand-in sign-in, and needs no key | decided, accepted | Boom: `preview-the-control-plane-locally-with-a-stand-in-sign-in-and-the-hosts-own-tools` |
| sluice starts a preview when the cloud asks | decided, not built | Boom: `sluice-starts-a-preview-only-at-the-clouds-asking` |

One accepted rule changes the starting design: production can't be
deployed from your Mac, or from any machine you or your agents work on.
So production's deploy runs somewhere that holds its keys and nothing
else.

## 1. Two clouds, and where each drive lives

```mermaid
flowchart LR
  mac["your Mac"]
  deneb["deneb"]
  subgraph staging["staging.boomdrive.dev: beta"]
    b["boomdrive"]
  end
  subgraph production["app.boomdrive.dev: stable"]
    w["willdan"]
    a["afterthought"]
    m["madswan"]
  end
  mac --> staging
  mac --> production
  deneb --> staging
  deneb --> production
  staging -- "your yes" --> production
```

Each machine is attached to both clouds, one attachment each, as
`flume host attach` already allows. Each drive lives in one cloud.
Nothing syncs between them, because nothing is shared.

The boomdrive drive, which builds Boomdrive itself, lives on staging. Every
new version meets the heaviest real work there before your yes, and
you feel a bad version first, on the work that made it. Work for others,
and anyone who joins after, lives on production and runs only what you
said yes to.

| Option | What it costs |
|---|---|
| **A. boomdrive on staging; every other drive on production** | A bad landing interrupts your own work on Boomdrive until its fix deploys. That work still runs on your machines, and the deploy never goes through staging. |
| B. A small test drive on staging; every real drive on production | A new version meets a few places a day before your yes, and the full weight of your work only after it. |
| C. Every drive on both clouds | Each machine reports all work twice. The two copies of a drive drift, and you answer each question in one cloud while the other still shows it. |
| D. One cloud until the first customer; previews stand in for staging | Every landing reaches the cloud you work in before anyone tried it on a real drive. |

Production's card, "Move production to 0.43.0?", sits on the boomdrive
drive's page, on staging, where boomdrive-cloud's channels are drawn.
When production breaks, the card is still up to move it back.

## 2. From a landing to staging, and from your yes to production

```mermaid
flowchart LR
  L["merged on main"] --> P["timber publishes<br/>0.43.0"]
  P --> B(("beta"))
  B --> S["staging deploys"]
  Y["your yes<br/>on a card"] --> ST(("stable"))
  B -.-> ST
  ST --> PR["production deploys"]
```

| Step | State |
|---|---|
| sluice merges a bolt on main | built |
| timber publishes it as a version, and beta moves to it | built in timber; started after each landing by a kind the cloud launches on a host: decided, not built |
| staging deploys what beta names | proposed |
| a card on the rail asks "Move production to 0.43.0?" | proposed |
| your yes moves stable to 0.43.0 | built in timber (a promotion) |
| production deploys what stable names | proposed |
| a wrong version is undone by moving the channel back, and one version back is always safe | built in timber; safe by the accepted rule `a-release-never-drops-what-the-one-before-reads` |

### The configuration

The cloud's timber policy, proposed for `boomdrive-cloud/.config/timber.toml`.
timber gives beta and stable without a line; the file names who may move
stable and where each channel deploys.

```toml
# The cloud publishes one thing: the built control plane and its program.
[components.control-plane]
paths = ["workers/control-plane", "packages"]

[channels.control-plane.stable]
approvers = ["chuck"]                  # only your yes moves stable

[environments.control-plane.staging]
channel = "beta"                       # moves on every landing
target.command = { tool = "alchemy", stage = "staging", credential = "op-staging" }

[environments.control-plane.production]
channel = "stable"
target.command = { tool = "alchemy", stage = "production", credential = "op-production" }
```

The deploy itself, proposed for
`boomdrive-cloud/.github/workflows/deploy.yml`: one job, run for one
stage at a time, each stage's 1Password key kept in its own GitHub
environment.

```yaml
on:
  workflow_dispatch:
    inputs:
      stage: { type: choice, options: [staging, production] }
concurrency: deploy-${{ inputs.stage }}   # one deploy of a stage at a time
jobs:
  deploy:
    runs-on: ubuntu-latest
    environment: ${{ inputs.stage }}      # holds that stage's 1Password key, nothing else
    steps:
      - run: nix profile install github:boomdrivedev/timber
      - run: timber apply ${{ inputs.stage }}
        # timber checks the version's signatures, then runs
        # `alchemy deploy --stage <stage>` on the version's own files,
        # handing it the key by its path; Alchemy reads the rest of the
        # stage's keys from 1Password itself.
```

The machine that moved the channel starts the job: the host after its
publish moves beta, and the host that carries your yes after stable
moves. When production itself is down, you move stable from your Mac
with `timber promote <version> --to stable` and start the job with `gh workflow run`: the job
still holds the key, and your Mac never does.

### Where the deploy runs

| Option | Staging | Production | What it costs |
|---|---|---|---|
| Your Mac | works today | refused by the accepted rule | Your Mac must be awake; Alchemy asks you each time |
| A host such as deneb | allowed | refused: any agent there could read the key | No new service |
| **A GitHub job, one environment per stage** | allowed | allowed: GitHub holds the key, no machine does | A workflow to write; a few minutes of GitHub's time per deploy; staging's Alchemy state moves into Cloudflare beside production's |
| A deploy host of your own: no agents, the keys alone | allowed | allowed: it is no person's machine | A machine to keep; timber on it follows the channels and deploys when one moves, so nothing has to start it |

**The GitHub job deploys both stages.** It plays the part of a deploy
host: the one place that holds a stage's keys and runs no agents.
Production's path runs on every landing, through staging, so its first
deploy is not the first time that path runs. A deploy host of your own
takes the job's place by moving the keys, and nothing else changes.

The question open on your rail since 2026-11-19, how a deploy key
reaches timber, closes for this path: the job writes the key to a file
for the one run, and timber hands its path to Alchemy, which is the way
timber's statement already gives. The SecretSpec way is not needed here.

## 3. timber on its own, and timber.dev

```mermaid
flowchart TB
  TD["timber.dev<br/>timber alone"] --> C
  BD["boomdrive.dev<br/>all of Boomdrive"] --> C
  subgraph C["Boomdrive Cloud: one codebase"]
    TS[("timber's store")]
    FS[("flume's store")]
    MS[("millpond's store")]
  end
  H["timber on any host"] -->|syncs| TS
```

timber's records of versions, channel moves and deploys are timber's
store for a drive, built like flume's and millpond's. timber.dev is a
way into the same cloud for people who use timber alone. Their drive
holds timber's store and nothing else, and they see console pages:
Releases, Waiting on you, Environments, History, and Signers and policy.
On Boomdrive, the same pages sit under the account as Releases, and the
drive's page draws the same records in Operation and on the rail. The
open command line still works with no cloud at all, on one host.

The [timber on its own mockup](2026-12-07-timber-on-its-own.html) shows
the console pages alone and inside Boomdrive.

An Account holds one plan from one ladder. Each level has a timber plan
and a Boomdrive plan, and each Boomdrive plan includes timber at the
same level, so an upgrade of one is an upgrade of both.

| Level | timber alone | Boomdrive |
|---|---|---|
| Free | one person; every repository, host and agent; synced records, Releases, your own yes | one person; drives, the rail and the board, and everything in timber's Free |
| Team | from a second person: one asks to move a channel, another says yes | from a second person: roles and shared decisions, and everything in timber's Team |
| Enterprise | sign-in through the company's own provider, as the accepted rules give it | the same |

Hosts and agents are never counted. Sign-up at timber.dev starts on
timber's Free, and sign-up at boomdrive.dev on Boomdrive's Free. A move
between them changes the plan and keeps the account, its sign-in and
its records. What each account sees comes from its plan's Stripe
entitlements, which WorkOS puts in each member's sign-in and the
account keeps from Stripe's webhook. Prices and limits stay with the
plans ruling in boomdrive-cloud's `design/plans.md`.

The strategy repository's sample pricing page in the mill-run brand
spike offers a paid Boomdrive without timber, and a bundle of the two.
This ladder has no such mix: the design agent carries that to the
strategy repository.

## 4. The Operation column, built around channels

```mermaid
flowchart LR
  T["timber on a host<br/>or in the job"] -->|"each publish,<br/>move and deploy"| S[("timber's store<br/>for the drive")]
  S --> O["Operation column"]
  T -->|"a refused publish,<br/>a failed deploy"| I["the drive's inbox"]
  I --> R["a card on the rail"]
```

| Option | What it costs |
|---|---|
| **A. timber's records as a store of the drive, read by the page** | A store like flume's, following the store pattern you approved. Your order of 2026-12-07 already puts it on the road. |
| B. timber as one more source of the inbox, like GitHub's checks and telemetry | The column would rebuild where each channel stands from inbox items, which are made to be handled and put away. |
| C. Both, each for its own job | The store for what the column draws; the inbox only for what needs you. |

**Recommendation: C.** The column draws channels, versions and deploys
from timber's store. A refused publish or a failed deploy also reaches
the inbox, as a failed GitHub check does, so it can become a card or
start a fix.

The [mockup](2026-12-07-the-operation-column-by-channel.html) shows:

1. **The column**, by repository. A repository that deploys draws its
   channels highest first: stable, then beta, then work that landed and
   is not a version yet. Each channel shows its version and where it
   runs, and each landed bolt shows how far it has gone.
2. **Your yes as a card.** "Move production to 0.43.0?" sits on the
   rail with yes and later, and its marker sits on the column where the
   version waits.
3. **One channel opened.** Where it runs, with a way into each; its
   versions, newest first, each with the bolts and chores in it; and
   what happened.
4. **A preview started** from a landed bolt, or from a bolt still being
   built, in the drawer, on a host you pick.

## 5. Previews

```mermaid
flowchart LR
  D["the drawer:<br/>Start a preview"] --> C["the cloud asks"]
  C --> H["sluice on deneb"]
  H --> V["the cloud as it was,<br/>stand-in sign-in"]
  V --> O["Open ↗"]
```

A preview of landed work is a preview of main at the revision that
merged. A preview of a bolt not yet merged is a preview of the bolt's
branch at its newest merged unit. sluice does both today on the host,
and the cloud asking for one is decided. The preview runs on the host
with a stand-in sign-in, needs no key, and touches neither staging nor
production.

| Option | What it costs |
|---|---|
| **A. sluice's preview on a host, asked for by the cloud** | The preview's address opens only where the host can be reached, such as your own network. |
| B. A channel for each bolt in timber, each deployed to a Cloudflare stage of its own | A full stage per bolt: its own Worker, sign-in setup and keys, made and removed each time. |

**A**, as decided. Only B gives a preview that opens from anywhere, and it
costs a sealed stage per bolt.

## What it takes

Each is proposed, for the design agent to turn into records and units:

- **timber:** the deploy that runs a tool's own command line, as its
  statement describes.
- **boomdrive-cloud:** the timber policy file; a build that leaves the
  bundled Worker and the UI's files, which the checks test and the
  deploy hands to Cloudflare unchanged through Alchemy's
  `bundle: false` (read in `@alchemy.run/cloudflare` 2.0.0-beta.88, the
  version the cloud pins); the deploy job; staging's Alchemy state
  moved into Cloudflare; production's first stage, its state store and
  its 1Password keys, which ops sets up.
- **ops:** willdan, afterthought and madswan each drained on staging
  and added again on production. Whether flume's and Boom's records on your machines sync a
  drive's past up to production by themselves is still to read.
- **boomdrive-cloud:** the Operation column by channel, the channel's
  drawer, the production card, and a preview started from the drawer.
- **timber and boomdrive-cloud:** timber's store for each drive, already
  on the road. timber's console pages, Releases, Waiting on you,
  Environments, History, and Signers and policy, for an account that
  holds timber alone and under Releases for a Boomdrive account.
- **flume and boomdrive-cloud:** the publish after each landing, run by
  a kind the cloud launches on a host.
- **sluice:** a preview at the cloud's asking.

## What was decided

Each decision below is the person's, made in this talk on 2026-12-07.
The design agent records each afterwards where it belongs.

1. **Your yes to production is a card on the boomdrive drive's page,
   on staging.** It stays up when production breaks. When staging
   breaks, you move production from your Mac with
   `timber promote <version> --to stable` or
   `timber promote --back --to stable`, and `gh workflow run`, which
   need no deploy key, since the job holds it.
2. **Production runs only the bundle that the checks built and tested,
   from its first deploy.** The build leaves the bundled Worker and the
   UI's files, timber publishes them as one version, and the deploy
   hands them to Cloudflare unchanged. No deploy builds anything.
3. **The boomdrive drive stays on staging; willdan, afterthought and
   madswan move to production and start fresh there, once their work
   on staging has drained.** No new work starts on a moving drive,
   bolts in flight merge and open questions are answered, then your
   machines send its work to production. Its history stays readable on
   staging.
4. **A GitHub job deploys both stages.** It holds each stage's keys,
   one GitHub environment per stage, and runs `timber apply` for the
   stage.
5. **timber.dev and Boomdrive are one codebase.** timber's records are
   timber's store for a drive in Boomdrive Cloud, and timber.dev is a
   way into the same cloud for people who use timber alone.
6. **One ladder of plans, and every Boomdrive plan includes timber at
   the same level.** Upgrading one upgrades both. Free is one person, and
   Team begins at a second person. An account moves between timber and
   Boomdrive by changing its plan, and keeps its sign-in and records.
7. **A preview starts from the drawer** of a landed bolt or of a bolt
   still building, on a host you pick. It runs there with a stand-in
   sign-in, and opens where that host can be reached.
8. **timber alone is a console of Releases, Waiting on you,
   Environments, History, and Signers and policy.** It has no rail and
   no board, and shows no work that is not a version yet.
