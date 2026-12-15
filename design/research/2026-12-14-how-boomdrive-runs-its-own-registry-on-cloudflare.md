# How Boomdrive runs its own registry on Cloudflare

A research talk, 2026-12-14, held with the person by the design agent's
researcher. It answers which registry Boomdrive runs on Cloudflare and
how timber reaches it. It also answers how the registry keeps each
account apart, what Cloudflare bills for it, and how the family's
drives move to it from GitHub's registry.

## What this designs

On 2026-12-13 the person ruled: "I think it's become obvious that we
need to run our own registry on Cloudflare, as directly as possible, to
get the best pricing." The design agent's first draft named Workers and
R2, and was withdrawn so that this talk could weigh the options first.

A registry here is the server that holds a drive's packages and the
signed records attached to each one. timber writes to it and reads from
it with the standard registry protocol of the Open Container Initiative
(OCI). On a host, timber serves those packages to npm, Cargo and Docker
in each one's own protocol.

## Where things stand

Read in Boom, on GitHub's main of timber (c8a1526) and boomdrive-cloud
(582b6eb), in each project's own code, and in Cloudflare's
documentation, on 2026-12-14.

| What | State | Where it was read |
|---|---|---|
| The registry is the owner's; hosted timber's registry counts as one; each signed record is attached to its package | decided, accepted | Boom: `the-registry-is-always-the-owners` |
| timber writes every package and signed record by its digest, and lists what is attached to a package with the protocol's list for it, or a named tag where a registry has none | built | timber `crates/timber/src/profiles/store/registry/mod.rs` |
| timber sends each file in one request | built | the same file, `upload()` |
| timber signs in with the host's Docker login, and asks for pull and push, or pull and delete | built | timber `crates/timber/src/profiles/store/registry/client.rs` |
| timber's tests run against zot, with the list of attached records, and against the reference registry, without it | built | timber `crates/timber/tests/end_to_end/registry/mod.rs` |
| One timber process on each host serves npm, Cargo and images at `127.0.0.1:7420`, with the repository in the path | decided, accepted; built | Boom: `one-serving-process-answers-a-host`; timber `crates/timber/src/commands/serve/` |
| The address a lockfile records names no host and no owner's store | decided, accepted | Boom: `an-address-a-client-records-names-no-host-and-no-owner` |
| A host serves only the versions whose signed records satisfy the consuming repository's rules | decided, accepted | Boom: `a-layout-holds-only-versions-its-policy-satisfies` |
| Pro and above get the hosted registry and its copy of public packages; bytes past a plan's allowance are metered; signed records and downloads never are | decided, accepted | Boom: `timbers-free-plan-hosts-no-packages`, `timber-reads-public-packages-through-a-pull-through-cache` |
| Each account's keys and grants live in one Durable Object, its ledger | decided, accepted | Boom: `timbers-ledger-is-one-object-for-each-account` |
| The cloud is one Worker for each stage, with two R2 buckets, made by Alchemy; production answers at app.boomdrive.dev and app.timber.dev | built | boomdrive-cloud `workers/control-plane/alchemy.run.ts`, `stages.ts` |
| No drive keeps a package on GitHub's registry: all 52 packages of boomdrivedev are left by timber's test runs, and the publish jobs run with no registry set | found, 2026-12-14 | GitHub's package list for boomdrivedev; boomdrive run 49181693378 |
| A host's timber settings name one registry for the whole host, any host and path, and timber writes each repository under it | built | timber `[store] registry = "<host>/<root>"` in `~/.config/timber/config.toml`; `crates/timber/src/profiles/store/mod.rs`, `crates/timber/src/bindings/mod.rs` |
| timber keeps each drive's records in that drive's own store, by `--drive`, else `TIMBER_DRIVE` | built | timber `crates/timber/src/lib.rs`, `crates/timber/src/bindings/mod.rs` |
| A drive's publish job names its drive and its registry by the repository's variables `TIMBER_DRIVE` and `TIMBER_REGISTRY` | built | boomdrive `.github/workflows/publish.yml` |
| A person or a machine reaches a drive only through a grant | decided, accepted | Boom: `a-member-reaches-a-drive-only-through-a-grant` |
| A drive follows another drive's releases, and a private repository's only inside one account | decided, accepted | Boom: `how-a-drive-follows-another-drives-releases`, `a-follow-reads-releases-and-nothing-else-of-the-drive`, `who-may-follow-a-repository-is-set-by-its-visibility` |
| A drive's Access page gives a team or a person a role, by an owner's signed entry in the ledger | decided, accepted | Boom: `a-drives-access-page-lists-its-teams-and-people-side-by-side`, `the-ledger-holds-each-grant-and-workos-keeps-a-copy` |
| Every role carries `boomdrive.read`; no role carries timber's permissions, which a host's set and a CI job's set hold | built; decided, accepted | boomdrive-cloud `workers/control-plane/src/permissions/definition.ts`, `src/timber-store/permissions.ts`; Boom: `timbers-permissions-are-a-hosts-alone` |
| Each store of a drive is one Durable Object, and no object holds two drives | decided, accepted | Boom: `each-store-of-a-drive-is-one-durable-object` |
| The Account object keeps the plan; a plan hides and meters and never authorizes; no public repository holds a price | decided, accepted | Boom: `hold-plans-as-one-definition-the-account-enforces-and-keep-pricing-off-public-repositories`, `a-plan-hides-and-meters-and-never-authorizes`, `no-public-repository-holds-a-price` |
| serverless-registry keeps an upload's state as an object in R2, and lists R2 for its clean-up | built, upstream | serverless-registry a73605d `src/registry/r2.ts`, `src/registry/garbage-collector.ts` |
| The control plane runs on Cloudflare alone, and the open tools are what a customer runs themselves | decided, accepted | Boom: `the-control-plane-runs-on-cloudflare-alone` |
| The Enterprise plan plans for an install in a customer's own environment | decided by the person, 2026-12-14; what it covers is for a talk of its own | relayed by the design agent, 2026-12-14 |

