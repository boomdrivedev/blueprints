# Moving a repository

A repository of a drive can move on GitHub: its owner renames it, or
transfers it to another person or organisation. The drive keeps it
through the move. Boomdrive Cloud shows the repository under its new
name, with the name it had before under it, and its bolts, landings and
history stay where they were. Each host points its copy at the new
address with no one removing or adding anything. Only a move that takes
the repository out of the Boomdrive App's sight on GitHub asks the
person anything, on one card in Pending You.

The mockups are in
[2026-12-09-moving-a-repository.html](2026-12-09-moving-a-repository.html),
in the cloud's design system, one view for each move in the table below.

Each step below says whether it is **built**, **decided** (a record a
person accepted in Boom) or **proposed** (this page), and where it was
read. Code was read on GitHub's main of each repository on 2026-12-09:
boomdrive-cloud at `83c5bca6`, boomdrive at `cadbf0f2`, flume at
`fbf846b1`, sluice at `1a1fb48d`, timber at `ac4e319d`, boom at
`4ad5fa01`, crew at `b726947b`.

## What a member sees

| The move | What GitHub does | What the cloud shows | What the member does |
|---|---|---|---|
| A rename, same owner | Tells the App at once | The new name, "was" the old one, and each host's copy following | Nothing |
| A transfer to an owner the App is installed on | Tells the App, under the new owner's installation | The same, with the new owner | Nothing |
| A transfer to an owner the App is not installed on | Takes the repository out of the old installation; tells the App nothing more | The repository out of reach, its work paused, and one card | Installs the App on the new owner, or removes the repository from the drive |
| Any move while work is under way | The old address keeps working for git until it is reused | The bolt goes on under the new name, with a line saying when it moved | Nothing |

A transfer to a person's own account waits up to a day for that person
to accept it on GitHub. The cloud shows nothing until GitHub says the
move is done.

## What GitHub keeps through a move

