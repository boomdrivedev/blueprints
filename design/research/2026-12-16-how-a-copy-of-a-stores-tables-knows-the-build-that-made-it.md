# How a copy of a store's tables knows the build that made it

A research talk of 2026-12-16 between the person and boomdrive-design's
researcher. The question: a tool keeps, for each drive, a log of events
and tables that its code fills from those events. Copies of those tables
live on the page, on each host, in Boomdrive Cloud's object for the
store, and in each snapshot. When a release changes the code that fills
a table and keeps the table's columns, how does each copy know that
another build filled its rows, and what does it do then?

Each step says whether it is **built**, **decided** (accepted in Boom,
with nothing built), or **my proposal**. The last section says where
each fact was read, and when.

## What the talk settles

Nothing is settled yet. The two choices that wait on the person are in
"What names the build" and "A host keeps its events".

## Where the copies are

```mermaid
flowchart LR
  log[(store's events)]
  log --> page["page<br/>cloud's code"]
  log --> object["store's object<br/>cloud's code"]
  log --> snap["snapshot<br/>cloud's code"]
  log --> host["host<br/>the tool's own code"]
  snap -. starts .-> page
  snap -. starts .-> host
```

| copy | who fills its tables | how LiveStore names its tables' file | state |
|---|---|---|---|
| page | the cloud's table code, `store-tables`, the same code the object runs; Boom's judge as WebAssembly | by the tables' columns alone | built |
| store's object | the same code, where a store checks a push or Boom's object answers what waits | by the tables' columns alone | built |
| snapshot | the same code, at each cut of the archive | keeps LiveStore's name of its file | built |
| host | the tool's own Rust code, through weir's LiveStore crates | `state<columns>.db` | built |

A host's tables come from other code than the cloud's. flume's tables on
a host are flume's Rust tables, and the page's are the cloud's.

## What goes wrong today

**Built.** LiveStore names a copy's tables by a fingerprint of their
columns. The fingerprint covers each column's name, type, key, default
and JSON shape, and no code. A release that changes how a row is filled,
and keeps the columns, opens the same file. The copy keeps every row
that the old build wrote, and fills each later event with the new build.
One table then holds the answers of two builds, and nothing finds the
mix.

```mermaid
sequenceDiagram
  participant Old as build 1
  participant Copy as copy's tables
  participant New as build 2
  Old->>Copy: events 1..900, rows by build 1
  Note over Copy: same columns, same file
  New->>Copy: events 901.., rows by build 2
  Note over Copy: one table, two builds' answers
```

It has happened. On deneb, the page counted 141 batches that wait, and
the host's boom 0.39.0 listed 105: two builds of Boom's judge, one store.

## The design

### The rule

**My proposal.** Every copy of a store's tables names the build of the
code that filled them. A copy that another build opens is built again
from the store's events before anything reads it. A snapshot is a copy,
so it names its build too.

The name must change each time the code that fills a table changes. It
may change more often, and never less, since a name that changes less
is the fault above.

### How a copy names its build

**My proposal.** The build's name goes into LiveStore's own name for the
tables' file. Each store's tables gain one table, `build`, with no rows
and one column whose default is the build's name. LiveStore's
fingerprint covers a column's default, in its TypeScript and in its Rust
crates alike. So another build names another file, and LiveStore does
the rest itself: it opens a new file, builds the tables from the copy's
saved events, and deletes the old file.

```mermaid
flowchart LR
  open[open the copy] --> same{file for<br/>this build?}
  same -- yes --> read[read the tables]
  same -- no --> build[new file, built<br/>from saved events]
  build --> drop[old file deleted]
  drop --> read
```

No change to LiveStore. The same table works on the page, on the host,
in the object and in the snapshot. The page's check of another tab,
which compares each table's fingerprint
(`the-cloud-patches-adapter-web-so-a-page-reads-only-its-own-schemas-tables`,
proposed), finds a tab of another build through the same table.

Not taken: our own check beside LiveStore at each open, which each
place would write again; a change to LiveStore itself, which the
family would carry as a patch until its maintainers took it.

### What names the build

**Waiting on the person.** Three ways to name the build.

| | the name | a copy is built again when | cost |
|---|---|---|---|
| A | a digest of the code that fills that store's tables: for the cloud, that store's module in `store-tables` and what it imports; for Boom's judge, its WebAssembly bytes; on a host, the tool's binary | that store's code changes; on a host, at each release of the tool | the cloud's build takes a digest for each store |
| B | the release of the whole program: the cloud's revision; on a host, the tool's binary | each release of the cloud or of the tool | every page rebuilds every store at its next visit after each release of the cloud, and every snapshot is built again |
| C | a number the store's author raises by hand | the author raises it | a missed raise is the fault above |

