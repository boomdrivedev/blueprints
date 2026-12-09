# The drive's signed history, and how long it is kept

A research talk, 2026-12-09, held with the person by the design agent's
researcher.

## What this designs

Every tool keeps its records for a drive as one history of entries:
flume's places, sluice's merges, timber's releases and its moves of
beta and stable, Boom's decisions and rules, millpond's inbox, the
planner's bolts. Each entry names the one before it by its fingerprint.
The cloud signs a fingerprint over each whole history every time it
grows, and posts one fingerprint over every account to a public log
each hour. Your yes is signed on your own device. So anyone holding a
drive's history can check that nothing in it changed, and who said
yes to what.

How long that history is kept is decided in outline: nothing in it is
deleted while the account lives, and a closed account is deleted after
a grace period. Four things are open, and this page designs them:

1. Where a drive's history lives on a machine with no cloud.
2. How much of the history each host keeps.
3. How long the locked part of the cloud's archive lasts, and what it
   holds.
4. How a proof stays checkable after the public log it was posted to is
   retired.

## The history in one picture

```mermaid
flowchart LR
  subgraph H["a host"]
    T["flume, sluice, timber,<br/>Boom, millpond"] --> C[("each tool's copy<br/>of its history")]
  end
  subgraph CL["Boomdrive Cloud"]
    L[("each history,<br/>newest entries")] --> F["signed fingerprint<br/>of the whole history"]
    L -->|"every 10,000 entries"| A[("archive in R2")]
    F --> P["the cloud's proof log"]
  end
  C <-->|"sync"| L
  P -->|"one fingerprint,<br/>every hour"| R["public log<br/>(Sigstore)"]
  L -->|"export"| E[("your copy")]
  E --> V["timber verify,<br/>no cloud needed"]
```

## Where things stand

Read on GitHub's main of each repository on 2026-12-09 (boomdrive-cloud
`4ae1301`, timber `2ac705c`, weir `47487cc`, boom `4ad5fa0`), in this
repository's statements, and in Boom.

| What | State | Where it was read |
|---|---|---|
| Each tool keeps its records for a drive as one history, made with weir and synced through the cloud | decided, accepted | Boom: `every-tools-records-for-a-drive-are-its-livestore-store` |
| timber's releases, moves and reports are entries of timber's history for the drive, and none is removed or rewritten | built | timber `openspec/specs/drive-store/spec.md`; `crates/timber/src/profiles/ledger/drive/` |
| In the cloud, each entry names the one before it by fingerprint, and the database refuses to change or delete one | built | boomdrive-cloud `openspec/specs/store-chain`, `event-chain` |
| The cloud builds a hash tree over each history, the kind Certificate Transparency uses, and signs each new top of it; it answers a short proof that one entry is in the history | built | boomdrive-cloud `openspec/specs/store-tree`, `timber-store`; Boom: `each-stores-log-is-proved-by-a-hash-tree` |
| A host's key is registered and removed in the account's own signed log | built | boomdrive-cloud `openspec/specs/account-key-log` |
| Your yes is signed on your device, by a short-lived key your passkey certifies | decided, accepted; not built | Boom: `sign-decisions-as-standard-claims-in-a-chained-log`; no passkey code in timber or the cloud's control plane |
| No entry is deleted, and a new entry corrects a wrong one; erasing a customer deletes each of their histories whole | decided, accepted | Boom: `no-event-is-deleted` |
| Every 10,000 entries the cloud cuts a snapshot, moves the older entries to an archive in R2, and a new copy starts from the snapshot; "a copy that holds older events keeps them" | decided, accepted; not built | Boom: `compaction-moves-old-events-to-the-archive`; boomdrive-cloud `design/roadmap.md`, 6.8 |
| The cloud's proof log is posted to a public log each hour and at each export, as one fingerprint over every account | decided, accepted; not built | Boom: `the-chain-head-is-anchored-in-a-public-log`; roadmap 6.7, and 6.11 for who else signs it |
| You export each history of a drive and check it with timber's `verify`, with no call to the cloud | decided, accepted; not built | Boom: `a-customer-exports-and-verifies-their-drive-offline`, `verify-a-drives-export-with-timbers-open-verifier`; roadmap 6.5, 6.6 |
| A closed account is offered its export, then deleted after a grace period; only locked parts that hold no words outlive it, until the lock ends | decided, accepted; not built | Boom: `a-closed-account-is-deleted-after-its-grace-period`; roadmap 6.9 |
| The grace period's length | open: "set with the terms of service" | boomdrive-cloud `design/roadmap.md` |
| A retired drive keeps its history, so it can come back | decided, accepted | Boom: `a-drive-is-retired-only-by-an-owners-signed-answer` |
| An erased person's sign-in and profile are deleted; the history keeps only their member number | decided, accepted | Boom: `erasing-a-person-deletes-their-mapping-and-profile` |
| A host with no cloud serves one drive, `local`, and nothing of it leaves the host | decided, accepted | Boom: `a-host-that-is-not-attached-serves-one-drive-named-local` |
| Each tool keeps its copy of a history in its state folder; Boom keeps its own in its data folder | built | Boom: `a-tool-opens-its-store-for-a-drive-through-weir-resident`, `boom-takes-its-drive-from-drive-boom-drive-or-local`; timber `drive-store` spec; deneb's `~/.local/share/boom/stores/` |
| The state folder holds what can be pulled again from the cloud; "with no cloud, the machine's copy is the only one" | decided | boomdrive-cloud `design/stores.html` |
| What timber keeps on a host can be deleted and rebuilt | decided | timber's statement, 61 and 63 |
| timber removes a cache entry after 30 days, and never removes a release or the history of its moves | built | timber's statement, 54 and 145; timber `openspec/specs/cache-keeping` |

