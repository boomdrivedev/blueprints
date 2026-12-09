# A drive on one machine that later joins the cloud

A research talk, 2026-12-09, held with the person by the design agent's
researcher. It covers the family's tools used with no cloud, and what
happens to what they kept when that person later starts Boomdrive Cloud.

## What this designs

Every tool works on one machine with no cloud. When the person later
joins Boomdrive Cloud, the new drive in the cloud starts empty, and two
things follow it. An agent moves Boom's whole history of decisions and
rules into it once. timber reads its release history back from the
registry that holds the releases. Work in flight finishes on
the machine first. Everything else that flume, sluice and millpond kept
stays readable on the machine and does not move.

## Four ways a person uses the tools

```mermaid
flowchart LR
  subgraph none["No cloud"]
    one["One machine"]
    many["Several machines"]
  end
  subgraph cloud["Boomdrive Cloud"]
    start["Starts here"]
  end
  one == "joins later" ==> start
  many -. "joins to share" .-> start
  classDef ok fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  classDef limit fill:#fdf0d5,stroke:#b26a00,color:#0e1116
  class one,start ok
  class many limit
```

| Use | What happens | State |
|---|---|---|
| One person, one machine, no cloud | Each tool keeps its history on the machine, under the machine's own drive, `local`. The tools call each other on the machine. Nothing leaves it. Each tool lists what waits on the person; no single list holds it all. | built |
| One person, several machines, no cloud | Each machine is a drive of its own. git carries the code between them, and nothing else does: a decision accepted on one machine is not on the other, and two machines that publish one repository's releases keep two histories of it. | decided: a drive with no cloud is one machine |
| A person who starts with the cloud | The cloud's page makes the drive, the machine joins it with a code from the page, and each tool's history syncs through the cloud from the first entry. | built |
| A person who used the tools with no cloud, then joins | This page. | proposed here |

## Where things stand

Read on main of each repository and in Boom on 2026-12-09.

| What | State | Where it was read |
|---|---|---|
| A machine with no cloud keeps one drive of its own, named `local`, for every repository that no cloud drive names, and each tool's history for it never leaves the machine | built, accepted | Boom: `an-unattached-host-keeps-one-drive-of-its-own-named-local`, `a-host-that-is-not-attached-serves-one-drive-named-local`; weir `crates/weir-resident/src/sync.rs:185-194` |
| A tool's history syncs only through Boomdrive Cloud; without it a drive is one machine | decided, accepted | Boom: `a-store-syncs-only-through-boomdrive-cloud` |
| No tool needs the cloud, and each works the same without it | decided, accepted | Boom: `no-open-source-tool-needs-the-cloud` |
| The cloud makes a drive's id from the account, the member and the ask; no machine can offer an id of its own | built | boomdrive-cloud `workers/control-plane/src/routes/account.ts:61-131`, `src/derived-id.ts` |
| Joining writes one file on the machine, `host.toml`, and moves nothing; the `local` history stays where it is | built | weir `crates/weir-attach/src/attachment.rs`; flume `crates/flume/src/host/attach.rs` |
| A drive moves between clouds only by starting fresh, after its work in flight merges and its open questions are answered | decided, accepted | Boom: `the-boomdrive-drive-tests-each-version-on-staging` |
| crew's plan moves to the cloud by hand: its work in flight merges and an agent adds its waiting units again | decided, accepted | Boom: `a-crew-drive-moves-to-the-clouds-planning-by-hand` |
| No tool has a command that copies one drive's history into another | built (none) | weir, boom, flume, sluice, timber, millpond and boomdrive-cloud on main |
| Boom moved its older history file whole into one drive, each entry at its number, with its signature | built, accepted | Boom: `boom-import-ledger-moves-an-old-ledger-whole-into-one-drives-store`; boom `crates/boom/src/ledger_file.rs` |
| timber writes a drive's release history back from the registry and git tags | built | timber `timber rebuild --help`; timber spec `host-record` |

## What each tool keeps, and what of it matters later

No tool writes the drive's id into an entry: the drive is only the name
of the folder and of the history in the cloud. That holds for all five
tools (boom `crates/judge/src/entry.rs`; flume `crates/flume-events`;
sluice `schema/`; timber `schema/v1`; millpond `schema/`).

