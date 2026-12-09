# How a drive shares its releases with another

A research talk, 2026-12-09, held with the person by the design agent's
researcher.

## What this designs

One drive publishes a release, and a repository of another drive pins
it. The boomdrive drive publishes crew, and afterthought's swancloud,
which builds afterthought's machines, pins crew's flake. The update
path is decided: a watcher sees the new release, the watching drive's
policy starts an update run, sluice merges the new pin, and timber
publishes the next release. What the watcher reads to see a release
that another drive published, and why it may trust what it reads, is
open. This page designs that.

## The gap in one picture

```mermaid
flowchart LR
  subgraph S["staging cloud"]
    subgraph BD["boomdrive drive"]
      C["crew merged"] --> P["timber publishes 0.70.0"]
      P --> B(("beta"))
      Y["your yes"] --> ST(("stable"))
      ST --> TS[("crew's channel history")]
    end
  end
  subgraph PR["production cloud"]
    subgraph AT["afterthought drive"]
      W["release watcher"] --> I["afterthought's inbox"]
      I --> U["update run moves swancloud's pin"]
    end
  end
  W -. "reads what?" .-> TS
```

The history of each channel, every move of beta and stable, lives in
timber's records for the drive that publishes. Those records sync only
through that drive's cloud. afterthought's machines hold no copy of the
boomdrive drive's records, and the two drives live in clouds that share
nothing.

## Where things stand

Read on GitHub's main of each repository on 2026-12-09 (timber
`ac4e319d`, headwater `32e2674`, boomdrive-cloud `83c5bca67`, crew
`b726947b`, boomdrive `cadbf0f2`, weir `47487cc3`), in this
repository's statements, and in Boom.

| What | State | Where it was read |
|---|---|---|
| A release reaches a machine through each repository that pins it, each moving its pin only once its own checks pass with the release | decided, accepted | Boom: `a-host-takes-a-release-only-through-each-pin-that-gated-it` |
| The watcher sees a release, the drive's policy starts an update run, sluice merges the pin, CI publishes the next release; "a rule in one drive can watch a release of another drive's repository, as afterthought's rule watches crew's releases" | decided, accepted | Boom: the narrative `how-a-set-release-reaches-each-host` |
| A channel's history lives only in timber's records for the publishing drive, which sync through that drive's cloud | decided | timber's statement, C.13 (`design/timber/requirements.md`) |
| Every move of a channel is signed by whoever made it: CI for beta, your passkey for stable | decided | timber's statement, 32 and 97 |
| Each signed move is also attached to the version in the publisher's registry, and travels with the version wherever it is copied | decided | timber's statement, 39, 103 and C.14 |
| A repository that reads another's versions reads them from the registry, and reaches no repository but its own | decided | timber's statement, 113 |
| The registry's packages are public or private as their repository is | decided | timber's statement, C.1; timber record 0040 |
| The watcher reads a channel's head for another repository by asking timber on the same machine, at `127.0.0.1:7420/<owner>/<name>/status.json` | built | headwater `crates/headwater-lookups/src/timber.rs` |
| timber on a machine answers a repository only once a checkout of it on that machine has asked, and answers its channels from that machine's copy of its own drive's records | decided | timber's statement, 60 and 132 |
| What carries a version one drive publishes to a repository of another drive | open: "timber's channel read by the timber lookup, and the control plane's subscriptions" | headwater's statement, section 10 (`design/headwater/requirements.md`) |
| Accounts are sealed from each other; a drive reaches another drive only by a message its records keep, and only within one account | decided, accepted | Boom: `grant-access-per-drive-within-a-sealed-customer-account`, `every-channel-sits-behind-one-seam` |
| No data crosses between staging and production; the boomdrive drive stays on staging and the other drives move to production | decided, accepted | Boom: `each-environment-is-a-sealed-alchemy-stage`; the talk of 2026-12-07 (`2026-12-07-timbers-deploys-channels-and-the-operation-column.md`) |
| Boomdrive Cloud and timber need no part of each other, and meet only on the fingerprints of what they sign | decided, accepted | Boom: `link-boomdrive-cloud-and-timber-by-the-digests-their-claims-name` |
| Signing by a host key or a key in AWS KMS | built | timber `site/src/content/docs/guides/integrations/signers.mdx` |
| Signing with no key to keep, by GitHub's own identity for a CI job | decided, not built | the same page |
| Your yes signed by your passkey | decided, not built: timber's policy file reads no passkey line | timber's statement, 97 and 129; timber `site/` and `crates/timber/src/profiles/policy/` |

So the built path works across two drives only on a machine that keeps
a checkout of the publisher's repository in the publisher's drive.
deneb does, because it serves every drive. A Willdan machine, or a CI
job, does not.

## Four ways to carry a release across

| Way | How it works | What it costs |
|---|---|---|
| **A. Read the publisher's registry, check the signatures** | The watcher reads which version the channel names in the publisher's registry, with the signed moves attached there, and checks each signature against the publisher's signers that the watching repository names. | The watcher sees a move only at its next look, minutes later. Each watching repository names whom it trusts. A private publisher's registry needs a read key on the watching machine. The publisher never learns who watches. |
| B. The cloud carries it | The publisher's cloud sends a message to each drive that follows the channel. | Works only between drives of one account in one cloud. The boomdrive drive is on staging and every other drive is on production, so it fails the first case it is for. A person on their own machine, with no cloud, gets nothing. |
| C. Share the publisher's records | The watching drive syncs a read-only copy of the publisher's timber records. | It hands over every channel, every machine and what each one runs, where the watcher needs one version. It needs a share between drives that no account allows. |
| D. Read git tags or GitHub's releases | The watcher reads the publisher's tags, as it already does for other projects. | A tag is made at each publish, before your yes, so other drives would take what you have not said yes to. Nothing is signed beyond GitHub's own sign-in. It works only on GitHub. |

