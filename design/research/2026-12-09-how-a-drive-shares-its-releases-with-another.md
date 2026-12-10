# How a drive follows another drive's releases

A research talk, 2026-12-09, held with the person by the design agent's
researcher. The design, with its diagrams and console mockups, is on
[following another drive's releases](2026-12-09-how-a-drive-shares-its-releases-with-another.html):
open it in a browser.

## What this designs

One drive publishes releases through timber. Another drive's
repositories pin them, or its managers want their notes. The link runs
from timber's store of the publishing drive, the output, to headwater
in the following drive, the input. Making the link sets up everything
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
Boom, on 2026-12-09.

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

## 1. A drive, and the stores of its tools

A drive is what a person gets a grant on: its repositories, its people
and its hosts. Each tool keeps a store of its own for the drive, and
the cloud syncs each store to the drive's hosts. A grant opens the
whole drive to a person. A link opens one store, timber's, read only,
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
  bt -- "link, read only" --> ah
  ah --> am
```

| | A grant | A link |
|---|---|---|
| Given to | a person, or a role in the account | another drive, and only its headwater |
| Opens | the whole drive, every store, as the role allows | timber's store, read only |
| Reads | everything the drive's page and console show | for each linked repository: its versions, its channels with every signed move of them, and each version's notes |
| Never reads | | the inbox, the plan, the board, the machines, the other tools' stores |

So the drive stays whole and private, and one tool's output reaches one
tool's input. The link is to timber and not to the drive: a drive that
follows gets releases, and nothing else of the drive it follows.

## 2. The flow, from a merge to an update

```mermaid
flowchart LR
  M["merged"] --> V["crew 0.70.0"] --> B(("beta"))
  Y["your yes"] --> S(("stable"))
  B -.-> S
  S --> T[("timber's store")]
  T -- link --> H["headwater asks"]
  H --> C["a capture"] --> R["a rule"]
  R --> U["update each pinning repository"]
  R --> N["notes to a project's managers"]
```

| Step | State |
|---|---|
| timber publishes a merge as a version, beta moves to it, your yes moves stable | built |
| Each version, each signed move and each version's notes are timber's store for the drive | decided, accepted; not built |
| headwater asks the cloud for a linked repository's channel: its version, the signed moves and the notes | proposed |
| Each version newer than a pin is one capture in the following drive, with the publisher's facts | decided, accepted |
| A rule updates each pinning repository, or sends the notes to a project's managers | decided, accepted |

timber on a host stays the command line for that host's own checkouts.
The link reads the cloud's copy, which holds what timber on a host
never sees: another drive's channels, signed moves and notes.

## 3. Making a link: one choice, one yes

1. On the console's Sources page of the following drive, the person
   who keeps it picks *Follow releases*, then a drive of the account or
   a public repository on timber.dev, and a channel: stable unless they
   pick beta.
2. The console answers no decision, and adding a source is work a host
   does. So the pick raises one card on the following drive's rail:
   "Follow boomdrive's stable releases?"
3. The yes sets everything up. The cloud keeps the link. The host that
   runs the drive's sources records the settings with the new source,
   and they sync to every host of the drive. headwater reads the link
   for which packages come from where.

| Set up by the yes | Where | State |
|---|---|---|
| The link: afterthought follows boomdrive's repositories on stable | the cloud, beside the account's grants | proposed |
| A source, with its host and schedule | the following drive's millpond settings | proposed: added on a card's yes; settings recorded on a host are built |
| Which packages headwater asks the cloud for | read from the link | proposed: no repository file changes; today each repository's `.config/headwater.toml` names them |
| Rules | none new: the drive's rules already match a release's facts | decided, accepted |

The settings after the yes; the `follows` line is new:

```toml
# afterthought's millpond settings
[adapters.boomdrive-releases]          # added by your yes on the card
host     = "deneb"
schedule = "*/30 * * * *"
follows  = { drive = "boomdrive", channel = "stable" }   # every repository the link names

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
| crew to Willdan's drives, in another account | crew is public | yes, with no grant |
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

## 6. What timber.dev can do that a package registry can't

A registry answers which versions exist. timber's store answers who
said yes, where each version runs, what changed and what was taken
back, and a link carries that to every drive that follows. Each is
proposed:

| timber.dev | A package registry |
|---|---|
| A following drive takes what a person said yes to on stable, signed by their passkey | the newest version, or a tag anyone with publish rights moves |
| The following side checks every signed move of the channel before its pin moves | provenance of the build at most, nothing of the promotion |
| Moving stable back moves every following drive's pin back | a deprecation warning |
| Each version's notes reach the following drive's managers, one page a week | a link to a changelog, if the publisher wrote one |
| "boomdrive's production has run 0.70.0 for 3 days" is a fact a rule can test | nothing of whether the publisher runs it |
| A website, a service or a deploy has channels a drive can follow | packages only |

One more is for later, inside an account only: each following drive's
result comes back to the publisher, so a version can wait on stable
until the drives that use it have taken it on beta. Which accounts get
each of these is the cloud's own matter, kept in its private
repository.

## 7. Every drive on one cloud

Every drive lives on production, the boomdrive drive among them, so a
link never crosses between staging and production.

- The boomdrive drive moves to production with willdan, afterthought
  and madswan, each once its work on staging has drained.
- The card that moves the cloud's production sits on the boomdrive
  drive's page, now on production. When production is down, you move it
  from your Mac with `timber promote` and `gh workflow run`, as the talk
  of 2026-12-07 decided.
- What staging holds is open. The nearest choice from 2026-12-07 is a
  small test drive that a few places run through each version before
  your yes.

## What it takes

Each is proposed, for the design agent to turn into records and units:

- **the family's tools:** each publishes through timber from CI on main,
  with a policy naming who says yes to stable. Until then a release is a
  git tag, and no drive has a stable to follow.
- **timber:** timber's store for each drive, already on the road; how
  long each version has run on each environment, as a fact a follower
  can read.
- **boomdrive-cloud:** the link, kept beside the grants; *Follow
  releases* on Sources and its card; *Who can follow* on a private
  repository's Releases page; answering a host of the following drive
  with a linked repository's channels, signed moves and notes.
- **headwater:** its timber lookup asks the cloud for a linked
  repository, with the host's own attachment, and still asks timber on
  the host for the host's own checkouts; which packages are linked, read
  from the link. This closes the question in its statement's section 10.
- **millpond:** a source added on a card's yes; `follows` in its
  settings.
- **weir:** rules that test the publisher's facts: who moved the channel,
  a move back, how long the publisher has run it.
- **ops:** the boomdrive drive drained on staging and added on
  production, with the other drives; what staging holds, once decided.

## Open

1. Option A as drawn in part 4: public repositories open to any drive,
   private ones through a grant to a named drive of one account.
2. Whether a link shows where the publisher runs each version, or only
   how long it has run.
3. What staging holds, now that no real drive lives there.
4. Which of part 6's capabilities belong to timber.dev's first version.

## What was decided

Each decision below is the person's, made in this talk on 2026-12-09.
The design agent records each afterwards where it belongs.

1. **Every drive lives on production, the boomdrive drive among them,
   and staging holds something else.** This takes back decision 3 of
   the talk of 2026-12-07, that the boomdrive drive stays on staging.
   The person: "I think we can move everything, keep everything on
   production, and set something else up on staging. I don't know that
   we have to build boomdrive on staging. We can back out of that
   decision."
2. **The link runs from timber's store of the publishing drive to
   headwater in the following drive, and making it sets everything up.**
   timber on a host stays the command line for that host's own
   checkouts. The person: "If you connect drives, you're not necessarily
   connecting a package manager to a dependency file automatically but
   you are connecting Timber on the output to Headwater on the input on
   the drives. We want that connection to be automated."
3. **Who may follow: option A, the person leaning, to confirm on the
   design page.** The person: "I think A probably makes sense."