## 1. The options

Five registries were read. Two come from Cloudflare.

| | Cloudflare's serverless-registry | Cloudflare's registry for Containers | zot in a Cloudflare container | vojtechmares/registry |
|---|---|---|---|---|
| What it is | A registry in one Worker, keeping everything in R2 | The registry Cloudflare keeps for the images its Containers run | A maintained registry program, run in Cloudflare's Containers with R2 behind it | A registry in a Worker, with R2, D1 and Durable Objects |
| Lists what is attached to a package | yes, since 2026-05-10 | not written in its docs | yes; timber's tests use it now | yes |
| Files in parts | yes | for images | yes | yes |
| Sign-in | one login for the whole registry | Cloudflare's 15-minute logins, for the whole Cloudflare account | standard tokens that can name one repository | tokens pinned to one project |
| License | Apache-2.0 | a service | Apache-2.0 | none |
| Upkeep | Boomdrive's own copy | does not fit | a released program to pin and upgrade | cannot be used |

Read at: `cloudflare/serverless-registry` a73605d (2026-08-17),
`project-zot/zot` v2.1.24 (2026-12-06), `vojtechmares/registry` d70f2ca
(2026-07-14, 30 commits, one author, one star), and Cloudflare's
Containers image management page, 2026-12-14.

The person chose serverless-registry (2026-12-14). The project with D1
that an earlier agent described matches vojtechmares/registry word for
word. Its README names serverless-registry as its model. It has no license,
so Boomdrive cannot take its code. Its design is still worth reading:
tokens pinned to one project, a count of what refers to each file, and
a nightly clean-up.

Chainguard runs its own registry on R2, and keeps a free registry for
tests at `tmp.cgruser.dev`. No code of it is published.

## 2. Which protocols the cloud speaks

The person chose A (2026-12-14). The two designs weighed:

**A. The cloud speaks only the registry protocol.** timber on each host
speaks npm, Cargo and Docker, as it does now.

```mermaid
flowchart LR
  C["npm · cargo · docker"] -->|own protocol| T["timber<br/>on the host"]
  T -->|OCI| R[("registry.timber.dev")]
```

**B. The cloud speaks each package manager's protocol too.** npm reads
the cloud directly.

```mermaid
flowchart LR
  C["npm · cargo · docker"] -->|own protocol| W["registry.timber.dev<br/>/acme/npm …"]
  W --> R[("R2")]
```

| | A. Registry protocol only | B. Each protocol in the cloud |
|---|---|---|
| Built now | yes: timber serves npm, Cargo and images on the host | no |
| A lockfile records | `127.0.0.1:7420/<owner>/<name>/npm`, the same on every host | `registry.timber.dev/acme/…`, one account's address |
| The consuming repository's rules | checked by timber on the host, once | checked again in the cloud, by a second copy of the check |
| Who installs with no timber | no one | anyone with npm or Cargo |
| What Boomdrive keeps in the cloud | one protocol | one for each package manager, each with its own sign-in and quirks |
| Accepted rules it breaks | none | `an-address-a-client-records-names-no-host-and-no-owner` |

timber already speaks each package manager's protocol on the host, and
the rules accepted for it place the check there. A buyer who wants
plain `npm install` with no timber is a later case: it would take a new
decision on the lockfile's address, and a cloud service that reads
only.

## 3. A registry for each drive

An account holds many drives, and each drive has a registry of its own,
with its own grants, its own key and its own count (proposed). The
person asked for more than one registry in an account, in Crit:

> One thing this makes me realize is that a big organization with an
> account would be forced to share everything in one registry. We
> either need to have them create multiple accounts or be able to
> manage multiple registries

A drive is already what a person or a machine gets a grant on
(`a-member-reaches-a-drive-only-through-a-grant`, decided). So a big
organization makes a drive for each team. Each team's packages are kept
apart, under one account, one bill and one sign-in for its people.

The ledger stays one object for the account
(`timbers-ledger-is-one-object-for-each-account`, decided), and holds
every drive's grants and keys. Two things go to each drive. Its bytes
have a prefix of their own in R2, under the drive's own key. And the
cloud checks who may pull and push against the drive's grants. One
team uses another's private releases by a follow, which reads releases
and nothing else (`how-a-drive-follows-another-drives-releases`,
decided).