## How long each part is kept today

| Part | Where | How long, as decided |
|---|---|---|
| Each history, newest entries | the cloud | while the account lives |
| Older entries | the archive in R2 | while the account lives |
| A copy on an attached host | the host's state folder | for good: it keeps every entry it ever held |
| A drive with no cloud | the host's state folder | until someone clears that folder |
| Your export | wherever you put it | yours |
| A closed account | the cloud | the grace period, then deleted |
| Locked parts with no words | R2 | until the lock ends; no length is set |
| The hourly public fingerprint | Sigstore's public log | as long as Sigstore serves that log |
| timber's cache | your registry | 30 days |
| A release | your registry | timber never removes one |

The four open questions are the rows with no answer, or an answer that
fails: a drive with no cloud, a host's copy, the lock, and the public
log.

## 1. A drive with no cloud keeps its only history in a folder meant to be cleared

On a host that is not attached to the cloud, `timber_local`,
`flume_local` and `sluice_local` live under each tool's state folder,
`~/.local/state/<tool>/stores/`. The family's own layout says that
folder holds what the cloud can give back, and timber's statement
says what timber keeps on a host can be deleted and rebuilt. With no
cloud there is nothing to give it back from. A clean-up or a reinstall
that clears state deletes every release, every move of stable and
every yes of the drive. Boom keeps its own under the data folder
already.

```mermaid
flowchart TB
  subgraph now["Today"]
    S1["~/.local/state/timber/stores/timber_local"] -.->|"a clean-up clears it"| X["the drive's history is gone"]
  end
  subgraph rec["Option A"]
    D1["~/.local/share/timber/stores/timber_local"] --> K["kept for good"]
    S2["~/.local/state/timber/stores/timber_&lt;cloud drive&gt;"] --> G["pulled again from the cloud"]
  end
```

| Option | What it takes | Cost |
|---|---|---|
| **A. A drive with no cloud keeps its history in the data folder; an attached drive's copy stays in state** | weir picks the folder by the drive: `local` goes under `~/.local/share/<tool>/stores/`, a cloud drive under `~/.local/state/<tool>/stores/`. timber's statement says the chain of a drive with no cloud is the drive's only copy and is never deleted to be rebuilt. An agent moves each host's `_local` folders once. | One rule in weir, a clause in timber's statement |
| B. Every history in the data folder | the same rule with no test on the drive | Backups copy what the cloud already holds, on every host |
| C. Leave it in state | nothing | A cleared folder loses the drive's whole record, with no warning |

**Recommendation: A.** The folder is how a backup tool and a person tell
what can be lost. The only copy of a drive's history belongs in the
folder kept for good, and a copy the cloud can give back belongs in the
folder that can be cleared.

## 2. How much of the history each host keeps

The cloud moves old entries to its archive, and a new copy starts from
the newest snapshot. A copy that already holds older entries keeps
them, so every host's copy grows with no end. A busy drive's flume
history takes about 1,100 entries a day: about 400,000 a year, on every
host of the drive, and again for each tool.

```mermaid
flowchart LR
  subgraph cloud["the cloud"]
    AR[("archive: entries 1 … N")] --- SN["snapshot at N,<br/>with its signed fingerprint"] --- LV[("entries N+1 … now")]
  end
  subgraph host["a host, option B"]
    HS["starts again from the snapshot"] --- HT[("entries N+1 … now")]
  end
  SN -->|"after each snapshot"| HS
  AR -.->|"read when asked"| host
```

