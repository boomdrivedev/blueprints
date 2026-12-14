# The drive's signed history, and how long it is kept

A research talk with the person, held by the design agent's researcher
on 2026-12-09 and 2026-12-13.

## What this designs

Every tool keeps its records for a drive as one history of entries:
flume's places, sluice's merges, timber's releases and its moves of
beta and stable, Boom's decisions and rules, the inbox, the planner's
bolts. Each history proves its own entries with a fingerprint over all
of them. After each signed act, the tool writes that fingerprint into
the account's ledger: timber's list of every key of the account, and
the newest fingerprint of each history. The cloud keeps one log over
every account's ledger, and posts one fingerprint of that log each hour
to Rekor, the public log of Sigstore, the open signing project that
timber already uses to check CI's signatures. Your yes is signed by your own key. So anyone
holding a drive's history can check that nothing in it changed, and
who said yes to what.

How long that history is kept is decided in outline: nothing in it is
deleted while the account lives, and a closed account is deleted after
a grace period. Four things are open, and this page designs them:

1. Where a history lives on a host when the host holds its only copy.
2. How much of each history a host keeps.
3. What the lock on the cloud's archive protects, and for how long.
4. How a proof stays checkable after the public log it was posted to
   is retired.

The drawings of this page are in `2026-12-13-the-drives-signed-history.html`.

## What is stored, and where

Read in boomdrive-cloud `design/stores.html` and in timber's statement,
8, 39 and C.1, C.13 and C.14.

| What | What it holds | Where | Kept |
|---|---|---|---|
| A history's log | each event, your signed yes among them | each tool's history for the drive: on a host in the tool's folder, in the cloud in the history's own object | while the account lives |
| The tree beside the log | one leaf for each event, and its top, which the cloud signs | beside the log, in the same object; with no cloud, the host builds it | with the log |
| Tables | what pages and tools read | built from the log, on the page, the host and in the cloud | built again at any time |
| The archive | the log's oldest events, 10,000 at a time, as two files: the events, and a copy of their part of the tree. The tree itself stays whole beside the log | R2, under the drive | question 3 |
| The ledger | every key, and each history's signed top | a LiveStore store, as each history is, but one for each account: one object in the cloud holding its log, the tree beside it and the tables built from it, keys and tops; a copy of the log on each host, which builds the same tables | while the account lives |
| The account's records | members, drives and hosts | plain tables in the Account's object in the cloud; no host keeps a copy, and they are no history | while the account lives |
| A release and its attestations | the release's bytes by digest, and the signed claims attached to it, a copy of each move of a channel among them | your OCI registry, which you run or rent and timber publishes into; one registry holds each release and its attestations, and no part of the ledger | your registry's own rules |
| Files | a file's bytes; the history keeps only its digest | R2 | with the history that names it |
| The log of ledgers | each account's ledger's signed top: one log, the cloud's, over every account, so Rekor gets one fingerprint for everyone and nothing of any account | the cloud | question 4 |
| Rekor | one fingerprint of the log of ledgers each hour | Sigstore's public log | as long as Sigstore serves it |

timber's moves of a channel are events of its log for the drive. The
claims in the OCI registry are copies, written again from the log where
the two differ.

### A version's lineage, from merge to where it runs

timber.dev gives the signed claims of each version, from its merge to
where it runs, to read by a digest, a version or a channel, and to
follow as events (Boom: `timber-gives-each-versions-claims-to-read-and-to-subscribe`,
decided, accepted; not built). Each claim is already an event of a
history: the merge is sluice's, and the publish, each claim attached,
each move of a channel and each report of where it runs are timber's,
with a copy in the OCI registry on the version's digest. The ledger
proves each of them through its history's signed top, and holds none
of them, as the accepted ledger holds no release and names no
repository.

So the read is a table built from timber's history, with sluice's
merge read through sluice's own read. A follower is a reader that keeps
its place in timber's history: a stream reader saves its own place, and
for a web address timber.dev keeps the place and moves it on each event
the address takes. The claims are kept as timber's history is: a
follower far behind reads through the archive, which answers such a
read today.

## What signing in the cloud's page needs from the ledger

You open a waiting batch in the cloud's page and sign it with your
passkey. Boom's history holds no key of yours: your passkey reaches
Boom only through the account's ledger. Signing needs the ledger's keys
alone, and each part of them is decided. A gate finds an approver's key
the same way, in the host's copy of the ledger
(`every-approval-is-signed-with-its-approvers-passkey`), and this page
changes nothing of that lookup: a host attached to an account reads its
copy from the state folder, and a drive with no cloud reads its own
ledger from the data folder (question 1).