```mermaid
flowchart LR
  subgraph acme["account acme: one bill, one sign-in"]
    S["shop<br/>its key, its grants"]
    P["platform<br/>its key, its grants"]
    D["data<br/>its key, its grants"]
  end
  P -->|"a follow: releases only"| S
```

Three ways weighed:

| | Many accounts | A registry for each drive | Registries apart from drives |
|---|---|---|---|
| One bill and one sign-in for the company's people | no: one for each account | yes | yes |
| One team uses another team's private releases | no: a private follow stays inside one account (decided) | yes, by a follow | yes, by a grant on the registry |
| Who reaches the packages | the account's members | the drive's grants, as now | a second list of grants beside the drive's |
| New things to keep | none | none | registries, kept in step with the drives |

The recommendation is a registry for each drive. The path names the
account, then the drive. Each name is fixed once the registry holds a
package: the account's decided by the person, the drive's proposed.

```
registry.timber.dev/<account>/<drive>/<owner>/<name>/…
```

How timber reaches a drive's registry:

- **In a job.** A drive's publish job names its drive and its registry
  by the repository's variables, `TIMBER_DRIVE` and `TIMBER_REGISTRY`
  (built). The job names its drive alone, and its sign-in gives back the
  drive's registry (proposed, section 7).
- **On a host that holds more than one drive** (proposed). timber binds
  the registry of each checkout's drive, as it binds the drive's records
  now, by `--drive`, else `TIMBER_DRIVE` (built). The host's `[store]`
  in `~/.config/timber/config.toml` names one registry for the whole
  host today. It becomes the root under which each drive kept on the
  host alone has its own registry.
- **The drive's registry** (proposed). The cloud gives each drive one
  registry, and no setting names a hosted drive's (section 7).

The registry is its own Worker in boomdrive-cloud's Alchemy program,
with an R2 bucket of its own in each stage. Its code is serverless-
registry's at a73605d, copied in with its license notice (decided by the
person). serverless-registry is a Worker, with no library to import. One
wrapper gives the copy a drive's view of the bucket, so that every R2
call takes the drive's prefix and its key:

```
boomdrive-cloud/
  workers/control-plane/    app.timber.dev, signs the registry's tokens
  workers/registry/         registry.timber.dev
    NOTICE                  serverless-registry a73605d, Apache-2.0
    src/drive-bucket.ts     each R2 call: the drive's prefix and key
    src/drive-registry.ts   the object for each drive: tables, key, count
    src/auth.ts             checks the cloud's token against the path
```

```mermaid
sequenceDiagram
  participant T as timber
  participant R as registry
  participant A as app.timber.dev
  participant L as acme's ledger
  T->>R: push acme/shop/acme-inc/checkout
  R-->>T: 401 · sign in at A
  T->>A: the host's computer key
  A->>L: machine in shop? grant for checkout?
  L-->>A: pull, push
  A-->>T: token: acme/shop/acme-inc/checkout · pull, push · 5 min
  T->>R: push, with token
  R->>R: token's name = path's name?
```

Each a change to the copy of serverless-registry:

- **Sign-in** (decided by the person). A host signs in with the
  computer key that the drive's grants name. A GitHub Actions job signs
  in with GitHub's own token for its repository, where the repository is
  the drive's. The cloud's Worker checks the grant in the account's
  ledger and signs a token for five minutes, naming one repository and
  its actions. The registry checks the signature, and that the token's
  name matches the request's path. No secret is copied to a host or a
  job.
- **Public repositories** (decided by the person). An owner can mark a
  repository public: anyone downloads its packages with no sign-in, and
  only a grant uploads. The family's own tools ship `install.sh` and
  `versions.json` this way. Each download costs one Worker request and
  is never metered.
- **Storage.** Every R2 key starts with the drive's id, never its name,
  so a later drive of the same name never reads it. No file is shared
  between drives, and a copy from another repository works only inside
  one drive.
- **The drive's object** (section 4) keeps the uploads, the manifests,
  the tags and the count, and runs the clean-up.

## 4. Each drive's registry object

The person asked, on 2026-12-14: "Would the design be improved if we
fronted with durable objects?" It would, with one object for each
drive's registry, beside the Worker (proposed). The Worker still carries
every byte to R2. The object keeps what the registry knows about the
bytes.

```mermaid
flowchart LR
  C["a host · a job · anyone"] --> W["registry.timber.dev<br/>Worker"]
  W -->|"uploads, manifests, tags"| O["shop's object"]
  W -->|"bytes, under shop's key"| R[("R2: 7c2e9a…/")]
  O -->|"shop's key, once at wake"| L[("acme's ledger")]
  O -->|"bytes held, each hour"| A["acme's Account"]
```

Without an object, the registry has three faults. serverless-registry
keeps an upload's state as an object in R2, and finds what to clean up
by listing R2, at $4.50 for each million lists. A count at each put
counts a file twice when a second tag pushes it again. And a file comes
before the manifest that says what it is, so a count at the put cannot
leave out a signed record's files. The first design also read the
ledger for the key of each request, and wrote the Account for each
count, so every drive of a big account waited on the same two objects.