| Fact | Where it is written |
|---|---|
| The repository keeps its id. The cloud already keys a repository by it, as `gh-repo-<id>`, "ids that survive a rename or a transfer". GitHub's events for a rename and a transfer carry the same repository with what changed. | boomdrive-cloud `workers/control-plane/src/github/names.ts`; GitHub, [Webhook events and payloads](https://docs.github.com/en/webhooks/webhook-events-and-payloads#repository) |
| Git's clone, fetch and push to the old address keep working, and GitHub asks that each copy be pointed at the new one. | GitHub, [Renaming a repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/renaming-a-repository); [Transferring a repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/transferring-a-repository) |
| The old address stops working once anyone makes a new repository at it. | Both pages above, in their warnings |
| GitHub does not follow a rename for a workflow that uses an Action kept in the renamed repository: that workflow fails. | Renaming a repository, its note |
| A transfer keeps the repository's webhooks, secrets and deploy keys. Its packages move with it or lose their link, by registry. | Transferring a repository, "What's transferred with a repository?" |
| GitHub sends a rename to the App. It sends a transfer only to the new owner, and only where the App is installed there and asks for repository events. | Webhook events and payloads, `repository` |
| GitHub sends every App a change of the repositories each installation covers, added or removed. | Webhook events and payloads, `installation_repositories` |
| GitHub's API answers a moved repository's old address with a permanent redirect, which a caller follows and then keeps. | GitHub, [Best practices for using the REST API](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api#follow-redirects) |

## Who knows the repository by what

```mermaid
flowchart LR
  gh(("GitHub<br/>id")) --> cloud["Boomdrive Cloud<br/>id + name"]
  cloud --> host["each host<br/>name"]
  host --> copy["its copy<br/>name"]
  copy --> tools["flume · sluice · timber<br/>name from the copy"]
  boom["Boom<br/>its own name + address"]
  crewp["crew's plan<br/>short name"]
  classDef id fill:#e3f1e8,stroke:#1f8a4c,color:#0e1116
  classDef nm fill:#f6ead2,stroke:#8a5a00,color:#0e1116
  class gh,cloud id
  class host,copy,tools,boom,crewp nm
```

Only the cloud holds what survives a move. Everything after it names
the repository by its owner and name.

| Part | How it names the repository | State | Where read |
|---|---|---|---|
| The cloud's drive | By GitHub's id, with the name and the installation as they were when it was added. Nothing changes that name later. | built | `drive/host-reports.ts` `registerFor`; `migrations/drive/0007` |
| The Boomdrive App | Asks for no events from GitHub, and the cloud has no address for GitHub to send them to. | built | GitHub's `/apps/boomdrivedev`, 2026-12-09; no route in `src/seam/github/routes.ts` |
| A host's ask for a token | By owner and name, matched to the name the cloud kept, and minted under the installation the cloud kept. The token names the one repository by its id. | built | `src/seam/forge.ts`, `src/github/index.ts` `mintForHost` |
| The cloud's link to each host | Each drive's repositories by owner and name. | built, decided: `flume-hosts-socket-version-3-carries-each-drives-registered-repositories` | `sockets/flume-host/schema/v3/DriveRepositories.schema.json` |
| flume on the host | Writes them to `host.toml`, `registered_repositories`, by owner and name. | built, decided: `flume-host-keeps-each-drives-registered-repositories-in-host-toml` | |
| The runner's configuration | The person's own file, by owner and name. | built | boomdrive `crates/boomdrive/src/config.rs` |
| The runner's copy | A folder `repositories/<owner>/<name>`, whose git config records the address it was made for. A folder whose copy records another address is "not a clone the runner made", and the runner leaves it. | built | `crates/boomdrive/src/clone.rs`, `pass.rs` |
| flume's work in a repository | Working copies of the runner's copy, kept in a folder named from that copy's path. Its records name the repository by owner and name read from the copy's address. | built | flume `profiles/place/git_worktree/mod.rs`; cloud `stores/flume/schema/v1/PlaceLaunched.schema.json` |
| sluice | Owner and name read from the copy's address. Its queue's branches live on GitHub and move with the repository. | built | sluice `crates/sluice-store/src/events/v1.rs` |
| timber | Its releases sit under `<owner>/<name>`. Its first publish after a move carries the history to the new name. | built, decided: `a-moved-repositorys-first-publish-carries-its-history` | timber `crates/timber-core/src/carry.rs` |
| The inbox on each host | Sends work to a target that names the repository by owner and name. | built | cloud `stores/millpond` schema; millpond `src/send.rs` |
| Boom | By Boom's own name for the repository, with its address. A session finds the repository by matching its copy's address. Changing the address is a person's signed act. | built | boom `crates/boom/src/repository.rs` |
| crew's plan | By the repository's short name, with no owner. | built | crew `README.md` |
| The board's filter and its link | By name. | built | cloud `packages/ui/src/components/repositories.tsx` |

## What happened to Paymaster

Paymaster moved from afterthought to madswan-dev on 2026-12-07. Each
part did what it was built to do:

1. The cloud kept `afterthought/paymaster`, since nothing tells it of a
   move.
2. The runner's configuration named `madswan-dev/paymaster`. The
   folder under that name held a copy that recorded the old address, so
   the runner left it and kept no copy.
3. A token asked for under the new name matches no name the cloud kept,
   and one under the old name goes to the old owner's installation,
   which no longer covers the repository.
4. A bolt of it waited with no launch, and nothing said why.

The accepted record `the-runner-reports-each-repository-it-leaves-and-why`
makes the runner say what it leaves, and holds that no tool follows a
move: the person removes the repository and adds it again.

## The options

| Option | What it takes | What it costs | What a member does |
|---|---|---|---|
| **A.** Remove and add again (decided today) | The runner reports each copy it leaves, and crew's bolts show it. | Work under way stops. The repository's history splits in two on the page. Each host's old copy and its work stay behind. Each host's configuration is edited by hand. | Removes it, adds it again, edits each host, clears the old copy. |
| **B.** The cloud follows the move by GitHub's id and tells every host (recommended) | The App's events reach the cloud. The cloud keeps each repository's earlier names. The host link carries the id and the earlier names. The runner points its copy at the new address. | Work in the cloud, flume on the host and the runner. Every other part reads its name from the copy's address and follows with no change. | Nothing, except on the out-of-reach card. |
| **C.** Every part names a repository by its id | Every record, file and folder keyed by the id. | Every part's records and every person's configuration change, to follow an event that is rare. A repository with no GitHub address has no id. A person cannot read an id. | Nothing. |

B is recommended. The cloud is the one part that holds the fact that
survives a move, and it already speaks to every host. The tools that
follow, flume, sluice and timber, read the repository's name from the copy's address, so a
copy pointed at the new address carries them through with no change of
their own. Option A costs the work under way, and C changes every part
for a rare event.

## How the recommended design works

```mermaid
sequenceDiagram
  participant G as GitHub
  participant C as Boomdrive Cloud
  participant H as each host
  participant T as flume · sluice · timber
  G->>C: renamed or transferred, id 123
  C->>C: id 123 is madswan-dev/paymaster,<br/>was afterthought/paymaster
  C->>H: id 123: new name, earlier names
  H->>H: the runner points its copy<br/>at the new address
  H->>T: they read the new name<br/>from the copy
  C->>C: the page shows one repository<br/>across both names
```

1. **The cloud hears the move.** The Boomdrive App asks GitHub for its
   repository events and gives GitHub the cloud's address for them. The
   cloud takes a rename, a transfer, and each repository added to or
   taken from an installation. *Proposed.* The cloud's roadmap item 6.4
   planned the App's events; nothing of it is built.
2. **The cloud checks when a name does not match.** A host that names a
   repository the drive does not hold under that name, a token ask that
   GitHub refuses, and each lookup of an installation's repositories make
   the cloud read the drive's repositories by their ids. A different
   name on the same id is a move. So a missed event still ends in the
   move. *Proposed.* The lookup already reads each installation's
   repositories with their ids (*built*, `lookups/repository-lookup.ts`).
3. **The cloud keeps one repository across its names.** It keeps the id,
   the current name, the installation that covers it now, and each
   earlier name with when it changed. A host's ask for a token under an
   earlier name gets one for the same repository. The page joins each
   record a tool sent under an earlier name to the repository. A record
   stays as it was written. *Proposed.*
4. **The cloud tells each host.** The host link carries each
   repository's id and earlier names with its name, and flume on the
   host writes them to `host.toml`. *Proposed:* a new version of the
   host link's message, as each version so far has added to the last.
5. **The runner keeps its copy.** It records the repository's id in the
   copy when it makes one. When the cloud gives the same id under a new
   name, the runner points the copy's address at the new name, records
   it, and moves its view to the new name. It moves the copy's own
   folder once no work stands in it, since flume's working copies hang
   from that folder's path. *Proposed.*
6. **Each other part follows from the copy.** flume's and sluice's next
   records carry the new name, read from the copy's address (*built*).
   timber's next publish carries its history to the new name (*built*).
   The inbox on each host takes a target under an earlier name as the
   same repository (*proposed*).
7. **What only the person can do waits on one card.** The runner's
   configuration is the person's own file, and no tool writes it
   (`a-tools-file-is-written-only-by-its-own-module-by-hand-or-by-a-local-layer`).
   The runner takes an earlier name in it as the same repository and its
   status says the configuration names the old one. Boom's address for
   the repository is a person's signed act. A card in Pending You gives
   the exact command, once for each move. *Proposed.*

The configuration this takes, as examples:

```toml
# host.toml, written by flume from the cloud
[registered_repositories.drv-7f3a]
"madswan-dev/paymaster" = { id = 123456789, was = ["afterthought/paymaster"] }
```

```ini
# the runner's copy, its git config
[boomdrive]
	address = madswan-dev/paymaster
	id = 123456789
```

```text
# the runner's status
madswan-dev/paymaster: moved from afterthought/paymaster; copy pointed at the new address
madswan-dev/paymaster: your configuration names afterthought/paymaster; it is the same repository
```

## A move out of the App's sight

```mermaid
flowchart LR
  moved["moved to an owner<br/>with no App"] --> gone["out of reach"]
  gone --> card["one card<br/>in Pending You"]
  card -->|install the App| back["the cloud finds id 123<br/>under the new owner"]
  card -->|remove| off["off the drive"]
  back --> follow["followed as a transfer"]
```

GitHub tells the App only that the old installation no longer covers
the repository. It says nothing of where the repository went. The
repository stays on the drive, marked out of reach. Each host keeps its
copy and its work, and says it gets no token. One card asks the person
to install the App on the new owner or to remove the repository. Once
the App is installed there, the cloud finds the same id under the new
installation and follows the move as a transfer. *Proposed.*

A repository that leaves for an owner another Boomdrive account holds
stays out of reach for this one. The card says only that the App no
longer sees it, and names no other account.

## Work under way during a move

- flume's work goes on in its working copies. Git reaches the old
  address until the runner points the copy at the new one.
- sluice's queued work lands on the same branches on GitHub, which move
  with the repository.
- A token names the repository by its id, so a push that reaches a new
  repository made at the old address is refused by GitHub.
- The board shows the bolt under the new name, with a line saying when
  the repository moved.

## What each repository would build

| Repository | What it builds |
|---|---|
| boomdrive-cloud | The App's events and their address; earlier names on each repository; the check by id; token asks under an earlier name; the out-of-reach state and its card; the host link's new version; the page across both names |
| flume | The host link's new version read and written to `host.toml` |
| boomdrive (the runner) | The id recorded in each copy; the copy and its view following a new name; the status lines |
| millpond | A target under an earlier name taken as the same repository |
| Boom | Nothing new: the card gives the person the command they sign |
| timber | Nothing new: the carry is built |
| sluice | Nothing new |
| crew | Its plan's short name changes on a rename. Its queued unit `a-bolt-names-the-repository-the-runner-left` gives way to the cloud's out-of-reach state. |

Every Action that timber's setup writes into a workflow names the
repository that holds the Action. GitHub does not follow a rename for
it, so a repository that holds an Action others use is never renamed.

## What the talk settled

Nothing yet.

## Claims for Boom

Proposed in the talk's batch once the talk settles them:

- `a-repository-keeps-its-drive-through-a-move-on-github`: a repository
  renamed or transferred on GitHub stays the drive's repository, with its
  history and its work, and no member removes it or adds it again.
- `the-cloud-follows-a-repository-by-githubs-id`: the cloud hears a move
  from the App's events, and checks by id where a name does not match.
- `a-repository-keeps-each-earlier-name`: the cloud keeps each earlier
  name of a repository, and takes each under it as the same repository.
- `the-host-link-carries-each-repositorys-id-and-earlier-names`.
- `the-runner-points-its-copy-at-a-moved-repositorys-new-address`.
- `a-repository-out-of-the-apps-sight-asks-one-question`.
- A new version of `the-runner-reports-each-repository-it-leaves-and-why`,
  without its "no tool follows a move".
