# How a publish always finds the archives its checks built

A repository's merge checks build each archive of a version and save a
copy in timber's store. timber's publish takes that copy and builds
nothing. This page shows how an archive can be missing from the store
when the publish runs, and how the family keeps it there, so the publish
can count on finding it.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **the person's**
(decided in this elaboration) or **my design** (this page's, not yet
taken).

## What the elaboration decided

1. **The publish counts on the saved copy, and the family keeps the copy
   there.** The person, 2026-12-17: "We should tighten it up so we can
   minimize the chances that the artifacts won't be there and then we
   could just assume that they're there when we publish." Each way that
   a copy goes missing is closed where it starts, in the check that
   saves the copy and in timber's cleanup. The publish builds no
   archive. A copy that is still missing refuses the version, naming the
   archive, as it does now.
2. **timber's cleanup keeps every copy that a branch still needs.** The
   person chose it from the options on 2026-12-17. The cleanup never
   removes a copy that the passes of the newest merged commit of main,
   or of any bolt, name, however old the copy is. It removes every
   other copy once the keeping time has passed. So a bolt held for
   months still finds its copies when it merges into main. The cleanup
   reads those passes from sluice's records, as the publish reads them.

3. **A pool's run passes only when every step of its job passed.** The
   person chose it from the options on 2026-12-17. sluice signs a run's
   passes only when the whole run job passed, the repository's own
   steps after the checks among them. A save of a copy that fails leaves
   the run's checks with no result, and sluice runs them again, as it
   does when a machine is lost. sluice still knows nothing of timber:
   any failed step of the repository's own does the same.

4. **A copy the store loses comes back with the next change to its
   inputs.** The person chose it from the options on 2026-12-17. The
   publish refuses the version, naming the archive, and claims no
   version name. sluice takes the old pass again for any merge with the
   same inputs, so the next merge that changes the archive's inputs
   builds a fresh copy, and its publish ships every commit since the
   last version. No tool runs a merged commit's check again.

So a publish never builds an archive that a pass names. Every archive
it ships is the bytes a check built and saved, and its signed record of
where it came from names that check's build, as it does now. No rebuilt
bytes exist to weigh against the tested ones.

The cleanup keeps what each branch needs:

```mermaid
flowchart LR
  main["main<br/>newest merge"] -->|passes name| a(["copy A, copy B"])
  bolt["bolt/x<br/>newest merge"] -->|passes name| c(["copy C"])
  a & c --> keep["kept,<br/>however old"]
  rest(["every other copy"]) -->|older than the keeping time| gone["removed"]
```

## How an archive goes missing

```mermaid
flowchart LR
  check["check builds<br/>the archive"] --> save["save a copy<br/>in timber's store"]
  save --> pass["sign the pass"]
  pass --> merged["merged"]
  merged --> publish["timber publish<br/>takes the copy"]
  save -. "1: the save fails,<br/>the pass is signed" .-> gap1(("no copy"))
  cleanup["timber's cleanup<br/>after 30 days"] -. "2: removes a copy that<br/>an old pass still names" .-> gap2(("no copy"))
  loss["3: the store<br/>loses data"] -.-> gap3(("no copy"))
```

| Way | Today | Where it is closed |
|---|---|---|
| 1. The save fails and the pass is signed | Built. In the pool's workflow, the sign job runs after the run job whatever the save step answered (`if: !cancelled()`), so a pass stands with no copy (sluice `cfd0e10e`, `.github/workflows/sluice.yml`). | In the check: a pass of a task that makes an archive is signed only once its copy is saved. |
| 2. The cleanup removes a copy that a later merge still needs | Decided and built: `timber prune` removes each copy 30 days after its save (`prune-removes-each-cache-entry-once-its-keeping-time-has-passed`). sluice takes a pass again for every later merge with the same inputs, and runs nothing (`a-result-belongs-to-its-key-and-its-system`). A bolt held more than 30 days and then merged into main publishes from passes whose copies are gone. The record admits it: "a landing must be published within the keeping time." | In the cleanup. |
| 3. The store loses data | A fault of the registry, a delete by hand, or a move of the store that leaves the copies behind. | Not closed. The publish refuses, naming the archive. |