| Signing needs | State | Where it was read |
|---|---|---|
| The account's ledger in the cloud, holding each key's registration and removal | decided, accepted | Boom: `timbers-ledger-is-one-object-for-each-account` |
| Your first key written at your first sign-in, and the passkey of app.boomdrive.dev made in place on your first run | decided, accepted | Boom: `the-cloud-writes-a-first-key-only-at-a-sign-in`, `a-members-signing-passkey-is-registered-in-each-accounts-key-log` |
| Each host's copy of the ledger, synced while `host.toml` names the account | decided, accepted | Boom: `a-store-syncs-with-its-object-while-host-toml-names-its-drive` |
| Boom checks your signature against the host's copy, and the yes counts there at once | decided, accepted | Boom: `an-act-counts-for-good-once-its-head-is-in-the-ledger-before-any-revocation` |
| Each history's fingerprint written into the ledger after each signed act, so the yes counts for good | decided, accepted; signing works before it | Boom: `each-store-writes-its-signed-head-into-the-ledger` |

The four questions below touch none of these: they decide where a
ledger with no cloud lives on disk, how the ledger's old entries move
to the archive, and the log of ledgers. So the passkey's registration
in the ledger and timber's Keys page wait on nothing here. One thing is
built in from the start: the ledger keeps every change to each key, and
not only the keys that stand now. A check reads what the ledger held
when the act was signed, and question 2's snapshot of the ledger needs
the same.

## The history in one picture

```mermaid
flowchart LR
  subgraph H["a host"]
    T["each tool"] --> C[("its history")]
    C -->|"fingerprint"| LH[("ledger copy")]
  end
  subgraph CL["Boomdrive Cloud"]
    L[("each history")] -->|"every 10,000"| A[("archive")]
    LG[("the account's<br/>ledger")] --> CP["log of ledgers"]
  end
  C <-->|"sync"| L
  LH <-->|"sync"| LG
  CP -->|"each hour"| R["public log<br/>(Rekor)"]
  L -->|"export"| E[("your copy")]
  E --> V["timber verify"]
```

## Where things stand

Read on GitHub's main of each repository on 2026-12-13 (boomdrive-cloud
`d1fa06c`, timber `62d80a1`, weir `d752920`, boom `435b7e0`), in this
repository's statements, and in Boom at entry 4826.

