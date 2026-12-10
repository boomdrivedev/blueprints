# Moving a repository

A repository of a drive can move on GitHub: its owner renames it, or
transfers it to another person or organisation. The drive keeps it
through the move. Boomdrive Cloud shows the repository under its new
name, with the name it had before under it, and its bolts, landings and
history stay where they were. Each host points its copy at the new
address with no one removing or adding anything. Only a move that takes
the repository out of the Boomdrive App's sight on GitHub asks a
member anything, as one decision on the drive's rail.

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
| A transfer to an owner the App is not installed on | Takes the repository out of the old installation; tells the App nothing more | The repository out of reach, its work paused, and one decision on the rail | Installs the App on the new owner, or removes the repository from the drive |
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
| The runner's configuration | The person's own file, by owner and name. On deneb a Nix module writes it into the Nix store, from `services.boomdrive.accounts.<account>.drives.<drive>.repositories`, and no tool can write it. | built | boomdrive `crates/boomdrive/src/config.rs`, `nix/modules/options.nix`; deneb's `~/.config/boomdrive/config.toml` |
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
| **B.** The cloud follows the move by GitHub's id and tells every host (recommended) | The App's events reach the cloud. The cloud keeps each repository's earlier names. The host link carries the id and the earlier names. The runner points its copy at the new address. | Work in the cloud, flume on the host and the runner. Every other part reads its name from the copy's address and follows with no change. | Nothing, except the out-of-reach decision on the rail. |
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
7. **What only a member can do is on the drive's rail.** Boom's
   address for the repository is a person's signed act, so the new
   address waits on the rail and a member signs it there. A host whose
   configuration still names the earlier name gets one line on the rail
   that asks no answer, as the section on Nix below says. *Proposed.*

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
  gone --> card["one decision<br/>on the rail"]
  card -->|install the App| back["the cloud finds id 123<br/>under the new owner"]
  card -->|remove| off["off the drive"]
  back --> follow["followed as a transfer"]
```

GitHub tells the App only that the old installation no longer covers
the repository. It says nothing of where the repository went. The
repository stays on the drive, marked out of reach. Each host keeps its
copy and its work, and says it gets no token. One decision on the rail
asks a member to install the App on the new owner or to remove the
repository. Once
the App is installed there, the cloud finds the same id under the new
installation and follows the move as a transfer. *Proposed.*

A repository that leaves for an owner another Boomdrive account holds
stays out of reach for this one. The decision says only that the App
no longer sees it, and names no other account.

## Work under way during a move

- flume's work goes on in its working copies. Git reaches the old
  address until the runner points the copy at the new one.
- sluice's queued work lands on the same branches on GitHub, which move
  with the repository.
- A token names the repository by its id, so a push that reaches a new
  repository made at the old address is refused by GitHub.
- The board shows the bolt under the new name, with a line saying when
  the repository moved.

## A host whose configuration is a Nix file

On deneb a Nix module writes the runner's configuration into the Nix
store, and no tool can change it. The design never writes it. After a
move, the file names the earlier name until the person changes their
Nix configuration and builds it again. Until then:

- The runner reads the earlier names in `host.toml` and takes the
  file's name as the same repository. It keeps its copy and its work.
  *Proposed.*
- The host sends the drive each name its configuration gives
  (*decided*:
  `a-connected-host-registers-the-repositories-its-configuration-gives-each-drive`).
  The cloud finds the name among the repository's earlier names and
  registers nothing new. *Proposed.*
- The rail shows one line that asks no answer: deneb's configuration
  names `afterthought/paymaster`, which is `madswan-dev/paymaster` now.
  *Proposed.*

One case needs a rule of its own. GitHub gives the old address to the
next repository made at it. A file that still names that address then
names another repository, and the host would register it to the drive.
So the cloud registers no name that it holds as an earlier name of
another repository, and the line on the rail says the address is now
another repository's. *Proposed.*

For the longer run, there are two ways to give a host its repositories
with Nix:

| | The Nix file holds | After a move | What it costs |
|---|---|---|---|
| **N1.** The file sets up the host (recommended) | The accounts and drives the host serves | Nothing to change. The host gets each drive's repositories from the cloud. | A repository is added to the drive in the cloud, not in the file. |
| **N2.** The file also lists the repositories | Each drive's repositories, by owner and name, as today | The file names the earlier name until the person changes it | Each move asks for a change to every host's Nix configuration. |

```nix
# N1: the host serves the drive; its repositories come from the cloud
services.boomdrive.accounts.personal.drives.madswan = { };

