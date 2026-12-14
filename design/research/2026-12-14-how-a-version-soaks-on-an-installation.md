# How a version soaks on an installation

A research talk with the person, held by the design agent's researcher
on 2026-12-14. The diagrams and the configuration are on the companion
page, `2026-12-14-how-a-version-soaks-on-an-installation.html`.

## What this designs

A version soaks when one installation runs it for a set time with
nothing undone: no failed deploy and no move back. Three places wait on
a soak, and one design serves them all:

- **A channel of the publisher.** `stable` moves only once `staging`
  has run the version for 48 hours.
- **A following drive.** A drive takes another drive's version only
  once the publisher's `production` has run it for 2 days.
- **The policy library.** A tier's `stable` requires a soak on beta,
  and its `deploy` can send one installation first and the rest after
  it.

The design covers each step end to end: what reports a version's run,
what carries it across, what keeps the time, what judges it, what it
moves, where the person sees it, and the words a repository's owner
writes in each file.

Each part is marked **built**, **decided** (accepted in Boom or ruled
by the person, not built) or **my proposal**.

## Terms

| Term | Meaning |
|---|---|
| **Soak** | A version runs on an installation for a time with nothing undone. The person's research page of 2026-12-09 defines it so. |
| **Soak time** | How long the soak lasts: a whole number and `m`, `h` or `d`, such as `"48h"` |
| **Run** | The time from the first report that an installation runs a version to a report of another version, a move back or a refused apply |
| **Canary** | One installation takes a version before the rest |

## The pipeline

| Step | What does it | Stands |
|---|---|---|
| Report | `timber apply` signs a report of what an installation runs, with the time it converged | built: timber's store, event `v1.Reported` |
| Carry | timber's store syncs to Boomdrive Cloud | built: the cloud's planning reads `v1.Reported` |
| Keep the time | One timer row at the run's start plus the soak time, under the cloud's one alarm | decided by the person, 2026-12-14 |
| Judge | `timber follow`, with no version, in the repository's timber job | built (`after.rs`); the soak test is my proposal, in timber's held change |
| Move | `stable` moves, signed by main's CI job | built for `after` moves |
| Show | Operation's channel drawer: what `stable` waits on, and the time left | drawer built; the list of what a move waits on decided, queued |

## Decided in this talk

1. **The cloud wakes the publisher's channel.** When the cloud reads a
   report that starts a run, it keeps one timer row at the run's start
   plus the soak time. When the row is due, it starts the repository's
   timber job, which judges the soak and moves the channel. A
   repository with no cloud runs the same job on its own schedule. The
   cloud polls nothing: it starts its update jobs and their retries the
   same way. The person chose this on 2026-12-14 ("Cloud timer").
2. **One key, `soak_time`, in every place.** timber's file, the policy
   library and the follow name the wait `soak_time`. The policy
   library's format 1 takes it in place of `ran_for`, with the same
   form. Prior art: Kargo's `requiredSoakTime`, where the waiting stage
   names the stage before it and the time. The cloud's long load test,
   now called a soak, takes another name. The person chose this on
   2026-12-14 ("soak_time").

   ```toml
   # the policy library
   [tier.critical.stable]
   soak_time = "2d"

   # .config/timber.toml
   [channels.stable]
   require = [{ kind = "report", installation = "staging", soak_time = "48h" }]
   ```

3. **`canary` stays, and the rest wait for the first installation's
   smoke check and its soak.** On `deploy`, `canary = true` sends one
   installation first. The rest take the version once that
   installation's smoke check passes and, where `soak_time` is set,
   once it has run the version that long. Prior art: Argo Rollouts'
   canary with a timed pause, AWS CodeDeploy's
   `Canary10Percent5Minutes`. The person chose this on 2026-12-14
   ("Smoke, plus optional time").

   ```toml
   # acme/policies: a team's policy
   [tier.critical.deploy]
   canary    = true
   soak_time = "1h"
   ```

   The recommended policy's `deploy` sets `canary` and no soak time,
   so its rest wait for the smoke check alone.

## Decided: where a following drive's wait lives

The person asked for an investigation first: "I want you to have an
agent investigate the cloud infrastructure and architecture design
options here, outside of our rules, and then see how it might apply
back to different designs within our rules. For example I know durable
objects and workers have different alarms and timer options that can do
things."

What the investigation found, outside our rules:

- A Durable Object has one alarm, and the cloud already keeps its timed
  work as rows under it (built). A Cloudflare Workflow can sleep up to
  365 days. A Queues delay lasts 24 hours at most. Cron Triggers are few
  for each account.