What shop's object keeps, in its own SQLite:

```text
blobs         digest · size · held since · named by a package?
manifests     digest · repository · type · subject · tags
uploads       id · repository · R2's upload · parts · started
repositories  name · public?
in memory     shop's key, unlocked
```

Which requests reach it:

| Request | The object's part |
|---|---|
| Download by digest | none: the token carries shop's key, locked |
| Download by tag | gives the tag's digest |
| Upload a file | records its start and its end; the parts go to R2 alone |
| Put a manifest | records it, and marks each file that it names |
| List tags or referrers | answers from its tables |
| Clean-up | its one alarm, in batches |

| | The Worker alone | An object for each drive, beside the Worker (recommended) | An object in front of the bytes |
|---|---|---|---|
| A file pushed again counts once | no | yes, by its digest | yes |
| A signed record's files count nothing | no | yes | yes |
| No request waits on one object for the whole account | no | yes | yes |
| Clean-up and referrers | by listing R2 | from its tables | from its tables |
| Where the bytes go | the nearest Worker to R2 | the nearest Worker to R2 | through the one place the object runs, with its time billed |
| Requests a second for one drive | no limit of its own | about 1,000 for uploads and tags; downloads by digest skip it | about 1,000 for everything |

Cloudflare's published prices for Durable Objects on Workers Paid are in
section 11 (read 2026-12-14). Requests cost $0.15 for each million past
1 million a month, and rows written $1.00 for each million past 50
million. One object
holds 10 GB at most. One object takes about 1,000 requests a second,
and fewer for calls that write.

An object for each drive follows `each-store-of-a-drive-is-one-durable-object`
(decided): no object holds two drives. It is not a store, and no host
syncs it.

- **The key.** app.timber.dev puts shop's key, locked by the stage's
  key, in each token that it signs for shop. The Worker unlocks it for
  the one request and keeps nothing past it, as
  `nothing-of-an-account-outlives-its-request-in-module-scope` (decided)
  requires. So a download by digest calls no object. A public download
  has no token, so it takes the key from shop's object, which unlocks it
  from the ledger when it wakes and holds it while it is awake.
- **Clean-up.** Each drive's object, by its alarm, once a day. It
  removes a file older than one day that no manifest of the drive
  names, and an upload not finished in a day. It never removes a tag, a
  package's name or a signed record
  (`a-registry-lifecycle-rule-never-expires-an-accepted-versions-attestations`).
  serverless-registry's "untagged" clean-up would remove those, so it
  never runs.

How the object stays inside Cloudflare's limits, read 2026-12-14
(proposed):

| Cloudflare's limit | What the object does |
|---|---|
| About 1,000 requests a second for one object, and fewer when each request writes | One call for an upload's start, one for its end, one for each manifest or tag. Parts and downloads by digest skip it. |
| One alarm at a time for each object | One alarm, set for whichever comes first: the hourly report or the daily clean-up. It sends a report only when the count changed. |
| An alarm runs 15 minutes at most | Clean-up removes files in batches, and sets its alarm again until it is done. |
| An object is billed while it waits on a call, and not while it hibernates | It keeps no timer, so it hibernates when idle. It loses the key when it hibernates, and reads the key from the ledger again when it wakes. |
| R2 takes one write a second to the same key, and answers 429 past it | Tags live in the object's tables, not in R2. A second upload of a file the drive already holds ends with no write. |
| 10 GB in one object, and 8 MB in one row | Its tables hold digests, sizes and names. Manifests stay in R2. |

An estimate on Cloudflare's prices for 1,000 busy drives: about 80
million object requests and 60 million rows written a month, which
costs about $25 a month. The same drives' R2 storage costs far more.
The allowances that Workers Paid includes are shared across the whole
stage's Cloudflare account, not given to each customer.

## 5. Who reaches a drive's registry

The person, 2026-12-14: "I think we also need to define team and
individual member access to registries." The registry keeps no list of
its own. A drive's Access page gives a team or a person a role
(`a-drives-access-page-lists-its-teams-and-people-side-by-side`,
decided), and the token service reads that grant from the ledger.
Uploading is a machine's: no person's role carries it, as no role
carries `timber.publish` (`timbers-permissions-are-a-hosts-alone`,
decided). A person who wants a new version lands it, and the publish
job uploads it.

| Who | Signs in with | Downloads | Uploads |
|---|---|---|---|
| A team on shop's Access page | each member's own sign-in | yes, with any role | no |
| A person on shop's Access page | their own sign-in | yes, with any role | no |
| A host that serves shop | its computer key | yes | yes |
| Main's publish job of a repository of shop | GitHub's token | yes | yes |
| Another CI job of a repository of shop | GitHub's token | yes | no |
| A host or job of a drive that follows | its computer key, or GitHub's token | the followed repositories alone | no |
| Anyone | nothing | a public repository alone | no |

A team's member reaches what the team's role carries while they are on
the team, and a person can hold a role of their own beside it
(`a-member-reaches-a-drive-only-through-a-grant`, decided). The token
names one permission for each action (proposed):

