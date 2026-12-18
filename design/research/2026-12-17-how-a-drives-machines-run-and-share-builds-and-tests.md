# How a drive's hosts run and share the builds and tests of many agents

An elaboration, 2026-12-17, held with the person by the design agent's
researcher. It answers how a drive runs many agents on several hosts
and keeps each one fast: which builds and tests run beside an agent,
which go to other machines, what crosses between machines, and what is
left for GitHub.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **the person's**
(decided in this elaboration) or **my design** (this page's, for the
person to take or change).

## What the elaboration decided

The person decided each of these on 2026-12-17, by picking it from the
researcher's options.

1. **A paid host takes only what waits.** A host that the drive pays
   for by the hour takes an agent's launch or a check only after the
   work has waited longer than that host's usual start time. The
   drive's own hosts fill first. It is the rule that sluice keeps for
   GitHub's machines, now for every paid machine and for agents too.
2. **Every build and test of an agent counts in its host's room.** An
   agent runs its builds and tests through sluice, which counts each in
   the host's one count of cores and memory. An agent waits for room to
   build, never for room to think.
3. **A machine that only builds and tests is an ordinary host.** It
   runs the same runner, holds no agents, and gives all its room to
   checks. Boomdrive adds no machine type for it.
4. **timber copies the drive's results ahead of time, into each build
   tool's own cache, for many build tools.** Before a copy of a
   repository builds, timber writes into the build tool's own local
   cache the results and files of the drive that the tool may need.
   No machine answers a build tool's remote cache protocol. The
   person, choosing it, in their own spelling:
   <!-- vale Vale.Terms = NO -->
   "We can do copy ahead but we need to plan on
   supporting lots of different tools, like Moon, Nix, and Bazel,
   including the popular ones. This should all be in our original
   concept documentation. In order to get them in, we're going to want
   broad support."
   <!-- vale Vale.Terms = YES -->
   timber's design book holds the same design for moon
   (`books/timber/src/cache.md`), and this settles its open question
   on whether moon's remote protocol must be served as well.

The person decided three more on 2026-12-18, on their question of a
pool on AWS CodeBuild, each picked from the researcher's options after
the person's questions on it:

5. **A pool's machine uploads its own run's files.** A GitHub job or a
   CodeBuild build uploads its run's files, report and signed result to
   the drive's registry, and never a version or a channel. A CodeBuild
   build signs in with its AWS role, as a GitHub job signs in with
   GitHub's token. The person asked first:
   <!-- vale Blueprints.Hedges = NO -->
   "That seems like unnecessary network traffic. What problem are we
   trying to mitigate exactly? What is the issue with the GitHub check
   job uploading?"
   <!-- vale Blueprints.Hedges = YES -->
6. **A team names its tools by a setup from sluice's list or by its own
   image.** On every machine of the drive, a team's tools come from a
   manager on sluice's list, installed by its digest, or from the
   team's own container image, by its digest. A provider's machine image
   only makes a start faster. The person asked first, in their own
   spelling:
   <!-- vale Vale.Terms = NO -->
   "You listed tools like Nix, Proto, and Sluice but I think you mean
   this to be generic. For example, if another team was using this and
   they used Bazel, or let's say mise, they needed to call mise to
   install their tools. I assume we would have a custom image with a
   supported number of toolchain options. The question is whether we'd
   probably be shutting out all the teams that are pretty Docker-centric
   with this approach."
   <!-- vale Vale.Terms = YES -->
7. **A pool's run hands over through the drive's registry, on every
   provider.** The run pushes its report beside its files, the signing
   job pushes the signed result beside them, and the leading host pulls
   it. GitHub's artifacts and CodeBuild's S3 bucket go. The person asked
   first, in their own spelling:
   <!-- vale Vale.Terms = NO -->
   "In terms of the report uploading to a GitHub artifact and then the
   Sluice lead host downloading, I just want to make sure we don't have
   any options that might be better than that so we could avoid it" and
   "Or even if we put the stuff in timber, why wouldn't we? Why are we
   using the GitHub service instead of timber?"
   <!-- vale Vale.Terms = YES -->
