# A drive on one machine that later joins the cloud

A research talk with the person, held by the design agent's researcher
on 2026-12-09 and 2026-12-13. It covers the family's tools used on one
host with no cloud, and what happens to what that host kept when the
person later joins Boomdrive Cloud.

## What this designs

Every tool works on one host with no cloud. With no cloud, `timber
init` makes the host's own list of keys, and every signed act on the
host is checked against it. When the person later joins Boomdrive
Cloud, four things follow:

1. The owner signs the join twice, once with the host's security key
   and once with their key in the cloud. The join names the last entry
   of the host's list of keys and maps the owner to their member of
   the account. This is decided.
2. The host's list of keys stops taking entries and moves whole into
   the cloud, beside the account's own list. Every act signed before
   the join is checked against it.
3. The histories that hold the drive's own record move whole into one
   new drive, with each entry in its place and its signature. These are
   Boom's decisions and rules, timber's releases, Rollway's plan and
   millpond's inbox.
4. The histories that hold the host's own facts stay on the host, under
   the drive `local`, as on every attached host. These are flume's
   places, sluice's merges and headwater's scans.

Points 2 to 4 are proposed here.

## Four ways a person uses the tools

```mermaid
flowchart LR
  subgraph none["No cloud"]
    one["One host"]
    many["Several hosts"]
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
| One person, one host, no cloud | Each tool keeps its history on the host under the drive `local`. The tools call each other on the host. Nothing leaves it. | built; the host's own list of keys is decided, not built |
| One person, several hosts, no cloud | Each host is a drive of its own. git carries the code between them, and nothing else does. | decided: with no cloud, a drive is one host |
| A person who starts with the cloud | The cloud's page makes the drive, the host joins it with a code from the page, and each history syncs through the cloud from its first entry. | built |
| A person who used the tools with no cloud, then joins | This page. | the join is decided; the rest is proposed here |

## Where things stand

Read on GitHub's main on 2026-12-13: boomdrive-cloud `4b746340`, weir
`d7529208`, timber `6bd0536e`, boom `435b7e0a`, flume `92d08726`,
sluice `eb744461`, millpond `ce90bc6`. Read in Boom at entry 4850.

| What | State | Where it was read |
|---|---|---|
| A host with no cloud serves one drive, `local`, for every repository it holds, and nothing of it leaves the host | decided, accepted; built | Boom: `a-host-that-is-not-attached-serves-one-drive-named-local` |
| No tool needs the cloud | decided, accepted | Boom: `no-open-source-tool-needs-the-cloud` |
| With no cloud, `timber init` makes the host's own list of keys from the owner's security key. It joins an account by an entry that the owner's local key and the member's cloud key both sign. "The `local` stores move whole, and earlier acts verify against the frozen local head." | decided, accepted; not built. The join is a planned unit of a later bolt, after the account's list of keys is built | Boom: `a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign`; boomdrive-cloud `openspec/changes/archive/2026-12-12-the-sign-up-keeps-the-route-a-team-chose/design.md` |
| A team on timber alone, with no cloud, can move to Boomdrive later with the records it has | decided, accepted | Boom: `timber-devs-sign-up-helps-a-team-choose-one-of-three-routes` |
| The host's list of keys takes the cloud's one form of entry, so a join brings its entries with no conversion | proposed, waits in Boom | Boom: `a-local-trust-domains-ledger-takes-the-clouds-one-ledger-schema` |
| The cloud makes a drive's id. No host can offer an id of its own | built | boomdrive-cloud `workers/control-plane/src/routes/account.ts`, `src/derived-id.ts` |
| A history with no cloud keeps every entry as waiting, and sends them all in order the first time it opens with the cloud | built | LiveStore at weir's pinned revision `fc59cee`, `livestore-sync/src/processor.rs:180-200` |
| The cloud refuses a whole batch if one entry in it needs a right the sender lacks, and keeps every later entry waiting behind it | built | boomdrive-cloud `openspec/specs/store-pushes` |
| A host may send every entry of Boom, timber, Rollway and millpond that a host writes. A person's accept made in the cloud is the cloud's own write | built | boomdrive-cloud `src/permissions/definition.ts:495-523`; `openspec/specs/boom-store` |
| No one may send sluice's claim on a working copy. It lives in `sluice_local` alone | decided, accepted; built | Boom: `a-claim-is-an-event-of-the-local-drives-store`; `definition.ts:265-268` |
| A message to a role's address is kept in `flume_local` | decided, accepted | Boom: `a-message-to-a-roles-address-is-a-delivery-of-the-store-of-local` |
| On an attached host, a tool whose history the cloud does not keep stays under `local`. The cloud keeps no headwater history | decided, accepted; built | Boom: `a-store-syncs-with-its-object-while-host-toml-names-its-drive`; boomdrive-cloud `workers/control-plane/stores/` |
| A history that only its host holds lives in the tool's data folder; a copy the cloud gives back lives in the state folder | decided, accepted 2026-12-13; not built | Boom: `a-history-that-only-its-host-holds-lives-in-the-data-folder` |
| A history restored from a backup syncs only once the list of keys shows it is not behind | decided, accepted; not built | Boom: `a-restored-history-syncs-only-once-the-ledgers-head-extends-it` |
| Boom's position for each entry counts: an accept checks the entries before it by their numbers | built | boom `crates/judge/src/judge.rs` |
| A repository moves its rules into another drive whole, and a person accepts many with one signature | decided, accepted | Boom: `a-repository-moves-its-records-and-rules-into-boom-whole-and-a-person-accepts-many-with-one-signature` |
| No tool has a command that copies one drive's history into another | built (none) | each repository above |

## What each history holds, and where it goes

| History | What it holds | Can a host send all of it? | Does a rule keep it on the host? | Goes |
|---|---|---|---|---|
| Boom | every decision and rule, each accept signed by the person's key | yes | no | moves whole |
| timber | each release, each move of beta or stable, each report of where a release runs | yes | no | moves whole |
| Rollway | the plan: each proposal, each signed answer, each bolt and unit | yes | no | moves whole |
| millpond | the inbox: each note, each item sent, its settings | yes | no | moves whole |
| flume | each place on the host: its start, its runs, its questions, its end, and messages to role addresses | yes | yes, messages to a role's address | stays |
| sluice | each merge, its checks and verdict, and each claim on a working copy | no: a claim is refused | yes, claims | stays |
| headwater | each scan of a repository's dependencies | the cloud keeps none | yes | stays |
| the host's list of keys | each key of the owner and of each host, and each history's signed head | joins by a signed entry | no | moves whole, frozen |

A history that moves holds the drive's own record, and holds no other
copy of it. A history that stays holds facts of the host, which a rule
already keeps there on every attached host.

## The question the decided join leaves open

The accepted join says the `local` histories move whole. It does not
say which ones, and it does not say where the host's list of keys goes
once the account's list takes over.

### Which histories move

```mermaid
flowchart TB
  q(["The host joins"])
  q --> all["Every history"]
  q --> drive["The drive's record"]
  q --> boom["Boom alone"]
  classDef no fill:#f6dcdc,stroke:#b3261e,color:#0e1116
  classDef yes fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class all,boom no
  class drive yes