| What | State | Where it was read |
|---|---|---|
| Each tool keeps its records for a drive as one history, synced through the cloud | decided, accepted | Boom: `every-tools-records-for-a-drive-are-its-livestore-store` |
| timber's releases, moves and reports are entries of timber's history for the drive, and none is removed or rewritten | built | timber `openspec/specs/drive-store`; `crates/timber/src/profiles/ledger/drive/` |
| In the cloud, each history is proved by a hash tree of the kind Certificate Transparency uses. The cloud signs each new top of it, and answers a short proof that one entry is in the history | built | boomdrive-cloud `openspec/specs/store-tree`, `store-chain`; Boom: `each-stores-log-is-proved-by-a-hash-tree` |
| A tree's place for an entry holds the fingerprint of the entry's words apart from the rest, so deleting the words leaves the tree checkable | decided, accepted; built | the same |
| Each 10,000 entries the cloud moves the oldest to its archive in R2 as two files: the entries with their words, and their proof with no words. It still answers every pull from the archive, and checks each archived entry against its tree before it sends it | built, 2026-12-10 | boomdrive-cloud `openspec/specs/store-archive` |
| At each move the cloud keeps a snapshot of the history's tables with the signed top, and a new copy starts from the newest snapshot. "A copy that holds older events keeps them." | decided, accepted; not built | Boom: `compaction-moves-old-events-to-the-archive` |
| The archive has no lock | built that way | boomdrive-cloud main holds no lock rule |
| Each account has one ledger: every person's and machine's keys, and the newest fingerprint of each history. Every host of the account keeps a copy | decided, accepted 2026-12-12; not built | Boom: `each-account-has-one-ledger-of-its-keys-and-its-stores-heads`, `timbers-ledger-is-one-object-for-each-account`, `each-store-writes-its-signed-head-into-the-ledger` |
| A drive with no cloud has a ledger of its own, made by `timber init`; the git remote that holds its pinned first entry is its witness | decided, accepted; not built | Boom: `a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign` |
| Your yes is signed by your passkey or security key itself, with a touch | decided, accepted; not built for a yes in the cloud | Boom: `sign-decisions-as-standard-claims-in-a-chained-log` |
| Each ledger's fingerprint goes to the cloud's log of ledgers, whose fingerprint is posted to a public log each hour and at each export, as one fingerprint over every account | decided, accepted; not built | Boom: `the-chain-head-is-anchored-in-a-public-log`; boomdrive-cloud `design/roadmap.md`, 6.7 |
| You export each history of a drive and check it with timber's `verify`, with no call to the cloud | decided, accepted; not built | Boom: `a-customer-exports-and-verifies-their-drive-offline`, `a-drives-export-is-a-folder-of-one-json-document-for-each-store` |
| No entry is deleted, and a new entry corrects a wrong one; erasing a customer deletes each of their histories whole | decided, accepted | Boom: `no-event-is-deleted`, `an-event-holds-its-text-inline-and-erasing-a-customer-deletes-all-their-stores` |
| A closed account is offered its export, then deleted after a grace period; only locked pieces that hold no words outlive it, until the lock ends | decided, accepted; not built | Boom: `a-closed-account-is-deleted-after-its-grace-period` |
| The grace period's length | open: "set with the terms of service" | boomdrive-cloud `design/roadmap.md` |
| A retired drive keeps its history, so it can come back | decided, accepted | Boom: `a-drive-is-retired-only-by-an-owners-signed-answer` |
| A host with no cloud serves one drive, `local`. On an attached host, a tool whose history the drive does not hold keeps it under `local`, and it never syncs | decided, accepted | Boom: `a-host-that-is-not-attached-serves-one-drive-named-local`, `a-store-syncs-with-its-object-while-host-toml-names-its-drive` |
| Each tool keeps its copy of a history in its state folder; Boom keeps its own in its data folder | built | weir `openspec/specs/tool-stores`; timber `crates/timber/src/bindings/mod.rs`; boom `crates/boom/src/store.rs` |
| The state folder holds what can be pulled again from the cloud; "with no cloud, the machine's copy is the only one" | decided | boomdrive-cloud `design/stores.html` |
| What timber keeps on a host can be deleted and rebuilt | decided | timber's statement, 61 and 63 |
| timber removes a cache entry after 30 days, and never removes a release or the history of its moves | built | timber's statement, 54 and 145; timber `openspec/specs/cache-keeping` |

## How long each part is kept today

| Part | Where | How long, as decided |
|---|---|---|
| Each history, newest entries | the cloud | while the account lives |
| Older entries, words and proof | the archive in R2 | while the account lives |
| The account's ledger | the cloud | while the account lives |
| A copy on an attached host | the host's state folder | for good: it keeps every entry it ever held |
| A history only the host holds | the host's state folder | until someone clears that folder |
| Your export | wherever you put it | yours |
| A closed account | the cloud | the grace period, then deleted |
| Locked pieces with no words | R2 | until the lock ends; nothing is locked, and no length is set |
| The hourly public fingerprint | Rekor | as long as Sigstore serves that log |

## 1. A history only the host holds lives in a folder meant to be cleared

A host keeps the only copy of a history in three cases: a host with no
cloud, whose drive is `local`; an attached host, for a tool whose
history the drive does not hold; and the ledger of a drive with no
cloud. The tools keep every history under their state folder,
`~/.local/state/<tool>/stores/`. The family's own layout says that
folder holds what the cloud can give back, and timber's statement says
what timber keeps on a host can be deleted and rebuilt. A clean-up or
a reinstall that clears state deletes every release, every move of
stable and every yes of such a drive. On an attached host the ledger
then shows the history changed, and nothing brings it back. Boom keeps
its own in the data folder already.

```mermaid
flowchart TB
  subgraph now["Today"]
    S1[("state/…/timber_local")] -.->|"cleared"| X["gone"]
  end
  subgraph rec["Option A"]
    D1[("share/…/timber_local")] --> K["kept"]
    S2[("state/…/timber_&lt;drive&gt;")] --> G["pulled again"]
  end
```

| Option | What it takes | Cost |
|---|---|---|
| **A. The host's only copy lives in the data folder; a copy the cloud holds stays in state** | Each tool gives the library that opens its histories both folders, and the library picks by drive. The ledger of a drive with no cloud goes under timber's data folder. timber's statement says a history only the host holds is never deleted to be rebuilt. An agent moves each host's `_local` folders once. | One rule in the library each tool opens its histories with, one clause in timber's statement |
| B. Every history in the data folder | the same rule with no test on the drive | Backups copy what the cloud already holds, on every host |
| C. Leave it in state | nothing | A cleared folder loses the drive's whole record, with no warning |