- AWS Step Functions, EventBridge Scheduler, Temporal and Google Cloud
  Tasks all keep one timer for each wait and read the state again when
  it fires.
- Argo Rollouts keeps the time a pause started and runs the rollout
  again once the pause ends: one timer, read fresh. Kargo checks each
  stage every five minutes. Renovate checks on each of its runs.

The designs, back within our rules:

| Design | Keeps the time | Reads fresh when due | A wait for each rule | Fits our rules |
|---|---|---|---|---|
| The rule answers "holds at" a time; millpond keeps a row | a row in millpond, its tick | yes | yes | yes |
| A wait on the follow; headwater checks on its schedule | headwater's schedule | yes | no | changes the accepted follow |
| A cloud row for each follow, pushed to the follower | the cloud's alarm | yes | no | needs a push path to the host |
| A Cloudflare Workflow for each version | Workflows | yes | no | no: a timer outside the one alarm |
| weir reads the rule again over time | millpond's tick | no | yes | no: a rule is read once |

**The timer goes where the soak time is written.** The follower's rule
holds its soak time, so:

1. When a capture is taken and the soak has not passed, weir answers
   that the rule holds at a time: the run's start plus the soak time.
   weir stays pure and writes no move.
2. millpond keeps one row for that time. Its tick, once a minute, finds
   the row.
3. headwater reads that version's run again through the cloud, and the
   read is a new capture. weir takes it once. If the run still stands,
   the update starts. If production moved back, the rule does not hold
   and the row ends.

While the rule waits, the first capture's signal waits on it, so
curation does not count it as unmoved. The new capture has a key of its
own, which names the rule, the release and the soak's start, so a row
due twice lands once. weir reads only the waiting rule for it, and that
rule moves the waiting signal: a join into its item, or a drop that
says the publisher moved back. So no other rule matches the release a
second time.

This keeps the accepted decision that a rule can wait on the
publisher's run and reads it as facts. It allows a wait for each kind
of update, as Dependabot's cooldown and Renovate's rules do. The
rule's form is `{ installation = "production", soak_time = "2d" }`, and
several installations are written with `all`.

**From the row to the work.** The row only makes headwater due once
more, for one version. millpond's tick, which runs each minute on the
follower's host (built), runs headwater for that version. Its capture
goes the way every release goes (built): weir's rule moves, millpond's
item gathers it and is sent at the rule's window, and the send is a
`flume launch` of the rule's kind, such as `update`, in the follower's
repository. An agent in that place changes the pin, and sluice lands
it. A host that slept runs the row once when it wakes. The publisher's
channel goes another way: the cloud's row starts a GitHub workflow,
which runs `timber follow`.

The person, 2026-12-14: "I think I'm okay with the Mill Pond
recommendation although I'm not sure I understand how that row turns
into a dispatch (some actual execution that gets dispatched)". The
page then showed the path from the row to the work, and the person
approved the page in its review with no comments.

## Decided: a soak counts the versions after it

A run ends at the next version. A repository that lands every day never
gives staging 48 hours on one version, so stable never moves. Kargo's
soak time has the same gap. A version soaks when the installation ran
it, and the versions after it, for the time with nothing undone. Each
later version holds the earlier one's code, so its code kept running.
Stable moves to the newest version that qualifies. Not taken: staging
holds a version until its soak ends, as Amazon's pipelines hold one
change in each stage; or stable moves only after a quiet stretch.

The person, 2026-12-14: "I'm happy with your recommendation for
Section 7."

## The review

The person approved the companion page in Crit on 2026-12-14, with no
comments. The same day, the person accepted in Boom the narrative
`how-a-version-soaks-on-an-installation` and the ten claims that it
includes: the term `soak`, a soak's names in timber and weir, the
requirements that move stable, a soak that counts the versions after
it, the cloud's row for each soak, the canary's wait, a tier's least
soak time, a rule's wait as a row in millpond, millpond's term `due`,
and the endurance run that replaces the cloud's load-test soak.

## Where I read it, 2026-12-14

- Boom, the drive's claims on soaks, channels, follows, alarms and the
  policy library.
- `design/timber`, `design/weir`, `design/millpond` and
  `design/headwater` statements in this repository.
- GitHub main of timber, boomdrive-cloud and boomdrive, and boomdrive's
  bolt branch for the policy library's `policies/README.md` and
  `policies/format/1.schema.json`.
- timber's and weir's held changes on this soak.