```

| Option | What it takes | Cost |
|---|---|---|
| **A. Every `local` history moves** | the same folder move for seven histories | sluice's first claim is refused, and every sluice entry after it waits for good. flume's messages to role addresses reach the cloud, which a rule forbids. The host then has an empty `local` for the facts that must stay on it. |
| **B. The drive's record moves; the host's facts stay (recommended)** | the folder move for Boom, timber, Rollway and millpond | flume's past places and sluice's past merges stay on the host, readable with `--drive local`. Work under way finishes under `local` first. |
| **C. Boom alone moves** | the folder move for Boom; `timber rebuild` reads timber's releases back from the registry; the plan and the inbox start empty | timber's history is the source and the registry holds copies, so a rebuild loses who moved each channel where the registry's copy was lost. The plan's signed answers and the inbox's notes are lost. |

### Where the host's list of keys goes

```mermaid
flowchart LR
  old["An accept<br/>on the host"] --> local[("host's keys,<br/>frozen")]
  join["The join entry"] --> local
  acct[("account's<br/>keys")] --> join
  classDef key fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class local,join key
```

| Option | What it takes | Cost |
|---|---|---|
| **i. Kept whole and frozen, beside the account's list (recommended)** | the cloud keeps the host's list as it stood at the join, as its own history. The join entry in the account's list names its last head. A host checks an act made before the join against it. | one more history for each joined host, which takes no entry after the join |
| ii. Copied into the account's list | each entry written again after the account's first entries | each entry gets a new number, so every proof made on the host no longer matches. An act signed before the join cannot be checked. |

## The recommendation, and why

B and i. The drive's record moves whole into one new drive, the host's
own facts stay on the host, and the host's list of keys is kept whole
and frozen beside the account's.

1. It keeps every history that holds the drive's own record and has no
   other copy: the decisions and rules, the releases, the plan and the
   inbox.
2. It follows the rules already accepted for an attached host. sluice's
   claims and flume's messages to role addresses stay under `local` on
   every attached host, so they stay there on a host that joins.
3. A host may send every entry of the four histories that move, so the
   cloud refuses none, and nothing waits behind a refusal.
4. Each entry keeps its number and its signature, so each accept still
   counts, and each act signed before the join is checked against the
   list that held its key at the time.
5. Moving a history needs no new code. Each one is a folder that its
   tool opens under the new drive's name. The sync library sends every
   entry in order the first time the folder opens with the cloud. Only
   the join needs new code, and that is already planned.

The limits:

- A history moves only into a new drive that holds no entry of it, and
  this host is the first to join that drive. Boom's numbers would
  otherwise clash with the drive's own entries.
- `local` moves whole into one drive. A person who wants several drives
  moves a repository from that drive to another later, by the accepted
  way: its rules are proposed again and accepted with one signature.
- A person who already has a drive in the cloud and wants this host's
  rules in it takes the same way: the agent proposes each rule that
  stands, and the person accepts them all with one signature.

## What an agent does when a host joins

```mermaid
flowchart LR
  finish["Finish<br/>work"] --> make["Make<br/>the drive"]
  make --> sign["Sign<br/>the join"]
  sign --> move["Move<br/>histories"]
  move --> attach["Attach"]
  attach --> sync["Histories<br/>sync up"]
  classDef step fill:#e7eefb,stroke:#2f5fb3,color:#0e1116
  classDef key fill:#dff3e4,stroke:#2e7d32,color:#0e1116
  class finish,make,attach,sync step
  class sign,move key