```text
~/.local/share/<tool>/stores/<tool>_local/   the host's only copy: kept for good
~/.local/share/timber/ledger/local/          the ledger of a drive with no cloud: kept for good
~/.local/state/<tool>/stores/<tool>_<drive>/ a copy the cloud gives back
~/.local/state/timber/ledger/<account>/      a copy the cloud gives back
```

**Recommendation: A.** The folder is how a backup tool and a person
tell what can be lost. The only copy of a history belongs in the folder
kept for good, and a copy the cloud can give back belongs in the folder
that can be cleared.

## 2. How much of each history a host keeps

The cloud moves old entries to its archive, and a new copy starts from
the newest snapshot. A copy that already holds older entries keeps
them, so every host's copy grows with no end. A busy drive's flume
history takes about 1,100 entries a day: about 400,000 a year, on every
host of the drive, and again for each tool. The ledger's copy grows too:
it takes one entry for each signed act of every history of the account.

```mermaid
flowchart LR
  subgraph cloud["the cloud"]
    AR[("archive 1 … N")] --- SN["snapshot at N<br/>signed"] --- LV[("N+1 … now")]
  end
  subgraph host["a host, option B"]
    HS["snapshot at N"] --- HT[("N+1 … now")]
  end
  SN -->|"after each move"| HS
  AR -.->|"when asked"| host
```