No repository of the family runs `timber prune` today: no workflow and
no policy on main names it or sets `[cache] keep_days` (read
2026-12-17). The decision leaves when to run it to the operator. The
family's tools are public repositories, and GitHub keeps public
packages at no cost. So the cleanup saves the family nothing, and a
customer who keeps private packages, or uses Boomdrive's own registry,
pays for each copy kept. sluice's three archives are 24 to 29 MB each.

## What changes, and what Boom holds

The person approved the design in Crit on 2026-12-17, with no comments,
over the steps and the claims' words before and after. A move of
timber's store to another registry carries each copy that the cleanup
keeps: my design, which the person read in Crit and took with the rest.

The researcher proposed the claims to Boom on 2026-12-17, in the
boomdrive drive, as one batch. The person accepted the batch the same
day, in entry 6460: the narrative
`how-a-publish-always-finds-the-archives-its-checks-built@f4ee8c4fcf11`,
which includes:

| Claim | Before | Now |
|---|---|---|
| `each-cache-entry-a-branchs-newest-landing-names-stays-in-timbers-store@6084665790f2`, new, the whole system | No rule kept a copy in the store until its publish. | Each copy that a pass of a branch's newest merge names is in timber's store, and a publish takes it and builds none. A move of the store carries it. A copy lost by a fault refuses the version, and the next change to its inputs builds it again. |
| `a-launched-run-runs-in-one-job-and-is-signed-in-another@85dbba28cf17`, sluice | The sign job signed the result whatever the run job's steps answered. | The sign job signs only when every step of the run job passed, the save of the copies among them. Otherwise the claim lapses and the run opens again. |
| `prune-removes-each-cache-entry-once-its-keeping-time-has-passed@8a3b8072ce17`, timber | The cleanup removed each copy once its keeping time had passed, so a merge had to be published within that time. | The cleanup keeps each copy that a pass of a branch's newest merge names, however old, and removes each other copy after the keeping time. |

These stay as they are, and the elaboration holds each of them:
`a-publish-with-verdicts-asks-the-build-seam-for-nothing`,
`publish-offers-only-what-the-verdicts-name-and-moves-nothing`,
`a-publish-runs-no-build-tool`,
`only-a-publish-makes-an-artifact-of-a-cache-entry` and
`each-file-is-built-once-and-taken-everywhere-by-its-digest`.

### The work this changes

| Work | State | What changes |
|---|---|---|
| sluice-action's sign step, in the bolt `sluice-action-runs-and-signs-a-pools-run` | building | It signs nothing when the checks job has a failed step. |
| the workflow that `sluice init actions` writes | built, sluice `cfd0e10e` | The sign job signs only after the checks job passed. sluice's own `sluice.yml` signs after a failed save today. |
| `millpond-writes-a-pool-as-sluices-action` | planned | The pool it writes keeps the same rule. |
| `timber prune` | built, timber `5438db19` | It keeps each copy that a pass of the newest merge of each branch that the policy's channels name names. |
| a move of a family store to Boomdrive's own registry | no unit | It carries each copy that the cleanup keeps. |
| `a-publish-runs-no-build-tool`, the bolt in timber | merged on its bolt, waits to land | No change: it takes each copy and builds none. |

## Where each fact was read

On 2026-12-16 and 2026-12-17, at GitHub's main of each repository:
timber `5438db195` (`crates/timber-core/src/publish.rs`,
`crates/timber-core/src/cache.rs`, `crates/timber-core/src/provenance.rs`),
timber's bolt `a-publish-runs-no-build-tool` at `b95c2c96`
(`crates/timber-core/src/publish.rs`), sluice `cfd0e10e9`
(`.github/workflows/sluice.yml`, `.config/timber.toml`,
`.config/sluice.toml`, `crates/sluice/dist.sh`,
`crates/sluice/moon.yml`), and the workflows and policies of every
repository under boomdrivedev. Boom's claims were read with `boom show`
in the boomdrive drive at entry 6293.
