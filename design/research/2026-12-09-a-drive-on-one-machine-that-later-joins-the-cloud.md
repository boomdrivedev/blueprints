# A drive on one machine that later joins the cloud

A research talk with the person, held by the design agent's researcher
on 2026-12-09 and 2026-12-13. It covers the family's tools used on a
host with no cloud, and what happens to what that host kept when the
person later joins Boomdrive Cloud. The drawings are in
`2026-12-09-a-drive-on-one-machine-that-later-joins-the-cloud.html`.

## What this designs

A drive is the same with or without the cloud. A host keeps as many
drives as its person makes, each in its own folders, each with one id
for life. A drive in the cloud is such a drive with its sync on. No
drive is special: the host's own bookkeeping lives apart from every
drive, and a command that names no drive takes its repository's drive,
else the host's default drive.

So a drive joins the cloud by turning its sync on. The cloud takes the
drive's id, and each of the drive's histories that the cloud keeps
syncs whole from its first entry. Nothing is renamed, moved or
converted. The host's own list of keys joins the account once, the
first time the host attaches, and is kept whole and frozen beside the
account's list.

```mermaid
flowchart LR
  subgraph host["a host"]
    home["drive home<br/>id 0193…a7"]
    work["drive work<br/>id 0193…c2"]
    garden["drive garden<br/>id 0193…f9"]
    book[("host's own<br/>bookkeeping")]
  end
  subgraph cloud["Boomdrive Cloud"]
    chome["drive home<br/>id 0193…a7"]
  end
  home == "sync on" ==> chome
  classDef ok fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  classDef plain fill:#e7eefb,stroke:#2f5fb3,color:#0e1116
  classDef stay fill:#f2f1ec,stroke:#8c92a0,color:#0e1116
  class home,chome ok
  class work,garden plain
  class book stay
```

## What the talk settled

Each is the person's, 2026-12-13, given in this talk.

| Settled | The person's words or choice |
|---|---|
| A host keeps several drives with no cloud, and no drive is special | "I think it's easier to allow for multiple drives even when running locally instead of having one special local drive. This way you could fire up Boomdrive Local and still navigate to multiple drives. They're just different paths on your local computer." and "We need to have better symmetry here on how drives work." |
| A command that names no drive takes a default | "By default we can make it easy to use so that if you just run the commands and don't specify a drive, maybe we're pointing to some default drive. That's fine." The person chose the repository's drive first, then the host's default drive. |
| A drive keeps one id for life | chose "One id for life": the host gives a drive its id when it is made, and the cloud takes that id at the join |
| The host's own bookkeeping stays apart from every drive | chose "Yes, apart from drives": each tool keeps it on the host, never in a drive and never synced |
| A drive that joins syncs every history the cloud keeps for it | chose "All the cloud keeps": Boom, timber, Rollway, millpond, flume and sluice |
| The host's list of keys is kept whole and frozen | chose "Kept whole, frozen": it takes no entry after the join, and every act signed before it is checked against it |
| Work under way finishes before a drive joins | chose "Finish it first" |
| The person's agent carries out the join | chose "Your agent", through Boomdrive's setup skill |

## Where things stand

Read on GitHub's main on 2026-12-13: boomdrive-cloud `4b746340`, weir
`d7529208`, timber `6bd0536e`, boom `435b7e0a`, flume `92d08726`,
sluice `eb744461`, millpond `ce90bc6`. Read in Boom at entry 4882, and
in the context pack 2 talk of the strategy repository.

