# How a drive follows another drive's releases

In Boom, a *link* is one hop of the lineage, so this page calls one
drive's connection to another's releases a *follow*.

A research talk, 2026-12-09, held with the person by the design agent's
researcher. The design, with its diagrams and console mockups, is on
[following another drive's releases](2026-12-09-how-a-drive-shares-its-releases-with-another.html):
open it in a browser.

## What this designs

One drive publishes releases through timber. Another drive's
repositories pin them, or its managers want their notes. The follow runs
from timber's store of the publishing drive, the output, to headwater
in the following drive, the input. Following sets up everything
between them: the following drive's source, the packages headwater asks
for, and nothing its rules don't already do.

The millpond talk proposed this carrier in Boom and withdrew it, so that
this talk could settle how a share is made and managed, and whether the
link is to timber or to the drive (Boom:
`a-drive-reads-another-drives-publishes-through-headwater`, withdrawn).
headwater's statement leaves the same question open in its lookups
table and its questions section.

## Where things stand

Read on GitHub's main of timber, headwater, millpond, weir and
boomdrive-cloud, in this repository's statements and research, and in
Boom, on 2026-12-09; Boom and boomdrive-cloud read again on 2026-12-13.

| What | State | Where it was read |
|---|---|---|
| Each tool keeps its own store for each drive, and the tools meet by calls and signed links | decided, accepted | Boom: `each-tool-keeps-its-own-store-for-each-drive` |
| A tool's store syncs only through Boomdrive Cloud | decided, accepted | Boom: `a-store-syncs-only-through-boomdrive-cloud` |
| timber's records are timber's store for a drive in the cloud, and timber.dev is a way into that cloud | decided, accepted; not built | Boom: `timber-dev-is-a-way-into-the-same-cloud` |
| A version carries its notes, made once from what merged | decided | timber's statement (`design/timber/requirements.md`, 134) |
| timber publishes a merge as a version, moves beta to it, and a signed promotion moves stable | built | timber `README.md` |
| No repository of the family publishes through timber yet; a release is a git tag pinned in each flake | built | main of flume, crew, boomdrive, headwater, weir and timber |
| headwater's timber lookup asks timber on its own host, at `127.0.0.1:7420`, for repositories checked out there | built | headwater `crates/headwater-lookups/src/timber.rs`; timber's statement, 132 |
| Each release newer than a pin is one capture, naming each repository of the drive that pins it | decided, accepted | Boom: `a-releases-capture-names-each-repository-of-the-drive-that-pins-it` |
| A rule updates each repository that pins a release, or sends a week's notes to a project's managers | decided, accepted | Boom: the narrative `a-release-goes-down-to-each-pin-and-up-to-each-manager` |
| A rule's release update carries no intent and merges with no agent | decided | the millpond talk, 2026-12-09 |
| A drive's settings are the newest `SettingsSet` of millpond's store, recorded on a host | decided, accepted; built | Boom: `millponds-settings-are-the-newest-settingsset-of-its-store` |
| A person reaches a drive only through a grant on it; accounts are sealed from each other | decided, accepted | Boom: `a-member-reaches-a-drive-only-through-a-grant`, `grant-access-per-drive-within-a-sealed-customer-account` |
| The console answers no decision; an act a host must do raises an item on the rail | decided, accepted | Boom: `the-console-answers-no-decision` |
| crew, flume and the family's other tools are public repositories | built | GitHub |
| Every promotion passes one gate: required checks, a policy of `auto` or `manual`, and approvers | decided, accepted | Boom: `every-tools-policy-spells-a-gate-with-require-policy-and-approvers` |
| Test drives on staging hold no data a member keeps, so a change that breaks their data costs a reset | decided, accepted | Boom: `staging-test-drives-hold-no-data-a-member-keeps` |
| No test drive, and no data to set one up, exists in the cloud yet | built: none | boomdrive-cloud main |

## 1. A drive, and the stores of its tools

A drive is what a person gets a grant on: its repositories, its people
and its hosts. Each tool keeps a store of its own for the drive, and
the cloud syncs each store to the drive's hosts. A grant opens the
whole drive to a person. A follow opens one store, timber's, read only,
to one tool of another drive, headwater.

```mermaid
flowchart LR
  subgraph ACC["one account"]
    subgraph BD["boomdrive"]
      bf["flume"]; bs["sluice"]; bb["boom"]; bm["millpond"]; bh["headwater"]; bt["timber"]
    end
    subgraph AT["afterthought"]
      ah["headwater"]; am["millpond"]; af["flume"]; as["sluice"]; ab["boom"]; at["timber"]
    end
  end
  bt -- "follow, read only" --> ah
  ah --> am
```

| | A grant | A follow |
|---|---|---|
| Given to | a person, or a role in the account | another drive, and only its headwater |
| Opens | the whole drive, every store, as the role allows | timber's store, read only |
| Reads | everything the drive's page and console show | for each followed repository: its versions, its channels with every signed move of them, and each version's notes |
| Never reads | | the inbox, the plan, the board, the machines, the other tools' stores |

So the drive stays whole and private, and one tool's output reaches one
tool's input. A drive follows timber's store and not the drive: a drive that
follows gets releases, and nothing else of the drive it follows.

## 2. The flow, from a merge to an update

```mermaid
flowchart LR
  M["merged"] --> V["crew 0.70.0"] --> B(("beta"))
  Y["your yes"] --> S(("stable"))
  B -.-> S
  S --> T[("timber's store")]
  T -- follow --> H["headwater asks"]
  H --> C["a capture"] --> R["a rule"]
  R --> U["update each pinning repository"]
  R --> N["notes to a project's managers"]
```

| Step | State |
|---|---|
| timber publishes a merge as a version, beta moves to it, your yes moves stable | built |
| Each version, each signed move and each version's notes are timber's store for the drive | decided, accepted; not built |
| headwater asks the cloud for a followed repository's channel: its version, the signed moves and the notes | decided, accepted; not built |
| Each version newer than a pin is one capture in the following drive, with the publisher's facts | decided, accepted |
| A rule updates each pinning repository, or sends the notes to a project's managers | decided, accepted |

timber on a host stays the command line for that host's own checkouts.
The follow reads the cloud's copy, which holds what timber on a host
never sees: another drive's channels, signed moves and notes.

## 3. Following a drive: one choice, one yes

1. On the console's Sources page of the following drive, the person
   who keeps it picks *Follow releases*, then a drive of the account or
   a public repository on timber.dev, and a channel: stable unless they
   pick beta.
2. The console answers no decision, and adding a source is work a host
   does. So the pick raises one card on the following drive's rail:
   "Follow boomdrive's stable releases?"
3. The yes sets everything up. The cloud keeps the follow. The host that
   runs the drive's sources records the settings with the new source,
   and they sync to every host of the drive. headwater reads the follow
   for which packages come from where.

| Set up by the yes | Where | State |
|---|---|---|
| The follow: afterthought follows boomdrive's repositories on stable | the cloud, beside the account's grants | decided, accepted; not built |
| A source, with its host and schedule | the following drive's millpond settings | decided, accepted: added on a card's yes; settings recorded on a host are built |
| Which packages headwater asks the cloud for | read from the follow | decided, accepted: no repository file changes; today each repository's `.config/headwater.toml` names them |
| Rules | none new: the drive's rules already match a release's facts | decided, accepted |

The settings after the yes; the `follows` line is new:

```toml
# afterthought's millpond settings
[adapters.boomdrive-releases]          # added by your yes on the card
host     = "deneb"
schedule = "*/30 * * * *"
follows  = { drive = "boomdrive", channel = "stable" }   # every repository the follow names

[[rules]]                              # already there: the family's releases update at once
name   = "family"
when   = { fact = "identity", contains = "pkg:github/boomdrivedev/" }
kind   = "update"
repositories = "pinning"
window = "*/10 * * * *"
```

## 4. Who may follow: the repository's own visibility

A public repository's releases are as open as its code: any drive, in
any account, follows them with no grant, as anyone installs a public
package. A private repository's releases are followed only through a
grant to a named drive of the same account, which the publisher gives
and removes on the repository's Releases page, under *Who can follow*.
Accounts stay sealed.

| Case | How it follows | Works |
|---|---|---|
| crew to afterthought | crew is public; both drives on production | yes |
| crew to a client's drives, in another account | crew is public | yes, with no grant |
| acme's team drives to acme's manager's drive | private; a grant to the manager's drive | yes |
| acme's private library to another account's drive | | no: accounts are sealed |

The publisher of a private repository sees each drive it named and the
version that drive runs. The publisher of a public repository never
learns who follows.

## 5. When you take a release back

A move back on stable is a signed move like any other. It reaches every
following drive at its next read, and each drive's rule moves its pin
back with no agent. One version back is always safe (Boom:
`a-release-never-drops-what-the-one-before-reads`). The capture says the
channel moved back, so a rule can test it.

## 6. What moves stable: a promotion policy

The merge queue keeps main moving on light checks. Stable asks for much
more: every targeted suite passes on staging's test drives, the version
runs there for a while with nothing back, and the people the policy
names say yes. Each requirement is a signed claim on the version, so
every following drive reads the same proof.

```mermaid
flowchart LR
  M["main<br/>light checks"] --> B(("beta"))
  B --> ST["staging's test drives<br/>empty · busy · broken"]
  ST --> T["suites passed"]
  ST --> R["ran 48 h, nothing back"]
  Y["2 of 3 said yes"]
  T --> S(("stable"))
  R --> S
  Y --> S
  S --> P["production"]
  S -.-> F["following drives read it"]
```

| Requirement | What it is on the version | State |
|---|---|---|
| A person's yes | a promotion signed by their passkey | decided: timber's statement, an approval is a promotion; the passkey line is not built |
| Several people's yes, such as two of three | an approval from each, attached to the version before the move | decided, accepted; not built: today one yes moves the channel, and nothing countersigns it |
| A suite passed on an environment | an in-toto Test claim naming the suite, the environment and the version's digest, signed by the job that ran it | decided: a channel's line adds a claim its versions must carry, and in-toto's Test is timber's test claim |
| Ran on an environment for a time, with nothing back | the environment's reports, and no failed deploy or move back since | decided, accepted; not built: a channel already moves once named environments report running a version; the time is new |
| The merge queue's checks | sluice's signed verdicts, attached when the version is published | decided: timber's statement |
| Later: following drives took it on beta | each following drive's result | proposed, later |

The policy, in the publishing repository's timber file, in the one
gate every promotion passes: required checks, a policy of `auto` or
`manual`, and approvers. Once every requirement holds, the policy moves
stable and names each claim as the cause; where the last requirement
is a person's yes, their passkey signs the move. The keys are a sketch:
the person settles them on the draft documentation.

Every key below is built on timber's main except the two marked new:

```toml
# crew/.config/timber.toml
[signers.qa]                     # the job that runs the regression suites on staging
workflow = "https://github.com/boomdrivedev/crew/.github/workflows/staging-suites.yml@refs/heads/main"
kinds    = ["test"]

[signers.staging]                # the host that applies crew to staging and reports what runs
ssh   = "ssh-ed25519 AAAA… staging"
kinds = ["report"]

[installations.crew.staging]
channel = "beta"                 # deploys each new version to staging's test drives

[channels.crew.stable]
policy    = "manual"
bound_to  = "beta"
approvers = ["chuck", "amy", "sam"]
approvals = 2                    # new: how many of them (part 6, below)
require   = [
  { kind = "test", check = "regression", installation = "staging", signers = ["qa"] },
  { kind = "report", installation = "staging", signers = ["staging"] },
]
# new: the 48 hours with nothing back has no key yet
```

### How many approvers say yes

The one gate names who may say yes, and stable's policy asks for a
number of them. The number belongs to the gate, so that any gate can
ask for it: a branch that wants two reviewers takes the same setting
as stable.

| Where the number lives | What it costs |
|---|---|
| **On every gate, one unless set** | One setting reads the same in sluice and timber. sluice counts approvals as timber does. |
| On a channel only | sluice stays as it is. A branch that wants two reviewers has no way to ask. |

Today one approval from any of `approvers` passes either gate.
Each file below is built on its tool's main; the `+` lines are new.

**On every gate, one unless set:**

```diff
 # crew/.config/timber.toml
 [channels.crew.stable]
 policy    = "manual"
 bound_to  = "beta"
 approvers = ["chuck", "amy", "sam"]
+approvals = 2

 # crew/.config/sluice.toml
 [branches.main]
 require   = ["#check-static", "#check-binary"]
 policy    = "manual"
 approvers = ["member-7f3a", "member-91c2", "member-c044"]
+approvals = 2

 [branches.main.pull_requests]
 reviews = 1          # built: GitHub's approving reviews on a pull request
```

**On a channel only:** the same timber lines, and sluice refuses
`approvals`. A branch that wants two people's yes has only
`pull_requests.reviews`, which counts GitHub's reviews and so works
only on a branch that takes pull requests.

**My proposal: on every gate, one unless set.** It keeps the gate one
shape, which the person asked for on 2026-12-11, and costs sluice one
count it already makes for one approval. sluice's `reviews` stays: it
counts GitHub's reviews, and `approvals` counts the drive's own.

The card on the publishing drive's rail lists each requirement, met or
waiting: "regression passed on staging, ran 48 h, chuck said yes; one
more yes: amy or sam".

| How a requirement is modelled | What it costs |
|---|---|
| **A. A closed list of kinds: approvals, a test, ran for, a claim** | Each kind maps to a claim timber already checks, and the card shows each one met or missing. A new kind is a change to timber. |
| B. weir's rules, the language millpond's rules use | One language on both sides of a follow. timber takes weir's crate, and timber.dev's users learn a rule language. |
| C. A general engine, CEL or Rego over the claims | Anything can be written. A second language to review, and the card can only say the policy failed, not which part. |

**Decided: A,** the researcher's recommendation, which the person
accepted in Boom. The card says exactly what stable waits on, every
requirement is a claim a following drive can check, and the kinds
cover what was asked: one or several people, a suite on a QA
environment, and time with nothing back.

## 7. A manager's reports: a morning snapshot and a weekly newsletter

A manager's drive follows its team drives. Two rules turn what arrives
into reports: a snapshot each working morning and a newsletter each
Monday. An agent writes each as one page, and a
card on each manager's rail opens it.

```mermaid
flowchart LR
  L["follows bring each version<br/>notes, channel, where it runs"] --> W["a window closes<br/>08:00"]
  W --> D["flume runs digest<br/>snapshot or newsletter"]
  D --> H["one page<br/>lands nothing"]
  H --> C["a card for each manager"]
```

```toml
# acme-exec's millpond settings
[adapters.team-releases]
host     = "deneb"
schedule = "0 * * * *"
follows  = [{ drive = "acme-web" }, { drive = "acme-mobile" }, { drive = "acme-platform" }]   # new

[[project]]
name         = "Initech migration"
managers     = ["Raj Patel"]
repositories = ["acme/infra"]

[[rules]]
name       = "morning-snapshot"
when       = { fact = "source", is = "publish" }
kind       = "digest"
params     = { shape = "snapshot" }          # new: what runs where, and what moved since yesterday
empty      = "send"                          # new: a quiet morning still says nothing moved
repository = "acme/handbook"
to         = "project.managers"
window     = "0 8 * * 1-5"

[[rules]]
name       = "weekly-newsletter"
when       = { all = [{ fact = "source", is = "publish" }, { fact = "level", in = ["minor", "major"] }] }
kind       = "digest"
params     = { shape = "newsletter" }        # new: one written page across the week
repository = "acme/handbook"
to         = "project.managers"
window     = "0 8 * * 1"
```

| Piece | State |
|---|---|
| A project with its managers; a rule aimed at `project.managers`; the `digest` kind; the digest as a card for each person it is for | decided, accepted: Boom, the narratives `a-project-in-the-drives-settings` and `a-release-goes-down-to-each-pin-and-up-to-each-manager` |
| Each version arrives with where the publisher runs it | decided: the person, in this talk |
| Two shapes of one `digest` kind, picked by `params` | decided, accepted: Boom, `a-digest-kind-writes-one-page-from-a-windows-releases` |
| A rule whose window sends even when nothing matched, for the snapshot | decided, accepted: Boom, `a-rules-window-can-send-when-nothing-matched`; today a window with nothing in it sends nothing |

The console's Rules page lists both reports with when each runs, whom
it goes to, its last issue and how many issues it has; every past issue
stays readable there; a digest lands nothing. On the rail:

- **The morning snapshot**, "Tuesday 9 December: 2 moved since
  yesterday, 1 waits on a yes, production runs acme/infra 3.0.0 since
  Friday", opens to a table of each followed repository: its stable
  version, what production runs and for how long, and what moved since
  yesterday.
- **The weekly newsletter**, "Initech migration, week of 7 December",
  opens to a written page: what shipped, with each version's notes put
  for a manager; what is coming, on beta and waiting for a yes; and what
  was taken back.

## 8. What timber.dev can do that a package registry can't

All six belong to timber.dev, as the person said:

| timber.dev | A package registry |
|---|---|
| A following drive takes what stable's policy accepted: the suites, the time and the people's yes | the newest version, or a tag anyone with publish rights moves |
| The following side checks every signed move before its pin moves | provenance of the build at most, nothing of the promotion |
| Moving stable back moves every following drive's pin back | a deprecation warning |
| A following drive's managers get a snapshot each morning and a newsletter each week | a link to a changelog, if there is one |
| "production has run 3.0.0 for 4 days" reaches each follower, and a rule can test it | nothing of whether the publisher runs it |
| A website, a service or a deploy has channels a drive can follow | packages only |

### The lineage, to program against

```mermaid
flowchart LR
  a["merged"] --> b["checks<br/>sluice's verdicts"] --> c["built<br/>SLSA provenance"] --> d["suites<br/>in-toto Test"] --> e["yes ×2<br/>passkeys"] --> f(("stable")) --> g["runs<br/>reports"] --> h["followers<br/>results"]
```

timber already keeps every step as a signed in-toto claim on the
version's digest: SLSA's provenance for the build, in-toto's Test for a
suite, a promotion for each move (decided: timber's statement, its
claims). timber.dev exposes the whole chain two ways, both decided and
accepted, neither built:

- **Read:** by a digest, a version or a channel, the whole chain, each
  claim with its signer, which anyone can check offline with
  `timber verify`.
- **Subscribe:** each event as it happens, a version published, a claim
  attached, a channel moved or moved back, an environment reporting what
  it runs, sent to a web address or read as a stream.

Who may read or subscribe is the same as part 4. The follow in this
design is one subscriber: headwater, under a grant. A customer's own
deploy job, a security scanner or a dashboard is another. Because the
claims are in-toto's and SLSA's, tools that already read those, such as
GUAC, Sigstore's policy controller and Kyverno, read timber's lineage
with no adapter.

```text
GET https://timber.dev/api/v1/boomdrivedev/crew/channels/stable/lineage

POST https://timber.dev/api/v1/subscriptions
{ "repository": "boomdrivedev/crew", "channel": "stable",
  "events": ["channel.moved", "channel.moved_back"],
  "deliver": "https://deploy.example.com/hooks/timber" }

timber verify crew@0.70.0 --require test=regression,on=staging --require approvals=2
```

Which accounts get each of these is the cloud's own matter, kept in its
private repository.

## 9. Every drive on production; staging holds test drives

- The boomdrive drive moves to production with a client's drive, afterthought
  and madswan, each once its work on staging has drained.
- Staging holds one or more test drives, each set up with its own data,
  such as an empty drive, a busy one and one with a failed deploy, for
  targeted regression suites. Their data is no member's, so a reset
  costs nothing.
- Each new version of the cloud deploys to staging, the suites run
  against the test drives, and their results are the claims stable
  requires (part 6). This is decided and accepted.

### The first test drives

The follow is the new path, and a follow needs two drives. So staging
starts with a pair, each set up from a file of data kept in
boomdrive-cloud's repository and set up again on each deploy:

```mermaid
flowchart LR
  subgraph STG["staging"]
    P["publisher<br/>one repository<br/>stable's policy"] -- follow --> F["follower<br/>one repository<br/>pins it"]
  end
  S["the suite"] -. "publish, move stable" .-> P
  S -. "pin moved? moved back?" .-> F
```

| Test drive | Set up with | What its suite proves |
|---|---|---|
| **publisher** | one repository publishing through timber, with a stable policy and one approver | a version publishes, beta takes it, stable moves on the yes |
| **follower** | one repository pinning the publisher's, and the rule that updates each pinning repository | the pin moves to the new stable, and moves back when stable does |
| later: busy | many repositories, bolts in flight, a full rail | the console and the rail under load |
| later: broken | a failed deploy and a moved-back channel | what a rule and a report do with a failure |

**My recommendation: the pair first.** It proves the follow from one
end to the other, the first time it exists. Each later drive comes
when a suite needs its data.

The settings of the pair. Each key is built on its tool's main unless
marked new; the repository names and the folder are mine.

The publisher's repository, `boomdrivedev/staging-lib`, publishes
through timber like crew, and the suite itself says yes to stable:

```toml
# staging-lib/.config/timber.toml
[[component]]
name    = "staging-lib"
outputs = []
paths   = ["src/**"]
prefix  = "v"

[signers.main]
workflow = "https://github.com/boomdrivedev/staging-lib/.github/workflows/release.yml@refs/heads/main"
kinds    = ["provenance", "promotion"]

[acceptance]
require = [{ kind = "provenance", signers = ["main"] }]

[signers.suite]                  # the suite's own member on staging
passkey = "mbr_suite@boomdrive-staging"
kinds   = ["promotion"]

[channels.staging-lib.stable]
policy    = "manual"
bound_to  = "beta"
approvers = ["suite"]
```

The follower's repository, `boomdrivedev/staging-app`, pins it on
stable:

```toml
# staging-app/.config/headwater.toml
[[timber]]
identities = ["pkg:github/boomdrivedev/staging-lib"]
channel    = "stable"
```

The follower drive's settings: the follow and the rule that updates
the pin.

```toml
# test-drives/follower/millpond.toml, in boomdrive-cloud
[adapters.releases]
host     = "deneb"
schedule = "*/5 * * * *"
follows  = { drive = "publisher", channel = "stable" }   # new

[[rules]]
name       = "staging-lib"
when       = { fact = "identity", is = "pkg:github/boomdrivedev/staging-lib" }
kind       = "boomdrive-update"
repository = "boomdrivedev/staging-app"
priority   = "normal"
```

The cloud's own policy, where the suite's result gates the cloud's
stable:

```toml
# boomdrive-cloud/.config/timber.toml
[installations.control-plane.staging]      # built
channel = "beta"

[signers.suites]                           # new: the job that runs the suites
workflow = "https://github.com/boomdrivedev/boomdrive-cloud/.github/workflows/staging-suites.yml@refs/heads/main"
kinds    = ["test"]

[channels.control-plane.stable]            # new lines
require = [
  { kind = "test", check = "follow", installation = "staging", signers = ["suites"] },
]
```

The suite, on each deploy of beta to staging:

1. Set both test drives back to their files, and both repositories
   back to their first commit.
2. Merge a fix on `staging-lib`; timber publishes `v0.2.0` and beta
   moves.
3. The suite says yes; stable moves to `v0.2.0`.
4. Within ten minutes, `staging-app`'s main pins `v0.2.0`.
5. Move stable back to `v0.1.0`; `staging-app`'s main pins `v0.1.0`.
6. Sign a `test` claim, `follow`, on the cloud's version.

| What the pair costs | |
|---|---|
| Two small repositories under boomdrivedev | made once |
| A runner on deneb for staging's two drives | runs beside production's |
| A test member on staging, whose key the suite's job holds | staging only: no person's key sits in a job |
- The card that moves the cloud's production sits on the boomdrive
  drive's page, now on production. When production is down, you move it
  from your Mac with `timber promote` and `gh workflow run`, as the talk
  of 2026-12-07 decided.

## What it takes

Each is decided and accepted in Boom, and none is built. The design
agent folds each into its statement, and the planner into units:

- **the family's tools:** each publishes through timber from CI on main,
  with a policy naming who says yes to stable. Until then a release is a
  git tag, and no drive has a stable to follow.
- **timber:** timber's store for each drive, already on the road;
  a channel's gate asking for several people's yes, and time on an
  environment; the lineage to read and to subscribe to; where each
  version runs, as a fact a follower reads.
- **boomdrive-cloud:** the follow, kept beside the grants; *Follow
  releases* on Sources and its card; *Who can follow* on a private
  repository's Releases page; the card that shows what stable waits on;
  the Reports list; the test drives on staging and the job that runs the
  suites against them.
- **headwater:** its timber lookup asks the cloud for a followed
  repository, and still asks timber on the host for the host's own
  checkouts; which packages are followed, read from the follow. This closes
  the question in its statement's section 10.
- **millpond:** a source added on a card's yes; `follows` in its
  settings; a window that sends when empty.
- **weir:** rules that test the publisher's facts: who moved the
  channel, a move back, where and how long the publisher has run it.
- **Boomdrive's kinds:** the `digest` kind's two shapes, snapshot and
  newsletter.
- **sluice:** a gate's number of approvals, if the person takes part
  6's proposal.
- **ops:** the boomdrive drive drained on staging and added on
  production, with the other drives; staging's test drives, set up from
  their data files.

## Open

1. Which test drives staging holds first, and the data each is set up
   with. My recommendation: the publisher and follower pair (part 9).
2. Where a gate's number of approvals lives. My proposal: on every
   gate, one unless set (part 6).
3. How a gate names an approver. sluice's `approvers` lists member ids;
   timber's lists names of its own `[signers]` entries, each of which
   names a member's key. One person is written two ways in one
   repository's two files. Found on 2026-12-13 and told to the design
   agent, at the person's ask.

## What was decided

Each decision below is the person's, made in this talk on 2026-12-09.
The person accepted each in Boom, in the two narratives below. The
design agent folds each into its statement afterwards.

1. **Every drive lives on production, the boomdrive drive among them,
   and staging holds something else.** This takes back decision 3 of
   the talk of 2026-12-07, that the boomdrive drive stays on staging.
   The person: "I think we can move everything, keep everything on
   production, and set something else up on staging. I don't know that
   we have to build boomdrive on staging. We can back out of that
   decision."
2. **The follow runs from timber's store of the publishing drive to
   headwater in the following drive, and making it sets everything up.**
   timber on a host stays the command line for that host's own
   checkouts. The person: "If you connect drives, you're not necessarily
   connecting a package manager to a dependency file automatically but
   you are connecting Timber on the output to Headwater on the input on
   the drives. We want that connection to be automated."
3. **Who may follow: option A.** A public repository's releases are
   open to any drive; a private one's only through a grant to a named
   drive of the same account. The person: "I think A probably makes
   sense." (Boom: `who-may-follow-a-repository-is-set-by-its-visibility`)
4. **Stable's promotion takes a policy that can grow: one or several
   people's yes, and suites that pass on a QA environment.** The merge
   queue stays light, and the heavy testing comes before stable. A
   requirement is one of a closed list of kinds, the researcher's
   recommendation in part 6. The person: "It could
   be one person's approval or multiple people's approval. It could be a
   passing test suite, like a check. The idea would be that we have more
   lenient checks in the merge queue to get to main but before we promote
   to stable, we do some very extensive testing in a QA environment."
5. **Staging holds one or more test drives, each set up with its own
   data, for targeted regression tests.** The person: "We should create
   one or more drives that set up different data conditions so that we
   can easily run specific targeted regression tests."
6. **A follow shows where the publisher runs each version, which a
   manager's reports need.** The person: "I think this is important for
   the executive rollup case."
7. **All six capabilities belong to timber.dev, and timber exposes the
   version's signed lineage to read and to subscribe to.** The person:
   "All of them … I was thinking about exposing through Timber, via
   either API or subscription, a richer software attestation lineage
   that could be used and programmed against."
8. **A claim says what a setting does, and the person settles its keys
   and values on the setting's draft documentation.** The settings on
   this page and its design page are sketches; their names wait for that
   review. The person: "it's hard to really get precise at this
   claim/design stage. i think as long as we have a good review step
   where i can see a draft documentation for what the intended configs
   are that is good."
9. **A manager's report covers each project they manage on one page.**
   One window gathers the releases of every followed repository; the
   digest writes a section for each project once, and each manager's
   page holds the sections of their projects. The person asked: "how
   are multiple repos/projects included in a weekly snapshot for
   manager?"; the answer is the researcher's, in Boom.

## In Boom

Two narratives hold the claims, and the person accepted both, with
every claim they include, in one signed act (entry 4611):
`how-a-drive-follows-another-drives-releases`, for the whole system, and
`what-moves-stable-and-what-timber-gives-of-each-version`, for timber.

| Decision | Claim |
|---|---|
| 1, 5 | `every-drive-lives-on-production-and-staging-holds-test-drives` |
| 2 | `a-drive-reads-another-drives-publishes-through-headwater`, `a-follow-reads-releases-and-nothing-else-of-the-drive`, `a-drive-follows-releases-by-one-choice-and-one-yes` |
| 3 | `who-may-follow-a-repository-is-set-by-its-visibility` |
| 4 | `main-lands-on-light-checks-and-stable-takes-the-heavy-testing`, `stable-moves-once-every-requirement-of-its-policy-holds` |
| 6 | `a-follow-carries-where-the-publisher-runs-each-version` |
| 7 | `timber-gives-each-versions-claims-to-read-and-to-subscribe` |
| 8 | `a-settings-names-are-settled-on-its-draft-documentation` |
| 9 | `a-report-holds-a-section-for-each-project-of-its-reader` |

headwater's statement still calls the carrier open (section 10), and
timber's names no count of approvals: both wait for the design agent.