8. **A pool works on every drive, and the leading host records its
   result.** The person's words, 2026-12-18: "A GitHub or AWS pool works
   on every drive, with or without an account. Its jobs never touch
   sluice's store; the result comes back to the leading host, which
   records it." A sluice store syncs only on a Boomdrive plan, and on a
   timber plan alone the cloud refuses a host its token
   (boomdrive-cloud `workers/control-plane/src/account/host-attached.ts`),
   so a job that recorded the result itself would make a pool a paid
   feature. The person, in their own spelling:
   <!-- vale Vale.Terms = NO -->
   "I could use Sluice in this action by itself. It would work by
   bringing back the result to the host to record in the store. I think
   that's the right answer."
   <!-- vale Vale.Terms = YES -->
9. **timber carries sluice's signed results into its own store.** A CI
   job reaches only timber's store, and sluice's store stays on the
   host unless the plan syncs it. So timber on a host copies each of
   sluice's signed results that a merge rests on into timber's store,
   unchanged, and timber's publish on GitHub and its copying ahead on
   GitHub's machine read them there, on every plan. The person chose it
   from the researcher's options on 2026-12-18. timber's statement holds
   it in C.5.

## The design in one picture

An agent and its own builds and tests stay on one host. Three things
can cross between machines, and each crosses one way:

| What | Crosses between machines? | How |
|---|---|---|
| a check's result: passed or failed, for one fingerprint of its inputs, on one system | yes | sluice's signed records, which every host of the drive reads (built) |
| the files a check made | yes | timber's registry, by the digest of their bytes (built for a publish; my design for every machine) |
| the compiler's work below a check | no | each host's own compiler cache (decided, `timber-carries-no-compilation-cache-between-hosts`) |

```mermaid
flowchart LR
  subgraph A["host A"]
    a1["agents"]
    q1["sluice's checks"]
    cc1[("compiler cache")]
  end
  subgraph B["host B"]
    a2["agents"]
    q2["sluice's checks"]
    cc2[("compiler cache")]
  end
  gh["GitHub's machines"]
  rec[("signed results")]
  reg[("files by digest")]
  q1 & q2 & gh --> rec
  q1 & q2 & gh --> reg
  rec --> a1 & a2 & gh
  reg --> a1 & a2 & gh
```

So a test that passed on any machine of the drive, for the same inputs
on the same system, never runs again anywhere in the drive. A forge
works the other way: it builds every push on a fresh machine, keeps an
unsigned cache under keys that a workflow makes up, and shares nothing
with the hosts where the agents work.

## Where each piece of work runs

```mermaid
flowchart TD
  w["work"] --> own{"an agent's own<br/>build or test?"}
  own -->|yes| here["its own host,<br/>in its worktree"]
  own -->|no| chk{"a check that<br/>a merge needs?"}
  chk -->|yes| room{"a host of its system<br/>with room?"}
  room -->|yes| h["that host"]
  room -->|"none, or none for<br/>GitHub's usual start time"| g["GitHub's machine"]
  chk -->|"publish or deploy"| t["timber's GitHub job,<br/>or a host"]
```

| Work | Where it runs | State |
|---|---|---|
| An agent's edits, builds and tests | its own host, in its worktree, reading the host's caches | built (`a-places-checks-share-the-hosts-caches-with-the-merge-queue`, `the-set-keeps-the-hosts-check-caches`) |
| An agent's checks before it submits | its own host, through `sluice exec`, counted in the host's room | built (sluice `crates/sluice/src/exec.rs`) |
| The checks a merge needs | any host of the drive whose system matches and has room; GitHub's machines only for a system no host has, or once no host had room for GitHub's usual start time | decided (`a-pool-gets-a-run-only-when-no-live-host-has-room`, `a-policy-lists-where-a-check-may-run`); a check's cost and where it may run are built (sluice `68ca90d83`, `[costs]`, `[place]`) |
| A publish and a deploy | timber's one GitHub job, or a host | decided (`every-merge-and-each-deploy-runs-one-timber-workflow`) |
| A host that only builds | the same runner, with no agents and all its room for checks | the person's |