| What | State | Where it was read |
|---|---|---|
| A host with no cloud serves one drive, `local`, for every repository it holds | decided, accepted; built. This talk changes it | Boom: `a-host-that-is-not-attached-serves-one-drive-named-local`, `an-unattached-host-keeps-one-drive-of-its-own-named-local` |
| Each configured drive with no drive in the cloud is a drive of its own name on the host; `local` stays the default | proposed in the context pack 2 talk; waits on the person | strategy `explorations/2026-12-13-boom-drive-context-pack-2/talk.md`, `samples/boomdrive/config.toml` |
| A console on the host serves the cloud's own screens from the host's histories, with a drive switcher | proposed; a spike waits for room | strategy, context pack 2; flume place `elaboration--a-local-console-over-this-machines-stores` |
| Each tool keeps its own history for each drive, named by the tool and the drive's id | decided, accepted; built | Boom: `each-tool-keeps-its-own-store-for-each-drive`, `a-store-of-a-drive-is-named-by-its-store-and-its-drive` |
| The cloud makes a drive's id from the account, the member and the ask, so a make sent twice names one drive | built | boomdrive-cloud `workers/control-plane/src/derived-id.ts` |
| A drive belongs to one account for its whole life | decided, accepted | Boom: `a-drive-belongs-to-one-account-for-life` |
| A history with no cloud keeps each entry as waiting, and sends them all in order the first time it opens with the cloud | built | LiveStore at weir's pinned revision `fc59cee`, `livestore-sync/src/processor.rs:180-200` |
| The cloud refuses a whole batch if one entry needs a right the sender lacks | built | boomdrive-cloud `openspec/specs/store-pushes` |
| A host may send every entry that a host writes in Boom, timber, Rollway, millpond, flume and sluice, but sluice's claim on a working copy | built | boomdrive-cloud `src/permissions/definition.ts:265-268, 495-523`; `openspec/specs/boom-store` |
| sluice's claim on a working copy and flume's message to a role's address are kept in the `local` drive's histories | decided, accepted; built | Boom: `a-claim-is-an-event-of-the-local-drives-store`, `a-message-to-a-roles-address-is-a-delivery-of-the-store-of-local` |
| With no cloud, `timber init` makes the host's own list of keys. It joins an account by an entry the owner's host key and cloud key both sign, and acts before the join check against its last state | decided, accepted; not built. The join is a planned unit of a later bolt | Boom: `a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign` |
| Each history writes its latest state into the account's list of keys after each signed act, the host's own drive's among them | decided; the cloud's list is being built | Boom: `each-store-writes-its-signed-head-into-the-ledger`; the waiting narrative `an-accounts-ledger` |
| `host.toml` names each drive the host syncs and the repositories each one registers, and every tool reads them there | decided, accepted; built | Boom: `a-store-syncs-with-its-object-while-host-toml-names-its-drive`, `flume-host-keeps-each-drives-registered-repositories-in-host-toml` |
| A tool takes its drive from `--drive`, else its variable, else `local` | decided, accepted; built | Boom: `boom-takes-its-drive-from-drive-boom-drive-or-local` and the same for timber, Rollway, millpond and headwater |
| A place launched with no drive goes to `local` | decided, accepted; built | Boom: `a-places-drive-is-the-one-its-launch-names` |
| A history only its host holds lives in the tool's data folder | decided, accepted; not built | Boom: `a-history-that-only-its-host-holds-lives-in-the-data-folder` |

## How a host keeps its drives

```text
~/.local/share/boom/stores/boom_0193…a7/       drive home, synced
~/.local/share/boom/stores/boom_0193…c2/       drive work, on the host alone
~/.local/state/timber/stores/timber_0193…a7/   drive home, a copy the cloud gives back
~/.local/share/timber/stores/timber_0193…c2/   drive work, the only copy
```

`host.toml` lists every drive the host keeps, synced or not, with the
repositories each one keeps, and names the default drive. A drive
whose entry names no account does not sync. Every tool already reads
`host.toml` for each drive's repositories.

```toml
default_drive = "0193…c2"

[[drives]]
id           = "0193…a7"
name         = "home"
account      = "acct_…"
repositories = ["example/site"]

[[drives]]
id           = "0193…c2"
name         = "work"
repositories = ["example/crew", "example/notes"]
```

Setup makes the first drive and names it the default. The console on
the host lists every drive, as the cloud's page lists an account's.

### Which drive a command takes

```mermaid
flowchart LR
  a{"--drive?"} -- no --> b{"its variable?"}
  b -- no --> c{"its repository<br/>in a drive?"}
  c -- no --> d["default drive"]
  a -- yes --> x["that drive"]
  b -- yes --> x
  c -- yes --> y["the repository's drive"]
```

The same on every host and for every tool: boom, timber, Rollway,
millpond, headwater, and a place flume launches. A drive is named by
its id or its name.

### The host's own bookkeeping

Two tools keep facts that belong to the host and never leave it:

- sluice's note of which agent's session owns a working copy, so that it
  takes a submission from that session alone;
- flume's message to a role on the host, kept until that role's session
  picks it up.

