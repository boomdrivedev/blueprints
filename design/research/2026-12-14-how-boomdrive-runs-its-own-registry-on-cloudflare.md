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

This is the question still open. Two designs:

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

**Recommendation: A.** timber already speaks each package manager's
protocol on the host, and the rules accepted for it place the check
there. A buyer who wants plain `npm install` with no timber is a later
case: it would take a new decision on the lockfile's address, and a
cloud service that reads only.

## 3. One registry, many accounts

Each account's packages sit under its own name:

```
registry.timber.dev/<account>/<owner>/<name>/…
```

So a repository's timber settings read
`[store] registry = "registry.timber.dev/acme"`, and the path that
timber already writes under that is unchanged.

```mermaid
sequenceDiagram
  participant T as timber
  participant R as registry
  participant A as app.timber.dev
  participant L as acme's ledger
  T->>R: push acme/boomdrivedev/crew
  R-->>T: 401 · sign in at A
  T->>A: the host's key
  A->>L: grant for crew?
  L-->>A: pull, push
  A-->>T: token: acme/boomdrivedev/crew · pull, push · 5 min
  T->>R: push, with token
  R->>R: token's name = path's name?
```

Proposed, each a change to the copy of serverless-registry:

- **Sign-in.** The registry asks for a standard token. The cloud's
  Worker makes it from the account's ledger, naming one repository and
  its actions, and signs it. The registry checks the signature and that
  the token's name matches the request's path. A GitHub Actions job can
  sign in with GitHub's own token for its repository, where the
  repository is the account's.
- **Storage.** Every R2 key starts with the account's id. No file is
  shared between accounts, and a copy from another repository works
  only inside one account.
- **Counting.** Each file put or deleted changes the account's count of
  bytes, kept in the account's own Durable Object. Signed records are
  not counted.
- **Clean-up.** Runs for one account at a time, and never removes a
  tag, a package's name or a signed record. serverless-registry's
  "untagged" clean-up would remove those, so it is never run.

## 4. Each account's own key

R2 encrypts every object with a key the caller gives, from a Worker as
well as from the S3 API (Cloudflare: "Server-Side Encryption with
Customer-Provided Keys", read 2026-12-14). Cloudflare keeps no copy of
the key.

```mermaid
flowchart LR
  M["stage's key<br/>(1Password)"] -->|unlocks| K["acme's key<br/>(acme's ledger)"]
  K -->|every read and write| R[("R2: acme/…")]
```

- The registry checks a file's digest before it writes, since the
  protocol names a file by the digest of its plain bytes.
- Every read takes the key, so every download passes through the
  Worker. A download costs one Worker request and no R2 egress.
- Deleting an account's key makes all of its bytes unreadable at once.
- A buyer who brings their own key gives it in place of the cloud's.

## 5. Instances

Still to ask: what "multi-instance" covers. Three readings:

| Reading | What it takes |
|---|---|
| One registry for each stage | built pattern: staging and production each have their own Cloudflare account and Worker |
| A registry of its own for one buyer | its own Worker and R2 bucket, in Boomdrive's account or the buyer's; R2 can hold a bucket inside the EU |
| Copies near each user | Workers and R2 do this with no work: one Worker answers everywhere |

## 6. What Cloudflare bills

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
| Containers (for zot) | $0.0000025 a GiB-second of memory and $0.000020 a vCPU-second past what is included; $0.025 a GB out past 1 TB a month, writes to R2 included |

A Worker on a Free or Pro zone takes a request body of at most 100 MB.
timber sends each file in one request, so timber must send large files
in parts before any file passes 100 MB. The family's files today are a
few kilobytes.

## 7. Moving the drives from GitHub's registry

No drive keeps a package on GitHub's registry, so nothing is copied.
The move is the address in each drive's publish job, `TIMBER_REGISTRY`,
set to `registry.timber.dev/<account>`. The 52 packages that timber's
tests left under boomdrivedev can be deleted.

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

<!-- vale Blueprints.Hedges = YES -->

## Still open

- Does the cloud speak only the registry protocol, or each package
  manager's protocol too? The researcher recommends the registry
  protocol only.
- What does "multi-instance" cover?