```text
boomdrive.read     download · every role carries it
registry.push      upload · a host's set and the publish job's; no role
registry.public    mark a repository public · owner
registry.delete    delete a version · owner
```

On a person's own machine, the credential helper signs with the
person's own key, by ssh-agent: the key that the account's ledger holds
for them. No sign-in is kept on disk (`timber-keeps-no-credential`,
decided). It downloads only (proposed):

```console
$ docker pull registry.timber.dev/acme/shop/acme-inc/checkout:1.4.2
```

## 6. Sharing between drives

The person, 2026-12-14: "as well as registry sharing between drives."
Drives share packages by a follow, never by sharing a registry. The
repository's visibility sets who may follow
(`who-may-follow-a-repository-is-set-by-its-visibility`, decided). A
follow lets the following drive's hosts and jobs download the followed
repositories from the publisher's registry (proposed). The bytes stay
once, under the publisher's key, on the publisher's count.

```mermaid
flowchart LR
  H["a host of shop"] -->|"download · a follow's token"| U["acme/platform/acme-inc/ui-kit"]
  H -.->|"refused: not followed"| B["acme/platform/acme-inc/billing"]
```

| The followed repository | Who downloads it | Who uploads |
|---|---|---|
| private | the hosts and jobs of each drive that the publisher names under "Who can follow", in the same account (decided) | the publisher's own hosts and publish job alone |
| public | the hosts and jobs of any drive, of any account (decided) | the publisher's own hosts and publish job alone |

A follow removed stops at the next token, in 5 minutes at most. This
adds the followed repositories' packages to what a follow reads. So it
changes `a-follow-reads-releases-and-nothing-else-of-the-drive`
(decided), whose words name timber's store alone.

## 7. One drive, one registry

The person, 2026-12-14: "It's not clear how we keep a one-to-one
relationship between drives and registries." A registry is not a thing
of its own: no one makes, names or moves one (proposed). A drive's
start makes its registry, and its retirement ends it. Each part is
named by the drive's id.

```mermaid
flowchart LR
  S["shop starts"] --> O["shop's object"] & P["prefix 7c2e9a…/"] & K["shop's key"]
  X["shop retires"] --> D["key deleted:<br/>bytes unreadable"] --> E["prefix emptied,<br/>object deleted"]
  N["a new drive named shop"] --> I["new id 91ad…:<br/>new object, prefix, key"]
```

| A drive on | Its registry | Kept one to one by |
|---|---|---|
| timber's pro plan and above | `registry.timber.dev/acme/shop` | the cloud makes it with the drive |
| timber's free plan | the owner's own, such as `ghcr.io/acme-inc/shop` | the cloud refuses a registry that another drive's is, holds or lies under |
| a host alone | `<[store] root>/<drive>` | the drive's name under the host file's root |

- The token service gives a scope under `acme/shop/` only from shop's
  grants, hosts, repositories and follows.
- No setting names a hosted drive's registry. timber takes it from the
  drive, and a job from its sign-in, so `TIMBER_REGISTRY` goes.
- No registry holds two drives, and no drive has two registries.
- Not offered: one registry shared by two drives, since a follow does
  that job with downloads alone. A registry moved to another drive,
  since its bytes are under its own drive's key. A drive's name changed
  once its registry holds a package.

## 8. Metering

The person, 2026-12-14: "We've got to make sure that we cover the
claims related to metering usage." Five accepted claims bind the
registry (decided). Each drive's object counts, the Account meters, and
Stripe bills (proposed). No number of Boomdrive's own is on this page
(`no-public-repository-holds-a-price`).

```mermaid
flowchart LR
  S["shop's object"] -->|"bytes held, each hour"| A["acme's Account<br/>the plan, its allowance"]
  P["platform's object"] --> A
  D["data's object"] --> A
  A -->|"each day's peak past the allowance"| M["Stripe's storage meter<br/>bills the month's average"]
```

| Accepted claim | How the registry meets it |
|---|---|
| `timbers-free-plan-hosts-no-packages` | A free account's drive gets no registry object, prefix or key, and names its own registry. Pro and above get the cloud's registry and the pull-through cache. The allowance is for each person, pooled across the account, and Stripe meters the bytes past it by the month. |
| `timber-reads-public-packages-through-a-pull-through-cache` | A public package that a host keeps through the cache counts as the drive's. The record of where it came from counts nothing. |
| `a-plan-hides-and-meters-and-never-authorizes` | Grants decide each request. Past the allowance, an upload goes on and is metered, never refused or slowed. The free plan hides the registry. |
| `hold-plans-as-one-definition-the-account-enforces-and-keep-pricing-off-public-repositories` | The Account object keeps the plan and the allowance, from the plans' one definition. The drives' objects report bytes, and the Account meters. |
| `the-program-declares-each-plans-stripe-product-features-and-prices` | The Alchemy program declares the storage meter and its price beside the seat meter. |

What counts (proposed):

- each file and manifest that a package names, once by its digest;
- a public package kept through the cache;
- the same file in two drives, once in each, since each drive holds its
  own copy under its own key.

What never counts: a download, a signed record and the files that only
signed records name, and an upload not finished.