# N2: as today, each drive's repositories by owner
services.boomdrive.accounts.personal.drives.madswan.repositories = {
  madswan-dev = [ "backoffice" "close" "paymaster" "website" ];
};
```

N1 is recommended, with N2 still allowed: a list in the file registers
each repository once, and the cloud follows it by id after that. A
drive's repositories are the ones registered to it (*decided*:
`a-drives-repositories-are-the-ones-registered-to-it`), and a connected
host already reads them from the cloud into `host.toml` (*built*). A
list in the file gives a connected host nothing it lacks, and it is the
one place that a move leaves behind. The inbox's targets in the same
Nix configuration name repositories too, and follow as step 6 says.

## Where a repository's names are kept

A repository's history on the page has two parts:

- **Its names**: each name it has had, when GitHub gave it, and the
  installation that covered it.
- **Its work**: bolts, landings, places and releases. These are in the
  drive's work stores already, each a LiveStore store (*decided*:
  `the-shared-framework-is-livestore-and-effect`), under the name each
  was made with.

The names go in a plain table in the drive's object, beside
`repositories`, with one row for each name. *Proposed.*

```sql
CREATE TABLE repository_names (
  repository   TEXT NOT NULL REFERENCES repositories(id), -- gh-repo-123456789
  name         TEXT NOT NULL,                             -- afterthought/paymaster
  folded       TEXT NOT NULL,                             -- lower case, for the match
  installation TEXT NOT NULL,                             -- gh-inst-…
  since        TEXT NOT NULL,                             -- when GitHub gave this name
  PRIMARY KEY (repository, name)
);
```

A plain table, not a LiveStore store, because:

- Registered repositories are plain tables, and no object keeps a log
  beside its store (*decided* by the person, 2026-12-05:
  `administrative-records-are-plain-tables-in-their-objects`,
  `an-object-keeps-no-log-beside-its-store`). A row for each name is
  what the repository is called, not a log: nothing is built again
  from it.
- The cloud reads it by name: a host's report, a token ask, a record
  that a tool sent under an earlier name. It never plays it back.
- A repository moves a few times in its life. A store for that would add
  events, a sync and tables on each host.
- The history of its work stays in the work stores, and the page joins
  it to the repository through this table.

A LiveStore store would be right if a host or the page changed a
repository's names itself, offline. Neither does: only the cloud hears
GitHub. The Account's copy of the drive's repositories takes the new
name from the drive's object as a message, since a method writes only
its own object (*decided*: `a-method-writes-only-its-own-objects-storage`).

## What each repository would build

| Repository | What it builds |
|---|---|
| boomdrive-cloud | The App's events and their address; the names table; the check by id; token asks under an earlier name; the out-of-reach state and its decision on the rail; Boom's new address on the rail; the rail's line for a configuration that names an earlier name; the host link's new version; the page across both names |
| flume | The host link's new version read and written to `host.toml` |
| boomdrive (the runner) | The id recorded in each copy; the copy and its view following a new name; the status lines |
| millpond | A target under an earlier name taken as the same repository |
| Boom | The new address, signed by a member from the rail |
| timber | Nothing new: the carry is built |
| sluice | Nothing new |
| crew | Its plan's short name changes on a rename. Its queued unit `a-bolt-names-the-repository-the-runner-left` gives way to the cloud's out-of-reach state. |

Every Action that timber's setup writes into a workflow names the
repository that holds the Action. GitHub does not follow a rename for
it, so a repository that holds an Action others use is never renamed.

## What the talk settled

Each was decided by the person on 2026-12-09:

- A repository that moves on GitHub keeps its drive. The cloud follows
  it by GitHub's id and tells each host, and each host points its copy
  at the new address: option B.
- The design is for Boomdrive's own page. What waits on a member is a
  decision on the drive's rail, and nothing of it goes to Pending You.
- A host's Nix configuration sets up the host and the drives it serves,
  and the cloud gives it each drive's repositories. A list of
  repositories in the file stays allowed, and the cloud follows each
  one by id: option N1.
- A repository's earlier names are a plain table in the drive's object,
  not a LiveStore store.
- The claims below go to Boom in one batch, for the person to accept.

## Claims for Boom

Proposed on 2026-12-09 as one batch: the narrative
`moving-a-repository@e176e1ea7ba3`, which includes each claim below.
The person accepts the narrative, and with it each claim.

| Claim | Kind | Binds |
|---|---|---|
| `github-keeps-a-repositorys-id-and-old-address-through-a-move@f24bc23e6a72` | assumption | the whole system |
| `github-follows-no-rename-for-an-action-a-workflow-uses@5d90bfad4abd` | assumption | the whole system |
| `a-repository-that-holds-an-action-others-use-keeps-its-name@52da89f4b70d` | invariant | the whole system |
| `a-repository-keeps-its-drive-through-a-move-on-github@dd9c3df4949d` | invariant | the whole system |
| `the-cloud-follows-a-moved-repository-by-githubs-id-and-tells-each-host@5bffaf9f622e` | decision | the whole system |
| `the-cloud-learns-each-move-from-the-apps-events-and-a-check-by-id@f0b9182300bd` | invariant | boomdrive-cloud |
| `a-repository-keeps-each-earlier-name@5416ebd40b33` | invariant | boomdrive-cloud |
| `a-repositorys-names-are-a-plain-table-in-the-drives-object@3533dc9fa0a3` | decision | boomdrive-cloud |
| `a-repository-out-of-the-apps-sight-is-one-decision-on-the-rail@bb285aaa8239` | invariant | boomdrive-cloud |
| `what-a-move-needs-of-a-member-is-on-the-drives-rail@dbdc973b3184` | invariant | boomdrive-cloud |
| `the-host-link-carries-each-repositorys-id-and-earlier-names@0bff3b11f342` | invariant | boomdrive-cloud, flume |
| `the-runner-points-its-copy-at-a-moved-repositorys-new-address@973f40e1d969` | invariant | boomdrive |
| `the-runner-takes-an-earlier-name-in-its-configuration-as-the-same-repository@9dda469f486a` | invariant | boomdrive |
| `a-hosts-nix-configuration-sets-up-the-host-and-the-cloud-gives-its-repositories@70a00ca013f9` | decision | boomdrive |
| `the-inbox-takes-a-target-under-an-earlier-name-as-the-same-repository@87c91a52b363` | invariant | millpond |
| `a-connected-host-registers-the-repositories-its-configuration-gives-each-drive@314bfa633e40`, a new version | invariant | boomdrive, boomdrive-cloud, flume |
| `the-runner-reports-each-repository-it-leaves-and-why@206cf55bd2dd`, a new version | decision | boomdrive, crew |