Each tool keeps these on the host, apart from every drive, and never
syncs them. How each tool stores them is its own design.

## How a drive joins the cloud

```mermaid
flowchart LR
  finish["Finish<br/>work"] --> keys["Host's keys<br/>join, once"]
  keys --> join["Cloud takes<br/>the drive's id"]
  join --> sync["Sync on"]
  classDef step fill:#e7eefb,stroke:#2f5fb3,color:#0e1116
  classDef key fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class finish,sync step
  class keys,join key
```

The person's agent runs these steps through Boomdrive's setup skill,
one drive at a time, whenever the person chooses.

1. **Finish work under way** in the drive. Each of its places merges
   or is dropped, and each bolt under way merges.
2. **The host's list of keys joins the account, once**, the first time
   the host attaches to an account. The owner's security key and their
   key in the cloud both sign the entry that names the list's last
   state. From then on the host's list takes no entry, and the cloud
   keeps it whole beside the account's list. Every act signed before
   the join is checked against it, and every later act on the host,
   in any drive, against the account's list.
3. **The cloud takes the drive's id.** The cloud makes the drive in
   the account with the id the host gave it, where no drive holds that
   id. A join sent twice names one drive. `host.toml` then names the
   account for the drive.
4. **Sync on.** Each history the cloud keeps for the drive opens with
   the cloud and sends every entry in order: Boom, timber, Rollway,
   millpond, flume and sluice. headwater's stays on the host, since
   the cloud keeps none. eddy keeps no history, and its sign-ins stay
   in the host's credential store (Boom:
   `eddy-keeps-no-record-and-runs-no-model`). The raw material millpond
   banks stays on the host that took it (Boom:
   `millponds-raw-bank-and-each-adapters-state-stay-on-their-host`).
   The agent checks that each history's head in
   the cloud is the host's head, and the page shows the drive whole:
   its decisions and rules, releases, plan, inbox, places and merges.

A host with several drives joins them one at a time, or never: some
drives can join while others stay on the host for good, and joining
one drive never moves another. A drive that stays keeps working as
before, on the host alone. Once the host has attached, its acts are
signed against the account's list of keys like every other drive's,
and the cloud holds only the fingerprint of its history, never its
entries (Boom: `each-store-writes-its-signed-head-into-the-ledger`).

### The design's own choices

| Choice | Taken | Not taken, and why |
|---|---|---|
| Where the host's list of drives lives | in `host.toml`, beside each synced drive's account | a file of its own, which every tool would read beside `host.toml` |
| When the host's list of keys joins | at the host's first attach to an account, for every drive on the host | at each drive's join, which would leave a drive on the host signing against a list that has stopped |
| An id the cloud refuses because a drive holds it | the drive's rules are proposed into a new drive, and the person accepts them with one signature, as a repository moves today | renaming every history, which needs a step in each tool for a case a random id makes rare |
| The drive `local` on today's hosts | an agent makes it a drive of its own with an id, and moves the bookkeeping out once nothing is in flight | code that converts it, which no other move keeps |

## Several hosts with no cloud

Each host's drives are its own: two hosts that each make a drive
named `work` make two drives with two ids. git carries the code
between them and nothing else does, as with no cloud today. Boomdrive
Cloud is how several hosts share one drive. A second host joins a
drive once that drive is in the cloud.

## Found while reading

- **A place that names no drive reads an empty Boom on an attached
  host.** flume gives its agent `BOOM_DRIVE=local`. This talk's own
  place runs that way: its agent found no Boom history until it named
  the drive by hand. The default above, the repository's drive first,
  closes it.
- millpond starts flume's work with no drive named
  (millpond `crates/millpond/src/send.rs:48-67`). The same default
  sends it to the drive that keeps the repository.
- `boom verify --help` says it checks "the log's whole chain"; the code
  checks a hash tree (boom `crates/boom/src/cli.rs:573`).

## Claims for Boom

This talk proposed the claims in Boom as the narrative `drives-on-a-host-and-in-the-cloud`, which includes 27 claims: 8 new, 7 that take the place of claims named for `local`, and 12 amended. The person accepted its version `1d9e48337612` in Boom's entry 4999, with the 15 new claims. Its version `44f98a05126d` names the 12 amended claims at their drafts, and waits on the person's accept. The claim `an-unattached-host-keeps-one-drive-of-its-own-named-local` is replaced by `a-host-with-no-account-keeps-each-of-its-drives-on-the-host`.