A move to the free plan (proposed): the registry stays, and downloads go
on. An upload is refused, with its reason and an attention line.
Nothing is deleted and nothing is billed, and an owner deletes or
exports the packages.

## 9. Each drive's own key

Decided by the person: the cloud makes the key. One key for each drive,
so that each drive's bytes are apart from every other drive's
(proposed). R2 encrypts every object with a key the caller gives, from a
Worker as well as from the S3 API (Cloudflare: "Server-Side Encryption
with Customer-Provided Keys", read 2026-12-14). Cloudflare keeps no copy
of the key.

```mermaid
flowchart LR
  M["stage's key<br/>(1Password)"] -->|unlocks| K["shop's key<br/>(acme's ledger)"]
  K -->|every read and write| R[("R2: 7c2e9a…/")]
```

- The registry checks a file's digest before it writes, since the
  protocol names a file by the digest of its plain bytes.
- Every read takes the key, so every download passes through the
  Worker. A download costs one Worker request and no R2 egress.
- Each token carries shop's key, locked, and the Worker unlocks it for
  the one request (section 4).
- The cloud makes a drive's key when the drive first uses the registry,
  and locks it with the stage's key.
- Deleting a drive's key makes all of its bytes unreadable at once.
  Closing an account deletes each of its drives' keys.
- A buyer's own key, from their own key service, can come later in
  place of the cloud's.

## 10. Instances

More than one instance means an install off the hosted cloud, in a
customer's own environment (section 13). The hosted cloud runs one
registry for each stage, in that stage's own Cloudflare account, as the
cloud does now: `registry.timber.dev` for production, and
`registry.codecorral.dev` for staging (proposed), beside
`staging.codecorral.dev`. One Worker answers everywhere, so no copy
near users takes any work.

## 11. What Cloudflare bills

Cloudflare's published prices, read 2026-12-14.

| Item | Price |
|---|---|
| Workers Paid | $5 a month, with 10 million requests and 30 million CPU ms; then $0.30 a million requests and $0.02 a million CPU ms |
| R2 Standard storage | $0.015 a GB-month now; $0.0185 from 2027-01-01 |
| R2 writes and lists (Class A) | $4.50 a million |
| R2 reads (Class B) | $0.36 a million |
| R2 egress and deletes | free |
| R2 free each month | 10 GB-month, 1 million writes, 10 million reads |
| Extra R2 buckets | free up to 100,000; $0.10 a month each after that |
| Durable Object requests | 1 million a month included; then $0.15 a million |
| Durable Object time | 400,000 GB-seconds included; then $12.50 a million GB-seconds |
| Durable Object rows written | 50 million included; then $1.00 a million |
| Durable Object storage | 5 GB-month included; then $0.20 a GB-month |
| Containers (for zot) | $0.0000025 a GiB-second of memory and $0.000020 a vCPU-second past what is included; $0.025 a GB out past 1 TB a month, writes to R2 included |

A Worker on a Free or Pro zone takes a request body of at most 100 MB.
timber sends each file in one request, so timber must send large files
in parts before any file passes 100 MB. The family's files today are a
few kilobytes.

## 12. Moving the drives from GitHub's registry

The family's drives publish to production, under an account of
Boomdrive's own, like any customer (decided by the person). Each drive
has its own registry under it, `registry.timber.dev/boomdrive/<drive>`.
Their public repositories serve each tool's install. No drive keeps a
package on GitHub's registry, so nothing is copied. Each drive's
publish job loses `TIMBER_REGISTRY`, and its sign-in gives back
`registry.timber.dev/boomdrive/<drive>`:
`registry.timber.dev/boomdrive/boomdrive` for the boomdrive drive. The
52 packages that timber's tests left under boomdrivedev can be deleted.

## 13. An install off Cloudflare

The Enterprise plan plans for an install in a customer's own
environment. A talk of its own settles what that install holds. This
design keeps its way open: the hosted registry is the default of the
hosted cloud, and never the only registry a drive can use.

```mermaid
flowchart LR
  T["timber"] -->|OCI| H[("registry.timber.dev<br/>hosted")]
  T -->|OCI| C[("the customer's registry<br/>zot · Harbor · ECR · …")]
```

timber reaches each registry the same way, by the address its drive
names, or its host's settings for a drive kept on one machine. That holds now with GitHub's registry and ECR.

What each option costs an install that runs off Cloudflare:

| Option | Off Cloudflare |
|---|---|
| Cloudflare's serverless-registry | Does not run there: it is written for Workers and R2. The install runs another standard registry, and timber reaches it with no change. Boomdrive's additions (the drive's path, its key, its byte count) stay in the hosted copy. |
| Cloudflare's registry for Containers | Nothing goes off Cloudflare. |
| zot | The same program runs there, on disk or on any S3 store. Lowest cost off Cloudflare. |
| vojtechmares/registry | Cannot be used anywhere. |
| Design A of section 2: the registry protocol only | The install needs only a standard registry. |
| Design B of section 2: each protocol in the cloud | The install needs Boomdrive's own server for each package manager too. |

So the recommendation holds, and the install off Cloudflare makes A of
section 2 stronger. Four rules keep the way open (proposed):

- **timber names no registry.** Each drive has one: the hosted cloud's
  `registry.timber.dev/<account>/<drive>`, or a standard registry that
  the drive names on the free plan or an install (section 7).
- **timber needs only the standard protocol.** The hosted registry
  speaks it and its standard token sign-in, and anything more stays
  inside the registry, where timber never depends on it.
- **The cloud reads packages through the protocol.** No other part of
  the cloud reads the registry's R2 bucket, so each view works against
  a customer's registry too.
- **The token service follows the standard exchange.** zot and the
  reference registry each take tokens from a service outside them
  (zot `pkg/api/bearer.go`; the reference registry's `auth.token`), so
  the same service can sign in to a customer's registry. Harbor and ECR
  keep their own sign-in, which timber reads from the host's Docker
  login.

An install of the control plane itself in a customer's environment
meets an accepted rule: `the-control-plane-runs-on-cloudflare-alone`.
That is for the talk on what the install holds. The person is not
worried that a registry built on Cloudflare stands in its way, since
the code Cloudflare runs is coming to other clouds:

- **celld** (Apache-2.0, `denoland/celld`) runs Workers, Durable
  Objects, D1 and R2 on a customer's own machines, from the same
  Wrangler settings, with an object store holding every byte. Cloudflare
  bought Deno and is merging celld into workerd, its own open runtime.
  Its reports call its fit with Cloudflare partial (read 2026-12-14).
- **Rivet** runs objects like Durable Objects on AWS (the person,
  2026-12-14; not read).

So the copy of serverless-registry can follow the cloud to such an
install, if that talk takes one of them.

## What was decided

Asked of the person on 2026-12-14, in the talk.

<!-- vale Blueprints.Hedges = NO -->

| Decision | Who decided | The person's words |
|---|---|---|
| Boomdrive runs its own registry on Cloudflare, as directly as possible | the person, 2026-12-13 | "I think it's become obvious that we need to run our own registry on Cloudflare, as directly as possible, to get the best pricing." |
| The registry is Cloudflare's serverless-registry | the person | "I think it is the serverless registry that you mentioned although the agent was talking about D1 being used for metadata too" |
| The registry is part of timber's paid plans | the person | "I think the idea would be to design the registry so that it could be used as part of Timber's paid services." |
| The registry answers at registry.timber.dev | the person | "registry.timber.dev is good." |
| The registry keeps accounts apart, can run as more than one instance, and encrypts each customer's bytes with a key of their own | the person | "We just need to make sure we have the right multi-tenant, multi-instance design with customer-level encryption." |
| The Enterprise plan plans for an install in a customer's own environment, and no decision here stands in its way | the person, relayed by the design agent | "for the enterprise plan, we only thought of it as SaaS, offered with the extra of SSO. I think we need to account for on-prem in there as well. We need to be planning for it and making sure we don't make any big decisions that really interfere with us moving in the direction of an on-prem installation." |
| The hosted registry is the hosted cloud's default; timber keeps working with any standard registry a customer runs | the design agent, from the person's words above | relayed, 2026-12-14 |
| The cloud speaks only the registry protocol; timber on each host speaks npm, Cargo and Docker | the person | "I agree with A." |
| More than one instance means installs off the hosted cloud; Cloudflare's own code reaching other clouds keeps that open | the person | "I've mentioned multi-instance thinking about on-prem. I'm not worried about on-prem and Cloudflare. I believe Cloudflare is working to make their durable object pattern universal so that it can run on Amazon. There's a project called CellD. Cloudflare is the primary sponsor behind it and there's also a Rivet service out there, another one that lets you run durable objects on AWS." |
| The registry is built on Cloudflare throughout, at Cloudflare's prices, from serverless-registry | the person | "Now we want to build through and through, Cloudflare cheap, so I think the serverless registry one is the way to go." |
| A host signs in with its computer key and a GitHub Actions job with GitHub's token; the cloud gives a five-minute token for one repository | the person | chose the recommendation |
| An owner can mark a repository public, downloaded with no sign-in | the person | chose the recommendation |
| The cloud makes the key, locked by the stage's key and kept in the account's ledger; a buyer's own key can come later | the person | chose the recommendation |
| serverless-registry's code is copied into boomdrive-cloud as a Worker of its own, with its license notice | the person | asked first: "Are we importing as a library or copying the code in here?"; then chose the recommendation, once told it has no library to import |
| An account's name in the registry's path is fixed once the registry holds a package | the person | chose the recommendation |
| The family's drives publish to production, under Boomdrive's own account | the person | chose the recommendation |
| A big organization keeps more than one registry under one account | the person, in Crit | "One thing this makes me realize is that a big organization with an account would be forced to share everything in one registry. We either need to have them create multiple accounts or be able to manage multiple registries" |
| Each drive has its own registry and its own key, under its account; the drive's name in the path is fixed once it holds a package | the researcher, for the person's note above | Not taken: many accounts, since a private follow stays inside one account; registries apart from drives, a second list of grants |
| timber sends a file larger than a Worker takes in parts | the researcher | Not taken: a Business zone, which takes 200 MB and still has a limit |
| The registry's clean-up is Boomdrive's own, one drive at a time, and never removes a tag, a name or a signed record; serverless-registry's untagged clean-up never runs | the researcher, from `a-registry-lifecycle-rule-never-expires-an-accepted-versions-attestations` | Not taken: serverless-registry's own clean-up |
| Staging's registry answers at registry.codecorral.dev | the researcher, beside staging.codecorral.dev | |
| The design defines access for teams and for each person, sharing between drives, and how a drive and its registry stay one to one | the person, 2026-12-14, after the accept was offered | "I think we also need to define team and individual member access to registries, as well as registry sharing between drives. It's not clear how we keep a one-to-one relationship between drives and registries" |
| The design covers the accepted claims on metering | the person, 2026-12-14 | "Also we have other [Boom] claims that have to do with how the pricing works. We've got to make sure that we cover the claims related to metering usage" |
| One Durable Object for each drive's registry, beside the Worker: it keeps the uploads, manifests and tags, counts by digest, holds the drive's key while awake and runs the clean-up | the researcher, on the person's questions "How are the durable objects partitioned for the registry?" and "Would the design be improved if we fronted with durable objects?" | Not taken: the Worker alone, which counts a file twice and cannot leave out a signed record's files; an object in front of the bytes, which sends every byte through one place |
| Uploading is a machine's; a team or a person downloads through their role; a follow downloads the followed repositories alone | the researcher, from `timbers-permissions-are-a-hosts-alone` and `who-may-follow-a-repository-is-set-by-its-visibility` | Not taken: a role that uploads |
| A drive's id names its registry object, prefix and key; no setting names a hosted drive's registry; a drive's own registry may not overlap another drive's | the researcher | Not taken: a registry setting for each drive, which lets two drives name one registry |
| Each day's peak past the allowance goes to Stripe; a move to the free plan keeps the registry, refuses uploads and bills nothing | the researcher, from the accepted claims on metering | Not taken: a count at each put, in the Account object |
| Each token carries its drive's key, locked by the stage's key, and the Worker unlocks it for the one request; on a person's own machine the credential helper signs with the person's own key | the researcher, from `nothing-of-an-account-outlives-its-request-in-module-scope` and `timber-keeps-no-credential` | Not taken: a key kept 5 minutes in the Worker, which the first rule forbids; a sign-in kept in the system's keychain, which the second forbids |

<!-- vale Blueprints.Hedges = YES -->

## In Boom

The person approved this page's second round in Crit on 2026-12-14,
and accepted both narratives with every claim that they include, 25
versions, in Boom entry 5231 the same day.

- `how-boomdrive-runs-its-own-registry-on-cloudflare@907b3b5ef1a9`, for
  boomdrive-cloud, with
  `boomdrive-runs-its-own-registry-on-cloudflare@8ee81e6a619f`,
  `the-cloud-registry-speaks-only-the-registry-protocol@a25c286d4d29`,
  `each-drive-has-a-registry-of-its-own@a21ef21b529e`,
  `a-drive-has-one-registry-and-a-registry-one-drive@02c7fd0361b0`,
  `a-registry-path-keeps-its-account-and-drive-names@084ba76feece`,
  `each-drives-registry-is-a-durable-object-beside-the-worker@eadf564b2486`,
  `a-host-signs-in-to-the-registry-with-its-key-and-a-job-with-githubs-token@9eb29a4551c0`,
  `only-a-drives-machines-upload-to-its-registry@ffde17543ced`,
  `the-registry-answers-a-private-repository-only-under-a-token-that-names-it@3301becd7424`,
  `an-owner-can-mark-a-repository-public-on-the-registry@e1071517b333`,
  `a-follow-reads-releases-and-nothing-else-of-the-drive@5c6570462ba1`,
  `the-cloud-makes-each-drives-key-for-its-packages@fb0daeafb0dc`,
  `every-byte-the-registry-writes-to-r2-is-under-its-drives-key@089ca94a7684`,
  `each-registry-token-carries-its-drives-key-locked-by-the-stages-key@743f1af4e01e`,
  `files-go-to-r2-by-presigned-url-and-logs-stay-on-the-host@3f89c973774e`,
  `only-the-registrys-worker-reads-its-bucket@7fc4d8f79218`,
  `a-drives-registry-object-counts-each-digest-once@6ff346551559`,
  `the-account-meters-its-drives-registry-bytes-past-the-allowance@78a5ce53a9de`,
  `a-move-to-the-free-plan-keeps-the-registry-and-refuses-uploads@4a668444a7d0`
  and `the-registrys-clean-up-removes-only-blobs-that-no-manifest-names@6789f3a2e03f`.
- `how-timber-reaches-the-clouds-registry@2ba90a24dbf9`, for timber,
  with `timber-binds-the-registry-of-the-checkouts-drive@09acb4f935c3`,
  `docker-credential-timber-signs-in-to-the-clouds-registry@6f2fe340fbd2`
  and `timber-sends-a-file-over-64-mib-to-a-registry-in-parts@ad3807fcd735`.