| Option | What it takes | Cost |
|---|---|---|
| A. Keep every entry, for good (today's words) | nothing | Each host's disk grows with each tool's history, with no end |
| **B. After each snapshot, an attached host may start its copy again from it** | The host keeps only the entries after the newest snapshot. It never drops an entry the cloud has not taken. It checks every later entry against the snapshot's signed fingerprint, and reads an older one from the archive or an export when it needs one. A drive with no cloud keeps every entry (question 1). | Starting a copy from a snapshot waits on LiveStore, which the accepted decision already counts on |
| C. Keep a fixed window, such as 90 days | a setting per host | Breaks the check: a copy that drops entries by date holds no signed fingerprint to start from |

**Recommendation: B.** The cloud's archive already keeps the whole
history, and the snapshot's signed fingerprint lets the host still
check everything after it. A host's disk then holds at most one
snapshot's worth of each tool's history, about nine days of a busy
drive's flume entries.

## 3. How long the locked part of the archive lasts, and what it holds

The decided rule keeps locked parts with no words after an account
closes. But an entry holds its words inline: a drive's name, a
repository's name, what you wrote. A lock over whole entries would keep
a closed customer's words past their deletion, which the same rule
forbids. So the archive is two parts, and only one of them is locked.

```mermaid
flowchart TB
  E["an archived entry"] --> W["its words:<br/>names, what people wrote"]
  E --> PR["its proof:<br/>place, fingerprint of its words,<br/>writer's number, signatures,<br/>the signed fingerprints of the history"]
  W --> R1[("R2, unlocked<br/>archive/words/&lt;drive&gt;/")]
  PR --> R2[("R2, locked<br/>archive/proof/&lt;drive&gt;/")]
  R1 -->|"account closes, grace period ends"| DEL["deleted"]
  R2 -->|"lock ends"| DEL2["deleted"]
```

The hash tree already allows the split: each entry's place in the tree
holds the fingerprint of its words apart from the rest, so deleting the
words leaves the tree checkable (Boom:
`each-stores-log-is-proved-by-a-hash-tree`).

R2's bucket lock takes a rule per folder, by age, until a date, or with
no end, and stops even the cloud's own keys from deleting what it
covers. A bucket with lock rules cannot be emptied.

```json
{ "rules": [
  { "id": "proof",
    "prefix": "archive/proof/",
    "condition": { "type": "Age", "maxAgeSeconds": 31536000 },
    "enabled": true } ] }
```

The rule covers `archive/proof/` and nothing under `archive/words/`, so
the words of a closed account are deleted with it while the proof stays
until its lock ends. The age shown is one year.

| Option | What it protects | Cost |
|---|---|---|
| A. No lock | nothing beyond the hash tree | Someone holding the cloud's keys can delete history; the public fingerprint shows it changed, and nothing brings it back but your export |
| **B. Lock the proof part by age** | history from deletion, by mistake or by a stolen key, for the length chosen | A closed account's proof part, with no words in it, stays until its lock ends. A proof part written by mistake cannot be removed early. |
| C. Lock the proof part with no end | the same, for good | A closed account leaves numbers and fingerprints in the cloud for good; storage grows without end, though small: a few hundred bytes an entry |

**Recommendation: B, and the length is yours.** The lock decides how long
the cloud promises your history survives its own mistakes and a stolen
key. It cannot be shortened once set, and it shapes what a closed
account leaves behind, so it is a choice for you, not for the design.
A year matches the span most audits ask a log to cover.

## 4. A proof that outlives the public log it was posted to

Each hour the cloud posts one fingerprint over every account to a
public log, Sigstore's Rekor. Sigstore moves Rekor to a new log from
time to time and freezes the old one, and its own notes say an old one
is turned down later. A proof fetched from a retired log years on may
get no answer.

```mermaid
sequenceDiagram
  participant C as the cloud's proof log
  participant R as Rekor
  participant X as your export
  participant V as timber verify
  C->>R: one fingerprint, each hour
  R-->>C: the entry, its proof, Rekor's signed top
  C->>C: keeps Rekor's answer whole
  C->>X: the answers the export needs
  V->>X: checks them with Rekor's public key
  Note over V: no call to Rekor or the cloud
```

| Option | What it takes | Cost |
|---|---|---|
| A. Fetch the proof from Rekor when someone checks | nothing at posting time | A check fails once Sigstore turns that log down |
| **B. Keep Rekor's whole answer when posting** | The cloud keeps each hour's answer, the entry, its proof and Rekor's signed top, in its proof log, and each export carries the ones it needs. timber's `verify` checks them with Rekor's public key, which Sigstore's trusted root keeps for retired logs. | A few kilobytes an hour, about 9,000 answers a year |

**Recommendation: B.** The export is meant to be checked with no call to
any service, and that must hold after Sigstore moves on.

## Recommendations together

| Question | Recommendation | Whose choice |
|---|---|---|
| 1. A drive with no cloud | its history lives in the data folder | the design's |
| 2. A host's copy | after each snapshot, an attached host starts again from it | the design's |
| 3. The locked part | lock the proof part, never the words, by age | the split is the design's; the length is yours |
| 4. The public log | keep Rekor's whole answer at posting time | the design's |

## Outside this talk

- What happens to a drive's history kept on one machine when that
  machine later joins the cloud is the subject of its own talk, "a drive
  on one machine that later joins the cloud".
- A release's bytes live in your registry, whose own clean-up rules can
  remove them. The history then still proves what was released and who
  moved it, and the bytes are gone. timber never removes one.
- The grace period of a closed account is set with the terms of
  service.

## What the talk settled

Nothing yet.