## Recommendation: A, read the registry and check the signatures

A drive's release reaches another drive the way it reaches anyone: from
the registry, with the signatures that prove which version each channel
names. Your yes on stable is the share. No act of its own shares a
release, and no cloud carries it.

```mermaid
sequenceDiagram
  participant CI as crew's CI
  participant You as you
  participant R as crew's registry
  participant W as afterthought's watcher
  participant In as afterthought's inbox
  CI->>R: 0.70.0, beta moved (signed by CI)
  You->>R: stable moved to 0.70.0 (signed by your passkey)
  W->>R: which version does stable name?
  R-->>W: 0.70.0, with each signed move
  W->>W: check each signature against crew's signers
  W->>In: crew 0.70.0 is newer than swancloud's pin
  In->>In: the policy starts swancloud's update run
```

Why A:

- It is the only way that works for every drive: the same account or
  another, staging or production, Boomdrive Cloud or a person's laptop
  with no cloud.
- timber already writes everything it reads. Each move is signed by the
  person or the job that made it and attached to the version in the
  registry.
- No signature that the watching side does not check moves its pin. A
  registry that answered an old version, or a version nobody said yes
  to, is refused, because the move to it carries no signature from a
  signer the watching repository trusts.
- The cloud and timber stay apart, as decided.

### The configuration

The publisher writes nothing new. crew's timber policy already gives
beta and stable; it names who may say yes to stable, and the signers
that the watching side will check.

```toml
# crew/.config/timber.toml
[signers.ci]                 # crew's CI job, which moves beta on each release
kms = "arn:aws:kms:us-east-1:<account>:key/<id>"
kinds = ["provenance", "promotion"]

[signers.chuck]              # your yes, which moves stable
ssh = "ssh-ed25519 AAAA… chuck"   # your passkey takes this line's place once timber reads one
kinds = ["promotion"]

[channels.stable]
approvers = ["chuck"]
```

The watching repository names what it watches, the channel it follows,
and whom it trusts to move that channel. The first half is the
watcher's file as it is built today; the second half is new.

```toml
# swancloud/.config/headwater.toml
[binding]
release_lookups = ["timber", "github-releases"]

[[timber]]
prefixes = ["pkg:github/boomdrivedev/"]
channel = "stable"

# new: the publisher's signers this repository trusts for each move
[[timber.trust]]
prefixes = ["pkg:github/boomdrivedev/"]
signers = { ci = "kms:arn:aws:kms:us-east-1:<account>:key/<id>", chuck = "ssh-ed25519 AAAA… chuck" }
```

Once timber signs with GitHub's own identity for a CI job, the trust
line names the job, `boomdrivedev/crew`'s main workflow, and no key
passes between drives by hand.

### What it costs

| Cost | Size |
|---|---|
| A move reaches the watching drive at the watcher's next look | the watcher's schedule; five minutes for the family's tools, as the update path already sets |
| Each watching repository names the publisher's signers | one table per publisher; none once CI signs with GitHub's identity |
| A private publisher needs a read key on each watching machine | none for the family: every repository it publishes from is public |
| The publisher cannot see which drives took its release | by design: the watcher tells the publisher nothing |

## Which channel each drive follows

```mermaid
flowchart LR
  T["a tool merged"] --> B(("beta"))
  B --> BD["the boomdrive drive's own repositories"]
  Y["your yes"] --> S(("stable"))
  B -.-> S
  S --> O["afterthought, willdan, madswan, anyone else"]
```

**Recommendation: inside the publishing drive, beta; every other drive,
stable.** The boomdrive drive takes each new version of its own tools
first, on the work that made it, as it does for the cloud on staging.
Every other drive takes only what you said yes to. That matches where
each drive lives: the boomdrive drive on staging, the others on
production.

## When you take a release back

You move stable back from 0.70.0 to 0.69.2. A drive that already moved
its pin to 0.70.0 runs the version you took back.

| Way | What happens |
|---|---|
| **The watcher reports the move back, and the drive's policy moves the pin back** | The signed move back reaches the watching drive like any move. Its update run moves the pin to 0.69.2 with no agent, since one version back is always safe (Boom: `a-release-never-drops-what-the-one-before-reads`). |
| The watching drive keeps 0.70.0 until a fix comes | No machine changes until the next release. Every drive that took 0.70.0 runs it until then. |

**Recommendation: report the move back and let the drive's policy move
the pin back.** Your move back then reaches every drive that took the
release, and each drive's own policy still decides.

## What it takes

Each is proposed, for the design agent to turn into records and units:

- **timber:** a reader outside the publishing drive reads a channel from
  the publisher's registry: the version the channel names and the signed
  moves attached there, each checked against the signers the reader
  trusts. It never goes back past a move it has already read unless a
  newer signed move says so, and it says when it read. This amends
  timber's statement at 60, beside 103 and 113.
- **headwater:** its timber lookup reads that way for a repository of
  another drive, with the trust table; it reports a move of the channel
  behind the pin; section 10's question closes on this page.
- **the boomdrive drive's repositories:** a timber policy in each that
  publishes, naming its signers and who says yes to stable. No
  repository of the family has one yet (read on 2026-12-07).
- **afterthought, willdan and madswan:** the watcher's file in each
  repository that pins the family's tools, following stable and naming
  the boomdrive drive's signers.

## What was decided

The talk is under way. Each decision the person makes is written here
with their words, and the design agent records it afterwards where it
belongs.