### New

| Kind | Name | Statement |
|---|---|---|
| decision | `a-drive-is-the-same-with-or-without-the-cloud` | A host keeps any number of drives, each with one id and its own store in each tool, and a drive in the cloud is such a drive whose sync is on; no drive is special. |
| decision | `a-host-with-no-account-keeps-each-of-its-drives-on-the-host` | A host keeps each drive that no account holds on the host, with each tool's store of it as <store>_<drive> and no backend, and nothing of the drive leaves the host until the drive joins the cloud. |
| decision | `a-drive-keeps-the-id-it-was-made-with-for-life` | A drive keeps for life the id it was made with, on a host or in the cloud, and the cloud takes a host's drive under that id where no drive holds it. |
| decision | `a-drive-joins-the-cloud-by-turning-on-its-sync` | A drive on a host joins the cloud at its owner's choice, once its work under way has finished: the cloud takes its id, and each store that the cloud keeps for it syncs whole from its first event, with nothing renamed, moved or converted. |
| decision | `a-tool-takes-the-named-drive-else-its-repositorys-else-the-default` | A tool takes its drive from --drive, else its drive variable, else the drive that keeps the repository it runs in, else the host's default drive. |
| decision | `host-toml-lists-every-drive-the-host-keeps` | The host's `host.toml` files list every drive that the host keeps: each account's file lists that account's drives, and the host's own file lists each drive that no account holds and names the default drive. |
| decision | `a-hosts-own-bookkeeping-stays-apart-from-every-drive` | A tool's facts of the host itself, such as sluice's claim on a worktree and flume's message to a role's address, stay on the host apart from every drive and never sync. |
| decision | `a-hosts-ledger-joins-once-and-is-kept-whole-and-frozen` | A host's own ledger joins an account once, at the host's earliest attach; it takes no entry after, the cloud keeps it whole beside the account's ledger, and an act signed before the join is checked against it. |

### Changed

| Claim | What changes |
|---|---|
| `a-host-that-is-not-attached-serves-one-drive-named-local` | replaced by `a-drive-is-the-same-with-or-without-the-cloud` |
| `an-unattached-host-keeps-one-drive-of-its-own-named-local` | replaced by `a-host-with-no-account-keeps-each-of-its-drives-on-the-host` |
| `boom-takes-its-drive-from-drive-boom-drive-or-local`, and the same claim of timber, Rollway, millpond and headwater | each replaced by `<tool>-takes-the-named-drive-else-its-repositorys-else-the-default` |
| `a-claim-is-an-event-of-the-local-drives-store` | replaced by `a-claim-is-an-event-of-sluices-store-of-the-host` |
| `a-message-to-a-roles-address-is-a-delivery-of-the-store-of-local` | replaced by `a-message-to-a-roles-address-is-a-delivery-of-flumes-store-of-the-host` |
| `a-places-drive-is-the-one-its-launch-names`, `a-launch-goes-to-the-cloud-drive-its-repositorys-drive-names` | a launch that names no drive takes the repository's drive, else the default |
| `a-submissions-drive-is-the-one-its-caller-names`, `a-previews-drive-is-the-one-its-caller-names`, `a-branchs-records-are-in-the-store-of-the-drive-that-registers-its-repository`, `the-round-that-decides-an-outcome-records-its-delivery` | "the drive local" becomes the default drive |
| `flume-host-serves-each-drive-an-attachment-or-a-held-place-names`, `flume-host-opens-its-store-before-it-binds-its-socket` | flume host serves every drive `host.toml` lists |
| `a-store-syncs-with-its-object-while-host-toml-names-its-drive` | a drive syncs while its entry names an account; a tool whose history the cloud does not keep keeps it under the drive, unsynced |
| `a-history-that-only-its-host-holds-lives-in-the-data-folder` | the only copy is the history of a drive that does not sync, by its id, not `_local` |
| `a-machine-keeps-a-drives-boom-files-in-files-sqlite-in-the-stores-folder` | "the drive local among them" goes |
| `a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign` | its point 4 names the join once per host, the list kept whole and frozen, and each drive syncing whole |

`a-drive-belongs-to-one-account-for-life` holds as it stands: a drive
made on a host takes its one account at its join.