**My recommendation: A.** In the seven days to 2026-12-16, 122
landings went to the cloud's main, and 30 of them changed any store's
table code. B makes each release rebuild every copy of every store on
every page, and every snapshot from the archive. A rebuilds only the
store whose code changed. On a host, the tool's binary names its
revision and its build
(`a-build-names-its-revision-and-takes-nothing-from-outside-its-tree`),
and that is the finest name a host has for the code in it.

### Snapshots

**Decided**, and part of it is built in the cloud: at each cut, the
object keeps a snapshot of the tables, "from which a new copy and an
attached host's copy start"
(`compaction-moves-old-events-to-the-archive`). A host or a job can
already read a snapshot's bytes from the cloud. No host starts from one
yet: weir has no snapshot code.

**My proposal.** A copy starts from a snapshot only when the snapshot's
build is its own. In practice that is a page of the cloud's release that
made the snapshot. A host's tables come from the tool's own code, so a
host never takes a snapshot's tables. It takes events. When a release of
the cloud changes a store's build, the object builds that store's tables
again from the archive and the live log, and cuts a new snapshot, as it
does now for a change of columns.

### A host keeps its events

**Waiting on the person.** The accepted compaction decision has an
attached host start again from the newest snapshot and drop its older
events. Under the rule above, a host can take no snapshot's tables, and
each release of a tool needs every event again, to build that tool's
tables. Three ways to give a host its events back.

| | what the host keeps | at a release of the tool | cost on this host today |
|---|---|---|---|
| H1 | every event, in the store's own log | builds from its own disk | flume's store on deneb: 27,222 events, 14 MB in ten days |
| H2 | only events after the newest cut | reads the archive again from the cloud | every archived event over the network, at each release |
| H3 | events after the cut, and each archived piece in its cache folder | builds from the cache, reads any piece the cache lost | as H1, in a folder the host may clear |

**My recommendation: H1.** It is LiveStore's own path, with no code of
ours: its log keeps every event, and it builds its tables from that log.
A busy drive's flume store grows about half a gigabyte a year on each
host. H2 reads that half-gigabyte again at every release. H3 keeps the
same bytes as H1 and needs weir to feed events to LiveStore from outside
its log.

### The cloud's own copies

**My proposal.** The object's tables follow the rule like any copy. The
first boot of an object after a release that changes its store's build
builds its tables again before a method that reads them answers. No push
waits on it, as now (`tables-are-livestores-wherever-they-are-read`).

## Where each fact was read

All read on 2026-12-16.

- Boom, drive `32eaa027-ca86-8bc8-aaa8-f77481c0a7c1`, at entry 5822:
  `tables-are-livestores-wherever-they-are-read@52e301df13e9`,
  `read-tables-change-only-with-their-events@e627dd14db11`,
  `an-object-migrates-its-own-schema-before-it-serves@74236252d0fc`,
  `compaction-moves-old-events-to-the-archive@f875617af257`,
  `a-build-names-its-revision-and-takes-nothing-from-outside-its-tree@07614aabced1`,
  the withdrawn
  `a-saved-boom-copy-names-its-judge-and-is-folded-again-when-it-changes@c7e54004ed5a`,
  which names this talk, and the proposed
  `the-cloud-patches-adapter-web-so-a-page-reads-only-its-own-schemas-tables@9541f9a08c39`.
- boomdrive-cloud main at `4320c89ad`: `design/stores.html`;
  `packages/store-tables` and `packages/ui/src/stores/flume.ts`, which
  takes its tables from it; `workers/control-plane/src/base/client.ts`,
  `boom-store.ts`, `store/snapshot.ts` and `store/snapshot-adapter.ts`;
  `openspec/changes/a-saved-copy-is-built-again-when-its-tables-change`;
  `git log` of the seven days to `4320c89ad`.
- LiveStore 0.5.1, as the cloud pins it: `fingerprint.js`, whose
  `defaultDescriptor` takes a column's default;
  `persisted-sqlite.js`, `getStateDbFileName`; `materialize-event.js`,
  whose materializer hash runs in development alone.
- LiveStore's Rust crates at `a5346d4`, as weir pins them:
  `livestore-sqlite/src/db.rs`, `open_folder`, which names
  `state<hash>.db` and deletes older files;
  `livestore-schema/src/fingerprint.rs`, which takes a column's default.
- weir main at `0c37963d`: `crates/weir-resident/src/store.rs`, and no
  snapshot code in `weir-resident`.
- boom main at `82fa703d`: `crates/judge/src/ledger.rs`, `state_hash`.
- deneb's own copies: `flume_32eaa027…` 27,222 events in 14 MB from
  2026-12-06; `boom_32eaa027…` 5,830 entries in 32 MB.