| Tool | What it keeps | Still needed once the work is done? | Can it be read back from somewhere else? |
|---|---|---|---|
| Boom | Every decision and rule, each version, each accept signed by the person's security key, and the notes on them | Yes, for as long as the drive lives | No. Boom's history is the only copy. |
| timber | Each release, each move of a release channel such as beta or stable, signed by whoever made it, and each report of where a release runs | Yes: every move reads the channel's last move, and a rollback is a move back | Yes. The registry holds each release with its signed moves beside it, and git holds the tags. |
| flume | Each piece of work it ran: its start, its runs, its questions and its end | No. Once the work merges, git and the drive's plan hold what it did. Its ends wait at most a week for whoever asked. | No, and nothing needs to. |
| sluice | Each merge: its checks, its verdict, the outcome it owes flume | No, beyond a week. sluice's signed check runs live in git. | Its signed runs, from git |
| millpond, which collects notes and sends them as work | Its inbox: each note, each item sent, its settings | Open items, until each is sent or closed | Notes, from millpond's own import of captured notes |

## The ways a machine's history can reach the cloud

```mermaid
flowchart TB
  q(["The machine joins"])
  q --> fresh["Start fresh"]
  q --> copy["Copy every tool"]
  q --> lasting["Lasting id from day one"]
  q --> boom["Start fresh,<br/>Boom moves whole"]
  classDef no fill:#f6dcdc,stroke:#b3261e,color:#0e1116
  classDef part fill:#fdf0d5,stroke:#b26a00,color:#0e1116
  classDef yes fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class copy,lasting no
  class fresh part
  class boom yes
```

### Start fresh, and leave the machine's history on the machine

The new drive starts empty in every tool. The machine keeps its old
history under `local`, and a person or agent reads it with `--drive
local`.

- **Takes:** nothing new. It is how joining works today.
- **Cost:** the drive starts with no decisions and no rules. Every agent
  in the new drive works as if Boom held nothing for the repository,
  until each rule is proposed and accepted again.
- **Complexity:** none.

### Copy each tool's history into the new drive

Each tool gets a copy step that reads its `local` history and writes it
into the new drive.

- **Takes:** five copy steps, one in each tool.
- **Cost:** flume and sluice hold entries that the cloud refuses from a
  machine: a person's answers and the claims on a working copy
  (boomdrive-cloud `src/permissions/definition.ts:155-171,289-319`). The
  cloud takes entries in order, so one refused entry holds every entry
  after it. Boom's copy has to keep each entry's position exactly, or
  every accept after the first counts for nothing (boom
  `crates/judge/src/judge.rs:853-872`). Most of what flume and sluice
  copy is worth nothing once the work merges.
- **Complexity:** high, in five tools and the cloud, for little.

### Give the machine's drive a lasting id from the first day

The machine makes an id for each project the first time a tool runs,
and joining starts the sync with nothing moved. The sync library
already keeps every entry made with no cloud as waiting, and sends it
all when a cloud appears (weir's pinned LiveStore,
`livestore-sync/src/processor.rs:191-200`).

- **Takes:** three changes. The accepted rule that the machine's own
  drive is `local` changes. The cloud gets a way to take an id that a
  machine made, where none exists. Each project on the machine gets an
  id of its own, where today they share one.
- **Cost:** the same refusals as copying. Entries made with no cloud
  skipped the checks that the cloud applies when they arrive (weir
  `crates/weir-resident/src/check.rs:126-129`). A machine that never
  joins carries an id that tells a reader nothing.
- **Complexity:** high, across every tool and the cloud.

### Start fresh, and Boom's history moves whole (recommended)

The new drive starts empty, as when a drive moves between clouds. Boom's
history moves into it once, whole, before any other Boom entry is made
there. timber reads its release history back from the registry with a
command it already has. flume, sluice and millpond start fresh after
their work in flight is done.

- **Takes:** no new code. An agent copies Boom's `local` history to the
  new drive's name before the drive holds a Boom entry, then runs
  `timber rebuild` once in each repository that timber publishes.
- **Cost:** flume's, sluice's and millpond's past stays on the machine.
  Boom's whole history goes to one drive. A drive that already holds
  Boom entries takes the rules another way. An agent proposes each rule
  that stands, and the person accepts them all with one signature. The
  old signatures stay on the machine.
- **Complexity:** low. One copy, one command, in the order below.

## The recommendation, and why

Start fresh, and move Boom's history whole. It follows the rule the
drives already have, that a drive moves only by starting fresh, and it
keeps the one history that has no other copy.

