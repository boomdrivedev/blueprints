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
| A drive follows another drive's releases, and a private repository's only inside one account | decided, accepted | Boom: `how-a-drive-follows-another-drives-releases`, `a-follow-reads-releases-and-nothing-else-of-the-drive` |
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

- **In a job** (built). A drive's publish job names its drive and its
  registry by the repository's variables, `TIMBER_DRIVE` and
  `TIMBER_REGISTRY`. The registry becomes
  `registry.timber.dev/acme/shop`.
- **On a host that holds more than one drive** (proposed). timber binds
  the registry of each checkout's drive, as it binds the drive's records
  now, by `--drive`, else `TIMBER_DRIVE` (built). The host's `[store]`
  in `~/.config/timber/config.toml` names one registry for the whole
  host today, and stays the store of a drive kept on one machine.
- **The drive's registry** (proposed). The cloud keeps it in the drive's
  settings: `registry.timber.dev/<account>/<drive>` by default, or any
  standard registry the drive names.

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
- **Storage.** Every R2 key starts with the account and the drive. No
  file is shared between drives, and a copy from another repository
  works only inside one drive.
- **Counting.** Each file put or deleted changes its drive's count of
  bytes, kept in the Account object beside the plan. The account's bill
  adds its drives. Signed records are not counted.
- **Clean-up.** Runs for one drive at a time, and never removes a tag, a
  package's name or a signed record. serverless-registry's "untagged"
  clean-up would remove those, so it is never run.

## 4. Each drive's own key

Decided by the person: the cloud makes the key. One key for each drive,
so that each drive's bytes are apart from every other drive's
(proposed). R2 encrypts every object with a key the caller gives, from a
Worker as well as from the S3 API (Cloudflare: "Server-Side Encryption
with Customer-Provided Keys", read 2026-12-14). Cloudflare keeps no copy
of the key.

```mermaid
flowchart LR
  M["stage's key<br/>(1Password)"] -->|unlocks| K["shop's key<br/>(acme's ledger)"]
  K -->|every read and write| R[("R2: acme/shop/…")]
```

- The registry checks a file's digest before it writes, since the
  protocol names a file by the digest of its plain bytes.
- Every read takes the key, so every download passes through the
  Worker. A download costs one Worker request and no R2 egress.
- The cloud makes a drive's key when the drive first uses the registry,
  and locks it with the stage's key.
- Deleting a drive's key makes all of its bytes unreadable at once.
  Closing an account deletes each of its drives' keys.
- A buyer's own key, from their own key service, can come later in
  place of the cloud's.

## 5. Instances

More than one instance means an install off the hosted cloud, in a
customer's own environment (section 8). The hosted cloud runs one
registry for each stage, in that stage's own Cloudflare account, as the
cloud does now: `registry.timber.dev` for production, and
`registry.codecorral.dev` for staging (proposed), beside
`staging.codecorral.dev`. One Worker answers everywhere, so no copy
near users takes any work.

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

The family's drives publish to production, under an account of
Boomdrive's own, like any customer (decided by the person). Each
drive has its own registry under it, `registry.timber.dev/boomdrive/<drive>`. Their public repositories serve each tool's
install. No drive keeps a package on GitHub's registry, so nothing is
copied. The move is the address in each drive's publish job,
`TIMBER_REGISTRY`, set to `registry.timber.dev/boomdrive/<drive>`:
`registry.timber.dev/boomdrive/boomdrive` for the boomdrive drive. The 52 packages that timber's
tests left under boomdrivedev can be deleted.

## 8. An install off Cloudflare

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

- **timber names no registry.** Each drive names its own;
  `registry.timber.dev/<account>/<drive>` is the hosted cloud's default.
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

<!-- vale Blueprints.Hedges = YES -->

## In Boom

The person approved this page in Crit on 2026-12-14. The talk proposed
two narratives and the claims that each includes, for the person to
accept.

- `how-boomdrive-runs-its-own-registry-on-cloudflare@b508c840ea03`, for
  boomdrive-cloud, with
  `boomdrive-runs-its-own-registry-on-cloudflare@8ee81e6a619f`,
  `the-cloud-registry-speaks-only-the-registry-protocol@a25c286d4d29`,
  `each-drive-has-a-registry-of-its-own@3e0a90f57fe3`,
  `a-registry-path-keeps-its-account-and-drive-names@084ba76feece`,
  `a-host-signs-in-to-the-registry-with-its-key-and-a-job-with-githubs-token@9eb29a4551c0`,
  `the-registry-answers-a-private-repository-only-under-a-token-that-names-it@3301becd7424`,
  `an-owner-can-mark-a-repository-public-on-the-registry@e1071517b333`,
  `the-cloud-makes-each-drives-key-for-its-packages@0bd8418b5900`,
  `every-byte-the-registry-writes-to-r2-is-under-its-drives-key@33246d2db583`,
  `files-go-to-r2-by-presigned-url-and-logs-stay-on-the-host@3f89c973774e`,
  `only-the-registrys-worker-reads-its-bucket@f87814d1ecb2`,
  `the-registry-counts-each-drives-bytes-at-each-put-and-delete@529386a61301`
  and `the-registrys-clean-up-removes-only-blobs-that-no-manifest-names@b1e103e90364`.
- `how-timber-reaches-the-clouds-registry@cf021100c9d3`, for timber,
  with `timber-binds-the-registry-of-the-checkouts-drive@b2db7f0175fa`,
  `docker-credential-timber-signs-in-to-the-clouds-registry@da1acf6367b7`
  and `timber-sends-a-file-over-64-mib-to-a-registry-in-parts@ad3807fcd735`.