```

The person's agent runs these steps with Boomdrive's setup skill.

1. **Finish work under way.** Each place flume runs merges or is
   dropped. sluice holds nothing waiting. Each bolt under way merges.
   A place begun under `local` stays there until it ends, even after
   the host joins (flume spec `launching`).
2. **Make the drive** on the cloud's page. The person's first sign-in
   writes their first key into the account's list.
3. **Sign the join.** The owner's security key signs an entry of the
   account's list that names the last head of the host's list and maps
   the owner to their member. The owner's key in the cloud signs it
   too. From then on the host's list takes no entry, and the cloud
   keeps it whole.
4. **Move the histories**, with every tool on the host stopped:

   | History | From | To |
   |---|---|---|
   | Boom | `~/.local/share/boom/stores/boom_local/` | `~/.local/share/boom/stores/boom_<drive>/` |
   | timber | `~/.local/share/timber/stores/timber_local/` | `~/.local/state/timber/stores/timber_<drive>/` |
   | Rollway | `~/.local/share/rollway/stores/rollway_local/` | `~/.local/state/rollway/stores/rollway_<drive>/` |
   | millpond | `~/.local/share/millpond/stores/millpond_local/` | `~/.local/state/millpond/stores/millpond_<drive>/` |

   A history the cloud gives back lives in the state folder, by the
   accepted rule. Boom keeps each of its histories in its data folder.
   Until that rule is built, timber's, Rollway's and millpond's `_local`
   histories are in the state folder, and the move is a rename there.
5. **Attach.** The host's agent runs the line the page gives. It writes
   `host.toml` with the new drive and the histories the cloud keeps for
   it. The runner's configuration names the drive's id:

   ```toml
   # ~/.config/boomdrive/config.local.toml
   [accounts.personal.drives.myproject]
   cloud_id = "<drive>"
   ```

6. **Each history syncs up.** Each moved history opens with the cloud
   and sends every entry in order. The agent checks that each one's
   head in the cloud is the host's head, with `boom --drive <drive>
   verify` for Boom. The page then shows the drive's decisions and
   rules, its releases, its plan and its inbox. New work names the new
   drive.

## Several hosts with no cloud

A person with several hosts and no cloud uses one host as the drive:
Boom, timber and the merges run there, and the other hosts push
branches through git. When that person joins, that host's histories
move into the new drive. Each other host moves into a drive of its own,
or its rules are proposed again into the first drive.

## Found while reading

- **A place with no drive reads an empty Boom on a joined host.** A
  place launched without naming a drive gets `local`, and flume gives
  its agent `BOOM_DRIVE=local` (Boom: `a-places-drive-is-the-one-its-launch-names`).
  This talk's own place runs that way on a host attached to a drive:
  its agent found no Boom history until it named the drive by hand.
  After a join moves Boom's history, every agent launched without a
  drive works as if Boom held nothing.
- millpond starts flume's work with no drive named
  (millpond `crates/millpond/src/send.rs:48-67`), so on a joined host the
  work millpond sends goes to `local` and does not show in the cloud.
- `boom verify --help` says it checks "the log's whole chain"; the code
  checks a hash tree (boom `crates/boom/src/cli.rs:573`).

## Claims for Boom

Drafts, for the design agent to propose once the person rules.

- **Decision, amending** `a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign`.
  When a host joins, Boom's, timber's, Rollway's and millpond's
  histories for `local` move whole into one new drive that holds no
  entry of them, and flume's, sluice's and headwater's stay under
  `local`.
- **Decision.** A joined host's own list of keys stops at the join, and
  the cloud keeps it whole beside the account's list. The join entry
  names its last head, and an act signed before the join is checked
  against it.
- **Rule.** A history moves only whole, and only into a drive that
  holds no entry of it. No code converts one history into another or
  merges two.