1. Boom is the only tool whose history the drive needs for its whole
   life and that no other place holds. The other four keep work that is
   over once it merges, or keep what the registry and git hold too.
2. The move needs no code because every part of it is already built.
   Boom's signatures and its hash tree name no drive
   (boom `crates/judge/src/tree.rs:52-63`). An entry made with no cloud
   waits and is sent once the drive syncs. The cloud's copy of Boom's
   history takes entries in order and judges none, so the first owner
   on the machine stays the first owner
   (boomdrive-cloud `src/boom-store.ts`). Each entry keeps its number,
   so each accept still counts.
3. timber already brings a channel back: the next move of a channel the
   drive does not hold walks back through the signed moves in the
   registry and records them first (timber spec `promotion:304-345`).
   `timber rebuild` records the releases and reports
   (timber spec `host-record:83-95`).
4. Copying every tool, or a lasting id, would put checks, refusals and
   five copy steps into every tool to keep histories nobody reads again.

The whole is proposed. Each part it rests on is built, and the whole
move has not been tried on a machine.

## What an agent does when a machine joins

```mermaid
flowchart LR
  finish["Finish<br/>work in flight"] --> make["Make<br/>the drive"]
  make --> moveboom["Move<br/>Boom"]
  moveboom --> join["Join"]
  join --> timber["Read timber<br/>back"]
  timber --> work["New work<br/>in the cloud"]
  classDef step fill:#e7eefb,stroke:#2f5fb3,color:#0e1116
  classDef key fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class finish,make,join,timber,work step
  class moveboom key
```

1. **Finish work in flight.** Each piece of work flume runs merges or is
   dropped, sluice holds nothing waiting, and millpond's open items are
   sent or closed. Work begun under `local` stays there until it ends,
   even after the machine joins (flume spec `launching:543-556`). The
   cloud then shows finished work as still open with nothing behind it,
   as it did for Willdan's machine on 2026-12-08.
2. **Make the drive** on the cloud's page, and take a join code.
3. **Move Boom**, before anything writes a Boom entry in the new drive.
   With `boom host` stopped:

   ```sh
   boom --drive <id> log                  # must show no entry
   cp -R ~/.local/share/boom/stores/boom_local \
         ~/.local/share/boom/stores/boom_<id>
   boom --drive <id> verify
   ```

4. **Join.** The machine's agent runs the line the page gives, which
   writes `host.toml` with the new drive. The runner's configuration
   names the drive's id where its name in the cloud differs:

   ```toml
   # ~/.config/boomdrive/config.local.toml
   [accounts.personal.drives.myproject]
   cloud_id = "<id>"
   ```

   Boom's history then syncs to the cloud in order. Its files go up at
   the next Boom entry the machine makes.
5. **Read timber back** in each repository that timber publishes:

   ```sh
   timber rebuild --drive <id>
   ```

   The next move of each channel brings its signed moves back from the
   registry.
6. **New work in the cloud.** The runner names the new drive for each
   piece of work. millpond's settings are set again for the new drive
   with `millpond settings --set`.

## Several machines with no cloud

A person with several machines and no cloud uses one machine as the
drive: Boom, timber and the merges run there, and the other machines
push branches through git. The tools hold no second way to share a
history between machines. Boomdrive Cloud is how several machines share
one drive.

A person's own sync server, or a git remote as one, was weighed when
each tool got its history, and left as a decision of its own that
changes no tool's code (Boom: `a-store-syncs-only-through-boomdrive-cloud`).
Nothing here asks for it.

## Found while reading

- millpond starts flume's work with no drive named
  (millpond `crates/millpond/src/send.rs:48-67`). So on a machine that
  has joined, the work millpond sends still goes to the machine's own
  drive and does not show in the cloud.
- `boom verify --help` says it checks "the log's whole chain"; the code
  checks a hash tree (boom `crates/boom/src/cli.rs:562`).

## Claims for Boom

Drafts, for the design agent to propose once the person rules.

- **Decision.** A machine's own drive joins Boomdrive Cloud by starting
  fresh, after its work in flight is done. Boom's whole history moves
  once into the new drive before any other Boom entry is made there,
  and timber reads its release history back from the registry.
- **Decision.** Where the new drive already holds Boom entries, the
  rules that stand on the machine are proposed again and the person
  accepts them with one signature. The old history stays on the
  machine.
- **Rule.** No tool copies another drive's history into a drive, and no
  code converts one: an agent moves Boom's history, and every other
  tool starts fresh.