An agent's inner loop stays beside it. Its builds are incremental in
its own worktree, and a build sent to another machine would wait for
the copy, the setup and a cold compile there. A host that builds for
others is the same host with a different share, and Boomdrive needs no
new machine type for it.

### How Boomdrive Cloud chooses a host

Boomdrive Cloud offers each launch to the drive's connected hosts, and
the first host that takes it runs it (decided,
`each-drive-has-one-broker-that-hands-its-work-to-its-machines`). A host
takes a launch only when it holds the repository and has room for one
more agent (built, flume's bounds by stream).

Cost follows the rule that sluice already keeps for GitHub's machines
(the person's): a host the drive pays for by the hour takes a launch
only after the launch has waited longer than that host's usual start
time. So a drive's own hosts fill first, and paid hosts take only what
waits. The same rule holds for agents and for checks.

### A pool on another provider: AWS CodeBuild

The person asked on 2026-12-18, through boomdrive-design, in their own
spelling:
<!-- vale Vale.Terms = NO -->
"If we wanted to support AWS CodeBuild pools, does that change anything
with our design in terms of Timber and Nix or Sluice and Nix?"
<!-- vale Vale.Terms = YES -->

sluice has a CodeBuild pool on main (built, sluice `68ca90d83`,
`crates/sluice/src/profiles/codebuild/`). `sluice init codebuild` writes
a CloudFormation stack: for each Linux system, a fleet of reserved
machines and a run project that holds no key, one sign project, a key
in AWS KMS that only the sign project's role may use, and a start role
that may start a run with its claim and nothing else. The stack's
build steps are CodeBuild's form of "a tool runs as one step of its own
action": a repository writes none of sluice's commands.

```mermaid
flowchart LR
  lead["the leading host"] -->|"start, with the claim"| run["run project<br/>no key"]
  run -->|"report and files"| ho[("hand-over<br/>S3")]
  run -->|"ends"| sign["sign project<br/>KMS key"]
  ho --> sign
  sign -->|"signed result"| lead
```

| | GitHub's machine | a CodeBuild fleet |
|---|---|---|
| The machine | made for one run and discarded | a reserved machine that runs build after build and keeps its disk |
| The executor | open: the run's own machine (decided) | the one the policy names, as on a host (decided, `a-pools-runner-holds-the-sandbox-as-the-runs-own-machine`) |
| Its setup | the pool names it, and sluice's action installs each by its digest (decided) | the repository's own toolchain: the build steps install Nix by its install script, and sluice by its version from the old `agentplot/sluice` address, neither by digest (built) |
| Its signer | the sign job's workflow identity, with no key (built) | the KMS key that only the sign project may use (built) |
| How the drive pays | by the minute of each run | by the minute for each machine while it stands ready, 60 minutes at the least; a Mac machine 24 hours at the least (AWS's pricing page, read 2026-12-18) |
| Its systems | Linux on x86 and Arm, and macOS | Linux on x86 and Arm in sluice's stack; AWS also offers Macs in five regions |

What CodeBuild changes, and what stays:

- **Copying ahead is the same.** The run project runs `timber sync`
  before its checks, into a cache folder that the machine keeps between
  builds, so each build writes only what is new (my design).
- **A machine the drive pays for while it stands ready takes work at
  once.** Its cost does not grow with use, so making work wait for it
  wastes it. A fleet's reserved machines take a run as soon as no host
  has room; a machine that the fleet adds past them is paid by use and
  takes only work that waited (my design, within the person's rule).
- **A Mac fleet could build the Mac archive with no Mac host.** It costs
  24 hours of a Mac at the least, so it suits a drive that builds for
  Macs every day.
- **timber's publish stays one GitHub job.** It takes the files from the
  registry and builds nothing, so a pool on any provider changes nothing
  in it (decided, `every-merge-and-each-deploy-runs-one-timber-workflow`).

Three things change, each the person's (decisions 5 to 7):

```mermaid
flowchart LR
  run["run job<br/>no key"] -->|"files, report"| reg[("drive's registry")]
  reg -->|"report"| sign["signing job"]
  sign -->|"signed result"| reg
  reg -->|"signed result"| lead["leading host"]
```

1. **The run's machine uploads its own run's files, report and result.**
   With each file taken only by the digest a signed pass names, false
   bytes from a run reach no reader, so a run's upload risks nothing.
   The upload rule gains one line: a pool's run uploads its own run's
   files, report and signed result alone.
2. **The hand-over is the drive's registry, on every provider.** sluice's
   artifact code for GitHub and the stack's S3 bucket for CodeBuild go.
   The signing still happens in the signing job, never on the host: the
   checked code runs in the run job, and any step of a job can reach
   that job's identity. The leading host only checks the signature and
   records the result, since only hosts write sluice's store.
3. **A team's tools come from a setup on sluice's list or the team's
   own image, by digest, on every provider.** sluice knows proto, Nix
   and devenv (built, `crates/sluice-setup`); mise, Bazel's installer
   and more join the list. A team built on containers names its own
   image, and the checks run inside it. sluice's container executor is
   named in its policy and not built. A reserved machine keeps an
   installed setup while its digest matches.

## How a machine finds a result before it runs

moon decides whether to run a check from the fingerprint of the check's
inputs, and it learns that fingerprint only as it starts the check. It
skips the check when it finds a saved result under that fingerprint,
in its own cache folder on the machine or in a remote cache that it
asks over HTTP or gRPC (read 2026-12-17, moon v2.6.1). moon's remote
cache speaks Bazel's remote cache protocol, so a Bazel cache server
answers it.

So a result that another machine made reaches moon in one of two ways:
timber writes it into moon's own cache folder ahead of time, or
timber answers moon's remote cache as moon asks, as a Bazel cache
server does. The person chose the first.

```mermaid
flowchart LR
  rec[("signed results")] & reg[("files by digest")] --> s["timber sync"]
  s -->|"before the first build"| f[("the build tool's<br/>own cache")]
  f --> b["moon, Bazel, Nix ..."]
```

| | timber copies ahead of time (chosen) | timber answers as moon asks |
|---|---|---|
| What runs | `timber sync` writes the build tool's own cache files on the machine, before the first build | timber's one process on the machine answers moon's questions |
| What the build tool needs | nothing new: it reads its own folder, as each worktree on a host reads the host's shared cache today (built) | its remote cache turned on, with timber's address |
| A result made a minute ago on another host | seen at the next copy; at worst the check runs again | seen at once |
| What it copies | every result the rule names for the machine's system, used or not | only what moon asks for |
| What is built | `timber sync` fills a worktree from a merge's passes (built, timber `crates/timber-core/src/cache.rs`), through moon's layout (built, the moon cache projection) | none: timber speaks no remote cache protocol |
| Trouble the review found | none of it: no second server and no protocol | moon drops an upload that fails or takes over 300 seconds; moon's form of a saved result differs from timber's; the process must run on every GitHub machine |

### When a copy takes the drive's results

My design: each new copy of a repository takes them as it is made
ready, before its first build, and takes only what the host's shared
cache lacks.

| The copy | What it takes |
|---|---|
| an agent's worktree, as flume makes it ready | every result of the drive's trusted passes for the host's system, of the newest merge of the branch it starts from, into the host's shared cache |
| a place where sluice runs checks, as sluice makes it ready | the same, for the branch under check |
| GitHub's machine, before sluice's checks | the same, into the machine's own cache, which ends with the job |

A copy that lives long takes them again on `timber sync`. A result that
arrives after the copy was made runs once more there, and costs that
one run.

### Each build tool's own cache

timber's statement already names how it reaches a build tool: a build
profile reads the tool's own records (statement C.3, C.4), and a
projection writes the tool's own layout (C.11). moon's cache is the
first such layout (built). Copying ahead takes one projection for each
build tool, and no protocol, so each popular build tool joins the same
way:

| Build tool | Its fingerprint of a step | Its own cache that timber fills | State |
|---|---|---|---|
| moon | the task's hash | its outputs folder, one archive for each hash | built |
| Nix | the store path | the host's Nix store, from the drive's Nix cache | the person's |
| Bazel | the action's digest | its disk cache, actions and files by digest | the person's |
| Gradle | the task's cache key | its local build cache | my pick of a popular tool |
| Nx | the task's hash | its local cache folder | my pick of a popular tool |
| Turborepo | the task's hash | its local cache folder | my pick of a popular tool |

Each projection reads the tool's own format at the version it is built
against. A tool joins when its profile passes timber's one conformance
suite (decided, `every-profile-passes-the-one-conformance-suite`).

For every tool:

- A test that makes no files needs no saved bytes: the signed pass is
  its whole result, and timber writes it in the tool's form.
- Files reach the registry only by timber's push after a run, which a
  merge's signing waits on (decided,
  `a-launched-run-runs-in-one-job-and-is-signed-in-another`,
  `timbers-action-pushes-a-checks-jobs-cache-entries`).
- What counts for a merge stays sluice's rule: a result taken from a
  cache counts only through a trusted pass for its fingerprint, system
  and executor (decided,
  `a-replay-counts-only-through-a-trusted-pass-for-its-key`).

## A passed check names the files it made

Today a signed result names the fingerprint and the system of each
check, and nothing of the files the check made (built: sluice's run
record, `a-run-record-is-an-in-toto-statement-in-a-dsse-envelope`). A
saved file is found by the fingerprint alone. So whoever writes a file
under a fingerprint first, before the trusted run, decides the bytes
that a later publish ships under that run's pass. The adversarial
review of the first draft found this path.

My design: **each pass names the digest of every file its check made,
and whoever takes a file takes it by that digest.** A file can then sit
in the registry under any name, written by anyone with access, and only
the bytes that a trusted pass names are ever used. Trust lives in the
signed result, and the registry only keeps bytes.

### The signer of each machine type

A result counts only through a signer that the branch's policy trusts
(decided, `a-run-counts-only-through-a-signer-the-gate-trusts`). A
pool's type decides its signer's type, and a policy that pairs them
otherwise is refused (built, sluice `68ca90d83`,
`crates/sluice-core/src/policy.rs`, `POOL_SIGNERS`).

| Where the run ran | Signer type | What signs | How a reader checks it, with no call out |
|---|---|---|---|
| a host | `ssh` | the host's own key | the public half that the policy lists |
| GitHub's machine | `github` | the sign job's workflow identity, through Sigstore, with no key | the roots that sluice carries in its build, and the workflow and ref that the policy names |
| a CodeBuild fleet | `kms` | a P-256 key in AWS KMS that only the sign project's role may use | the public half that the policy lists |

The machine that runs the checks holds no key in any of them: a host's
run is the host's own, and each pool signs in a second job that runs
none of the checked code (decided,
`a-launched-run-runs-in-one-job-and-is-signed-in-another`). timber reads
sluice's signed records whole and counts each by the signers its own
policy names; it has a KMS signer of its own (built, timber
`crates/timber/src/profiles/signer/kms`). A pool on another provider
adds a signer type only where that provider gives its sign job an
identity of its own.

## One registry for releases and saved files

timber's registry holds both (decided):

- saved files of checks, under a name for each fingerprint, kept while
  the newest merge of a branch still names them, and removed after the
  keeping time otherwise (`each-cache-entry-a-branchs-newest-landing-names-stays-in-timbers-store`,
  `prune-removes-each-cache-entry-once-its-keeping-time-has-passed`);
- releases, under versions and channels, which a publish makes from
  saved files and nothing else (`only-a-publish-makes-an-artifact-of-a-cache-entry`).

A release is a saved file that a publish named, the same bytes under a
second name. A second product for the cache would keep a second copy of
every release's bytes, with its own sign-in and its own keeping rules.

## What is left for GitHub

| GitHub's part | Why |
|---|---|
| Its machines run timber's publish and deploy job | the job signs with GitHub's own identity (decided, `timber-runs-in-a-ci-job-by-its-own-action`) |
| Its machines run checks for a system that no host has, such as Linux for a drive of Macs | decided, the pool |
| Its machines take checks that waited past their usual start time | decided |
| Its cache | no part. It is reachable only from GitHub's machines, keeps unsigned bytes under names a workflow makes up, keeps each branch's entries apart, and removes them by size and age. No host can read it. |

A drive that runs Linux checks every day adds a Linux host, and
GitHub's machines then take only overflow.

## A drive with no account

Sharing builds and tests between hosts happens only on a drive with an
account. A drive with no account lives on one host, and nothing of it
leaves that host (decided,
`a-host-with-no-account-keeps-each-of-its-drives-on-the-host`). timber's
cloud is never offered to the public to run themselves (decided,
`the-control-plane-runs-on-cloudflare-alone`). The person, 2026-12-18:
"I don't want to support a self-hosted timber that gives away how the
system works in Cloudflare." An install on an Enterprise customer's own
premises stays open for later; the person answered on Pending You the
same day: "Still open for Enterprise, later." Nothing is built for it.

No part of this design makes such an install impossible. Each claim
names the hosted cloud's role, not Cloudflare: a job learns the drive's
registry at sign-in, the registry's sign-in trades a machine's own
identity for a short token, and the broker offers work. An install of
its own would fill each role at its own addresses. Two parts would take
new versions then:

- `a-pools-type-decides-its-signers-type` pairs a GitHub pool with
  signing by the workflow's identity through public Sigstore, against
  roots that sluice carries in its build. A GitHub server inside a
  customer's network has its own token issuer, which public Sigstore
  does not vouch for, so its pool would sign with a key, such as one in
  a key service, or with a Sigstore of the customer's own. That takes a
  new pairing (my reading).
- `the-control-plane-runs-on-cloudflare-alone`, accepted before this
  elaboration, refuses any self-hosted runtime. An Enterprise install
  takes a new version of it when the person opens that work.

On one host with no account, the agents share through the host's own
caches, and timber's command line publishes to a registry that the
owner names, or a folder on the host. The host may still send the
checks a merge needs to GitHub's machines, which hand over through a
registry that the pool's policy names.

## How many agents a host holds

On deneb, 2026-12-17: an Apple M5 Max with 18 cores (6 fast, 12
efficient) and 128 GB of memory. 25 agent programs held 18 GB, about
0.7 GB each, and used a third of one core in total at that moment.
sluice's settings give its checks 12 cores, 3 runs at once. flume's
stream bounds add up to 42 agents.

An agent that is thinking costs memory and almost no processor. Its
builds and tests are what cost the host. So:

- a host's agents are bounded by its memory, less what its checks may
  take;
- a host's cores go to builds and tests, counted in one count that
  sluice keeps for the host (decided,
  `the-hosts-bound-is-one-count-that-sluice-host-keeps`, by each
  check's declared cost, `each-run-gets-the-cores-of-its-cost`);
- every build and test of an agent goes through sluice and counts in
  that count, so an agent waits for room to build, never for room to
  think (the person's).

Today only `sluice exec` counts (built); an agent's own `cargo build` or
`moon run` counts nowhere, so twenty agents that build at once can each
take every core. `sluice exec -- <command>` runs any command under the
host's count (built), and each repository's agent instructions name it
for builds and tests.

## What this changes in queued work

| Work | State | What changes |
|---|---|---|
| GitHub's machines for checks, the pool, and its bolts (`sluice-proves-its-actions-pool-live`, `millpond-writes-a-pool-as-sluices-action`) | planned | They stand. A run on GitHub's machine reads the drive's results like every machine, so `a-pools-runner-holds-the-sandbox-as-the-runs-own-machine` takes a new version: its run restores nothing that no trusted pass names. |
| The cleanup chores `<repo>-runs-only-its-pool-and-timber-workflow`, 12 repositories | planned | No change. |
| The push of saved files after a run on GitHub's machine (`timbers-action-pushes-a-checks-jobs-cache-entries`) | decided | It stays the one way files reach the registry, and the signed pass names each file's digest. |
| sluice's run record and its sign step | built | Each pass names the digest of each file its checks made. |
| `timber sync` | built for moon, from a merge's passes | It takes each file by the digest its pass names, writes a test's result from its pass alone, and writes only what the cache lacks. A repository runs it as each copy is made ready. |
| timber's build profiles | moon built | A profile and a cache layout for Nix, Bazel, Gradle, Nx and Turborepo. |
| Each repository's instructions for its agents | built | They name `sluice exec` for each build and test (principle 11). |
| A paid host, for sluice and the broker | no unit | The host's keeper marks it paid; the broker and sluice host hold work for its usual start time. |
| sluice's CodeBuild stack | built, sluice `68ca90d83` | The build installs its setup by digest, from the setup list or the team's image, where it installs Nix by script and sluice by version from the old `agentplot/sluice` address. A slot before the checks runs `timber sync`. The S3 bucket goes. |
| sluice's action on GitHub | built, sluice-action `ae218a1` | The report and the signed result go to the drive's registry, in place of the workflow run's artifacts. |
| The leading host's record of a pool's result | decided | It pulls the signed result from the registry. |
| The registry's sign-in | built for hosts and GitHub | It takes a CodeBuild build's AWS role, and gives a pool's run a token for its own files, report and result alone. |
| timber's sluice landing | built, reads sluice's records from git, where sluice no longer keeps them | It reads sluice's store on a host and carries each signed result into timber's store; its CI jobs read them there. |
| sluice's setup list | proto, Nix and devenv built | mise and Bazel's installer join; a pool may name the team's own image, which needs sluice's container executor. |

## What Boom holds

The researcher proposed the elaboration's claims to Boom on 2026-12-17
and 2026-12-18, in the boomdrive drive, as one batch. The person
accepted the batch on 2026-12-18, in entry 6618: the narrative
`how-a-drives-hosts-run-and-share-the-builds-and-tests-of-many-agents@f40e3f379fda`,
which includes the accepted claims it cites and these new versions:

| Claim | Kind | What it says | Whose |
|---|---|---|---|
| `an-agents-builds-and-tests-run-on-its-own-host@42168355cb03` | decision, the whole system | an agent builds and tests on its own host; only a merge's checks go to other machines | my design |
| `every-build-and-test-of-an-agent-counts-in-its-hosts-room@c56ecbfe9ef5` | invariant, the whole system | every build and test of an agent goes through `sluice exec` and counts in the host's room | the person's, 2 |
| `a-paid-machine-takes-only-work-that-has-waited@b8b1723dfccd` | decision, boomdrive-cloud and sluice | a machine paid by use takes a launch or a check only after the work waited its usual start time; one paid while it stands ready takes it at once | the person's, 1; the reading of a reserved fleet is mine |
| `a-machine-that-only-builds-is-a-host-with-no-agents@ca1e26ce2f79` | decision, the whole system | a build machine runs the runner, holds no agents, and gives the gate the whole machine | the person's, 3 |
| `a-copy-takes-the-drives-results-before-its-first-build@9808afb2943e` | decision, timber and timber-action | before a copy builds, `timber sync` writes the drive's trusted results into the build tool's own cache; no remote cache protocol | the person's, 4 |
| `timber-reaches-each-popular-build-tool-through-its-own-cache@b3d50bc73106` | decision, timber | moon, Nix, Bazel, Gradle, Nx and Turborepo, each by a profile and its own local cache | the person's, 4; Gradle, Nx and Turborepo are my picks |
| `a-pass-names-the-digest-of-each-file-its-check-made@57ec1c98b5a8` | invariant, sluice and timber | a pass names each file's digest, and a file is taken only by that digest | my design |
| `a-run-record-is-an-in-toto-statement-in-a-dsse-envelope@352b3bf1112d` | invariant, sluice, a new version | a run record's subjects hold each file's digest too | follows the digest rule |
| `a-places-checks-share-the-hosts-caches-with-the-merge-queue@afeb6ab05374` | invariant, a new version | a place's sync may write the host's shared cache, only with trusted results | follows copying ahead |
| `a-pools-runner-holds-the-sandbox-as-the-runs-own-machine@72b99086817a` | decision, sluice, a new version | GitHub's machine syncs the drive's results before its checks, restores nothing from GitHub's cache, and runs the checks inside the team's image where the pool names one | follows decisions 4 and 6 |
| `a-pool-gets-a-run-only-when-no-live-host-has-room@8e41ba8cf1f1` | invariant, sluice, a new version | a pool of reserved machines takes a run at once when no host has room | follows decision 1 |
| `a-pools-run-hands-over-through-the-drives-registry@41fe417b4b43` | decision, sluice and sluice-action | a pool's run leaves its report and signed result in the drive's registry, beside its files, on every provider and every drive; the leading host records the result | the person's, 7 and 8 |
| `a-launched-run-runs-in-one-job-and-is-signed-in-another@ae4bda51c2e8` | invariant, sluice, a new version | the report reaches the signing job, and the result the host, through the registry | follows decision 7 |
| `the-leading-host-records-a-pools-signed-result@cc2a435fba3b` | decision, sluice, a new version | the leading host pulls the signed result from the registry | follows decision 7 |
| `only-a-drives-machines-upload-to-its-registry@045051e3c834` | decision, boomdrive-cloud, a new version | a pool's run uploads its own files, report and signed result alone | the person's, 5 |
| `a-host-signs-in-to-the-registry-with-its-key-and-a-job-with-githubs-token@3a96759e4bcd` | decision, boomdrive-cloud and timber, a new version | a CodeBuild build signs in with its AWS role, by a request to AWS that it signs | follows decision 5; the way is mine |
| `a-pool-names-the-setup-of-its-machines@b1304945a884` | decision, sluice, a new version | every pool, on any provider, names a setup from sluice's list or the team's own image, each by digest | the person's, 6 |
| `timber-carries-sluices-signed-results-into-its-store@cd5f2140e0a6` | decision, timber | timber on a host copies sluice's signed results into timber's store, unchanged, for its CI jobs | the person's, 9 |
| `a-pools-type-decides-its-signers-type@054d0c87a031` | invariant, sluice | a GitHub pool signs with its workflow's identity, a CodeBuild pool with a KMS key only its signing project may use | built behaviour no claim held |

timber's statement holds the decisions as clauses 149 and 150 and the
profiles as C.18 (`design/timber/requirements.md`), and its design book
holds them in the cache chapter, whose open question this elaboration
settles (`books/timber/src/cache.md`, `books/timber/src/open.md`).

## Where each fact was read

On 2026-12-18: sluice main `68ca90d83`
(`crates/sluice/src/profiles/codebuild/`, its `templates/stack.yml`,
`crates/sluice-core/src/policy.rs`), timber main
(`crates/timber/src/profiles/signer/`,
`crates/timber/src/profiles/landing/sluice/`), AWS CodeBuild's pricing
page and its page on reserved fleets. On 2026-12-17: sluice main `d38a011a8` (`crates/sluice/src/exec.rs`,
`crates/sluice/src/profiles/moon.rs`, `crates/sluice-core/src/records.rs`),
timber main `2bf1d7928` (`crates/timber-core/src/cache.rs`,
`crates/timber/src/profiles/projection/`), deneb's sluice settings
(`~/.config/sluice/config.toml`), flume's status of deneb, and Boom's
claims in the boomdrive drive at entry 6487. moon's remote cache from
the moon v2.6.1 source. GitHub's cache from GitHub's changelog of
2025-11-20 and its limits page. The adversarial review of the first
draft is at `trackers/moon-remote-cache/review.md`.