| Option | What it takes | Cost |
|---|---|---|
| A. Keep every entry, for good (today's words) | nothing | Each host's disk grows with each tool's history and the ledger, with no end |
| **B. After each snapshot, an attached host may start its copy again from it** | The host keeps only the entries after the newest snapshot. It never drops an entry the cloud has not taken. It checks every later entry against the snapshot's signed top, and reads an older one from the archive or an export when it needs one. The ledger is moved and snapshotted the same way, and its snapshot's tables hold every key with each change to it, so a host still checks any old signature. A history only the host holds keeps every entry (question 1). | Starting a copy from a snapshot waits on LiveStore, which the accepted decision already counts on. The ledger's archive is new work in the cloud. |
| C. Keep a fixed window, such as 90 days | a setting per host | Breaks the check: a copy that drops entries by date holds no signed top to start from |

**Recommendation: B.** The cloud's archive keeps the whole history, and
the snapshot's signed top lets the host still check everything after
it. A host's disk then holds at most one snapshot's worth of each
history, about nine days of a busy drive's flume entries. With B, the
cloud's archive and your export hold the old words, and no host does;
question 3 is what keeps the archive safe.

## 3. What the lock on the archive protects, and for how long

The archive is built, with no lock. Each 10,000 entries of a history
are two files: the entries with their words, and their proof, which
holds the tree's fingerprints and the signed top and no words. The
decided rule keeps locked pieces with no words after an account closes.
So only the proof is locked: a closed customer's words are deleted with
the account, and the proof stays until its lock ends.

R2's lock takes a rule for each folder, by age, until a date, or with
no end, and refuses a delete of what it covers. Whoever may change the
bucket's settings can remove a rule first, so the lock holds against
the cloud's own keys only where those keys cannot change the settings
(Cloudflare, "Bucket locks"). A rule names one folder by the start of its path. The archive
built today starts each path with the drive, so no one rule covers
every proof and no words:

```text
built:     drives/<drive>/stores/<history>/events/1-10000.jsonl
           drives/<drive>/stores/<history>/proofs/1-10000.json
proposed:  events/drives/<drive>/stores/<history>/1-10000.jsonl
           proofs/drives/<drive>/stores/<history>/1-10000.json
           events/ledgers/<account>/1-10000.jsonl
           proofs/ledgers/<account>/1-10000.json
```

```json
{ "rules": [
  { "id": "proofs",
    "prefix": "proofs/",
    "condition": { "type": "Age", "maxAgeSeconds": 31536000 },
    "enabled": true } ] }
```

```mermaid
flowchart TB
  P["10,000 entries"] --> W[("events/<br/>words")]
  P --> PR[("proofs/<br/>no words")]
  W -->|"grace period ends"| D1["deleted"]
  PR -->|"lock ends"| D2["deleted"]
```

The ledger's entries name keys and machines, so the ledger's archive
splits the same way. An age lock holds each file for its length after
the file is written. So no key that cannot change the bucket's settings deletes the newest proofs;
an older proof can be, and the hourly public fingerprint and every
export still show that it changed. The lock is production's alone:
staging is reset with sample data, and a bucket that holds a locked
file cannot be deleted.

| Option | What it protects | Cost |
|---|---|---|
| A. No lock | nothing beyond the hash tree | Someone holding the cloud's keys can delete history; the public fingerprint shows it changed, and only your export brings it back |
| **B. Lock `proofs/` by age** | each proof, from deletion by mistake or by a stolen key, for the length chosen | A closed account's proofs, with no words in them, stay until each lock ends. A proof written by mistake stays until someone who may change the bucket's settings removes the rule. The built paths change, and an agent moves the files already archived. |
| C. Lock `proofs/` with no end | the same, for good | A closed account leaves fingerprints in the cloud for good, which the accepted rule on a closed account forbids: it says locked pieces go when their lock ends |

A lock on the words is not offered. It would keep a closed customer's
words past their deletion.

**Recommendation: B, and the length is yours.** The lock decides how
long the cloud promises your history survives its own mistakes and a
stolen key, and it sets how long a
closed account leaves fingerprints behind, so it is a choice for you,
not for the design. A year covers the twelve months a yearly audit
looks back over.

## 4. A proof that outlives the public log it was posted to

Each hour the cloud posts one fingerprint of its own log to a public
log, Sigstore's Rekor. Sigstore starts a new Rekor log from time to
time, under a new address, and freezes the old one. Its trusted root
keeps each old log's public key, and nothing promises a frozen log
keeps answering. A proof fetched from a retired log years on may get no
answer.

```mermaid
sequenceDiagram
  participant C as the log of ledgers
  participant R as Rekor
  participant X as your export
  participant V as timber verify
  C->>R: one fingerprint, each hour
  R-->>C: its entry, proof and signed top
  C->>C: keeps the answer whole
  C->>X: the answers it needs
  V->>X: checks them, Rekor's key
  Note over V: no call to Rekor or the cloud
```

| Option | What it takes | Cost |
|---|---|---|
| A. Fetch the proof from Rekor when someone checks | nothing at posting time | A check fails once Sigstore turns that log down |
| **B. Keep Rekor's whole answer when posting** | The cloud keeps each hour's answer, Rekor's entry, its proof and its signed top, in its own log, and each export carries the ones it needs. timber's `verify` checks them with the old log's public key from Sigstore's trusted root. | A few kilobytes an hour, about 9,000 answers a year |

The log of ledgers serves every account at once, so no part of it can
be deleted for one account. Each of its entries is a ledger's
fingerprint alone, naming no account, and the table that says which
account an entry belongs to is deleted with the account. The cloud's
own log is then kept for good: once a closed account's ledger is gone,
its entries there are fingerprints of nothing anyone holds.

**Recommendation: B, with the log of ledgers kept for good.** The
export is meant to be checked with no call to any service, and that
must hold after Sigstore moves on.

## The outside review, 2026-12-13

At the person's ask, a reviewer read this page alone, with no rule,
record or repository behind it, and checked the outside facts it rests
on. Its findings, and whose each change is:

| Found | Change | Whose |
|---|---|---|
| A passkey signs what the page hands it, so a page can show one batch and collect a yes on another | show the batch's fingerprint on a second device | the person's: it changes how a yes is given |
| A history writes its top into the ledger only after a signed act, so merges with no yes never reach the ledger or the public log | each hour, every history's current top goes into the ledger | the design's |
| A ledger started from a snapshot takes its key table on trust, since the tree proves entries and not tables | every key change stays whole on every host; only old signed tops are cut | the design's |
| The account's records are plain tables with no log, so the cloud can make someone an owner unseen | role grants, host attaches and a drive's start and end become ledger entries | the person's: it changes the accepted plain tables |
| Rekor stamps whatever the cloud posts, so the cloud can show two hosts two ledgers and both check | each host keeps the last top it saw and refuses one that does not extend it; an export carries every answer from the account's start; outside witnesses co-sign each top | the person's: it changes the accepted public log |
| Rekor's newer logs give no time | keep a time stamp from a time-stamp service with each answer | the design's |
| Whoever may change the bucket's settings removes a lock rule, so the lock does not hold against the cloud's own keys | only a person holds the right to change the lock, or the proofs are copied to a store whose lock nobody can lift, such as S3 Object Lock in compliance mode | the person's: a second vendor, or who holds the right |
| A fingerprint of short words, such as "yes" or an email, can be guessed back after the words are deleted | a random salt in each entry, deleted with its words | the design's |
| Entries an attached host has not sent are an only copy in the clearable folder, and a restore from backup behind the ledger has no defined end | unsent entries count as an only copy; a restored history proves it is behind the ledger's top and records what it lost | the design's |
| An offline host counts a yes from a key revoked elsewhere, and a gate can move a release on it | a gate that moves a release waits until the yes counts for good | the person's: it changes when an accepted yes counts |
| Questions 3 and 4 disagree: one refuses to keep a closed account's fingerprints for good, the other keeps them | one rule: a salted fingerprint that names no account is no account's data, and may be kept for good | the person's: it reads the accepted rule on a closed account |
| 10,000 entries do not fall on the tree's own boundaries | cut the archive at 8,192, or in the standard tile layout of transparency logs, whose full pieces never change | the design's |

### What no fix closes

Four of the weak points narrow and stay open:

- **A page that lies.** A passkey shows nothing of what it signs. A
  second device that shows the batch's fingerprint catches a page that
  lies, but only when the person looks at it.
- **Two ledgers for two hosts.** A host that refuses a top that does not
  follow the last one it saw, and witnesses that compare tops, catch
  the cloud showing two ledgers. They catch it after the fact, and do
  not stop it.
- **The lock lifted.** On Cloudflare, whoever holds the account's
  settings can lift a lock rule. Only a lock in compliance mode at a
  second vendor holds against everyone, the person included.
- **An offline host.** A host that cannot reach the cloud cannot know of
  a revocation. A release waits until its yes counts for good; every
  other act counts on the host first and can be undone when the host
  syncs.

### What the fixes change

- **This page's recommendations:** question 1 takes unsent entries and
  a restore from backup; question 2 never cuts the ledger's key
  changes; question 3 takes the salt, pieces of 8,192 and the lock's
  right held by a person; question 4 takes a time stamp with each
  answer and every answer in each export.
- **Designs the person accepted:** every history's top each hour, as
  well as after each signed act; a host refusing a top that does not
  follow; roles, host attaches and a drive's start and end as ledger
  entries in place of plain tables; a release's gate waiting until a
  yes counts for good; and the one rule on fingerprints that name no
  account.
- **Built work:** the archive's pieces and folders, and the tree's leaf,
  which takes the salt.

The reviewer kept as sound: the only copy in the kept folder, keeping
Rekor's whole answer, the words and the proof as two files, never
locking words, one ledger for each account, one log of ledgers over
every account, every change to each key kept, and the log as the one
source with tables and the registry as copies.

## Recommendations together

| Question | Recommendation | Whose choice |
|---|---|---|
| 1. The host's only copy | it lives in the data folder; a copy the cloud holds stays in state | the design's |
| 2. A host's copy | after each snapshot, an attached host starts again from it; the ledger is moved the same way | the design's |
| 3. The lock | `proofs/` apart from `events/`, locked by age, in production | the paths are the design's; the length is yours |
| 4. The public log | keep Rekor's whole answer; the log of ledgers holds fingerprints alone and is kept for good | the design's |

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

- **The four recommendations and the outside review's fixes.** The
  person, 2026-12-13: "I accept the changes. I don't see any reason why
  the lock couldn't stay with me for now." and "I'm fine with your
  recommendation for number 3 and with your recommendation for the lock
  length." The proofs are locked for one year, the person alone holds
  the right to change the lock, and the second-device check of a batch
  stays a known limit. The fix for guessed words takes no new salt: a
  leaf already mixes in the writer's random ids, which no proof holds.
  Proposed in Boom by this talk as the narrative
  `how-long-a-drives-signed-history-is-kept@c1a29a5be39a`, with five
  new claims and seven amended ones, which the person accepted in
  Boom's entry 4847.
- **The registry runs on Cloudflare, our own.** The person, 2026-12-13,
  in the review of this page's drawings: "I think it's become obvious
  that we need to run our own registry on Cloudflare, as directly as
  possible, to get the best pricing." It holds each release with its
  attestations, and no part of the ledger. Cloudflare's open-source
  registry, serverless-registry, runs on Workers and R2. It is the
  design agent's to record against the accepted rule that the store is
  the owner's registry, which they run or rent.
