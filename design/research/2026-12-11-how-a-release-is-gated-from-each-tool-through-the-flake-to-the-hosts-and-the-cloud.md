# How a release is gated from each tool through the flake to the hosts and the cloud

A new version of flume, sluice, timber or another tool reaches a host
through the Boomdrive flake, which pins the tool's version, and through
the repositories that pin the flake: crew's flake, then the machines' repository for
your machines, or a host's own repository for another person's Mac. The
cloud moves on its own path, and the schemas it publishes flow to the
tools. This page gives one delivery framework for every gated move in
the family, applies it to the release path and to the schemas, and says
what changes in each repository.

Each step says whether it is **built**, **decided** (by you, or accepted
in Boom, and not built), or **my proposal**. The last section says where
each was read.

## Decided on 2026-12-11

| Question | Your answer | What it settles |
|---|---|---|
| Where the flake's tests run | "sluice merge gate" | The build on three systems and the boot are required checks of the flake's merge gate. timber's beta takes a version only with sluice's signed verdicts of them. |
| Which channel each machine takes | "yes" | Your machines take beta: deneb first, the NixOS box once deneb reports it runs the version. Another person's machine takes stable, on your yes. |
| One yes for crew's and the flake's stable | "crew is going away at some point. these are two different software releases though with separate repos and ci/cd" | Each repository's stable moves on its own approval. When crew goes, hosts pin the flake: your machines its beta, other people's its stable. |
| A member's Mac | "yes, eventually we'll want it pulling from timber/stable. it will take some time to get to this goal though." | The goal is timber's apply of stable once a day on the Mac. Until it is built, you tell the member when to pull. |
| The delivery framework, the schema plan and their examples | "so i think it's perfect." | Every promotion passes one gate of `require`, `policy` and `approvers`; schema sets live on two branches that timber's installations publish; the sections below. |

## Where it stands today

```mermaid
flowchart LR
  tool["a tool<br/>merged, tagged"] -->|"a chore<br/>takes its tag"| flake["Boomdrive flake<br/>each merge is a release"]
  flake -->|"after the release"| boot["boot test<br/>fails · nobody reads it"]
  flake -->|"crew's update"| crew["crew's flake"]
  crew -->|"takes crew"| swan["your machines' repository"]
  swan --> deneb["deneb"] --> box["NixOS box"]
  swan --> macs["your Macs"]
  cloud["Boomdrive Cloud<br/>your Mac applies it"]
  classDef bad fill:#f6dcd8,stroke:#9b2c1f,color:#0e1116
  class boot bad
```

| What | Status | Where |
|---|---|---|
| Each tool tags a release from its main | Built | each tool's release workflow |
| A chore moves the flake to a tool's new tag, merged by sluice, whose check on the flake is the static one alone | Built | boomdrive `.config/sluice.toml` |
| Each merge to the flake's main is a release at once: git-cliff's tag, its notes and `install.sh` | Built | boomdrive `release.yml` |
| At the tag, CI builds every package on three systems, pushes them to the family's cache, and boots NixOS with the flake | Built | boomdrive `cache.yml`, `nix/boot.nix` |
| The boot failed on every release from v0.47.0 to v0.55.6, on a fault of its own | Built | GitHub's runs of `cache.yml` |
| "A box takes only a commit whose boot passed." Nothing reads the boot | Decided, not built | Boom `the-boot-starts-a-place-before-a-set-reaches-a-box` |
| crew's flake takes the flake at a tag, by an update that follows each flake release | Built | crew `flake.nix`; Boom `crew-follows-each-set-release-by-an-update-place` |
| the machines' repository takes crew, and its flake input follows crew's, so one move of crew moves both | Built | the machines' `flake.nix` |
| the machines' deployer gives each machine the newest build: deneb and the Macs at once, the NixOS box after deneb's deploy succeeds, srv on your yes | Built | machines `deploy.6`, `lib/environments.nix` |
| A gate in the machines' repository that held the box on the boot, with one version let through by name | Turned down by you | the machines' record of it, now rejected |
| your machines each follow timber's channel, and the deployer retires | Decided by the machines' design, not built | the machines' timber record of 2026-11-19 |
| The cloud's control plane: staging follows beta, production follows stable on your yes | Decided; the file is written, and no channel moves yet | Boom `staging-follows-beta-and-production-follows-stable`; boomdrive-cloud `.config/timber.toml` |
| Each schema the cloud reads is defined in the cloud and published to `boomdrivedev/schemas`, each version marked beta or stable in a `marks.json` | Built on cloud main `3ac9db7` | boomdrive-cloud `publish-schemas.sh`, spec `published-schemas` |
| weir pins `boomdrivedev/schemas` by commit and reads its marks; no other tool pins it yet | Built | weir `devenv.yaml`, crate `weir-schema` |
| timber: channels, acceptance by signed verdicts, an installation that moves only after named installations report, adapters a repository defines, a GitHub release that follows a channel | Built in timber v0.16.0; the flake carries v0.12.0 | timber specs `policy-file`, `installation-apply`, `adapter-definitions`, `github-release-target` |
| sluice: a check required on each named system, run on GitHub's runners through a pool | Built; the pool's first trial has not passed yet | sluice specs `check-systems`, `actions-pool` |
| headwater follows a timber channel, so a version reaches an update only once it is on the channel | Built | headwater `crates/headwater-lookups/src/timber.rs` |

Only the cloud publishes through timber today. Every other repository
in the chain releases on each merge with no gate after its merge check,
and the one real test of the flake runs after its release with nothing
reading it.

## The delivery framework

### Terms

The framework uses the words of software delivery, each defined once.

| Term | Meaning | Where the family has it |
|---|---|---|
| **Artifact** | An immutable, content-addressed output: whatever is promoted | a commit; a timber version, named by its index digest; a schema set, a commit of `boomdrivedev/schemas` |
| **Promotion** | Moving an artifact into the next place | a merge, a publish to beta, a promotion to stable, a deploy, a pin bump |
| **Gate** | What a promotion requires | sluice's branch policy; timber's acceptance, channel and installation policy; Rollway's bolt |
| **Required checks** | Checks that must pass on the artifact | sluice `required`; timber `require` |
| **Policy** | `auto`: promoted once its checks pass. `manual`: also requires an approval | timber's installations; sluice has `auto` alone; Rollway's held bolt is `manual` |
| **Approvers** | Who may approve a `manual` promotion | timber `approvers` |
| **Approval** | An approver's signed attestation over the artifact's digest | timber's promotion claim (passkey); Rollway's yes on a proposal (key); a bolt's release is unsigned today |
| **Channel** | A named pointer to one artifact, which a consumer follows | timber `beta` and `stable` |
| **Installation** | A running copy that deploys the artifact its channel names | timber `[installations]` |
| **Pin** | A consumer's lock on a producer's artifact, by digest | `flake.lock`, `devenv.lock`, `Cargo.lock` |
| **Dependency channel** | The producer's channel a consumer takes its pins from | headwater `[[timber]] channel` |

### One gate shape

```mermaid
flowchart LR
  a["artifact"] --> c{"required<br/>checks"}
  c -- fail --> x["not promoted"]
  c -- pass --> p{"policy"}
  p -- auto --> ok["promoted"]
  p -- manual --> ap["approval<br/>signed by an approver"] --> ok
```

Every promotion in the family has this gate, and every policy file
spells it with the same three keys:

```toml
require   = [...]        # required checks
policy    = "auto"       # or "manual"
approvers = ["chuck"]    # who may approve, read when the policy is manual
```

An approval names the artifact's digest, so it lets through that one
artifact and no later one. Setting a gate to `manual` needs no
signature, since it only adds a wait; only an approval lets a `manual`
artifact through.

### Every promotion in the family

| Promotion | Artifact | Into | Required checks | Policy | Approval recorded by |
|---|---|---|---|---|---|
| Plan change | a proposal at a revision | the plan | Rollway's own | `manual`, any member | Rollway, signed (built) |
| Merge | a bolt's head commit | main | the branch's checks, in sluice | `auto`; `manual` for a bolt set so | Rollway, signed (my proposal) |
| Publish | a landed commit, built once | the repository's beta | sluice's signed verdicts | `auto` | none: main's CI job signs the move (built) |
| Promote | a version beta held | stable | stable's checks | each repository's choice | timber, signed (built) |
| Deploy | the version a channel names | an installation | the channel's | `auto` or `manual` | timber, signed as a move of the installation's own channel (built) |
| Pin bump | a producer's version on the dependency channel | a consumer's main | the consumer's merge gate | `auto` | none |

### Dependency channels

Each consumer names, for each producer, the channel it pins from.
headwater proposes only that channel's head, and one required check in
the consumer's merge gate, `headwater check`, refuses a pin that its
producer's channel never held. A pin moved by hand passes only if it is
on the channel.

| Consumer | Producer | Dependency channel |
|---|---|---|
| Boomdrive flake | each tool | stable (decided: the set takes only stable) |
| each tool | the schemas | stable |
| crew | Boomdrive flake | beta |
| the machines' repository | crew | beta |
| a member's host | crew, later the flake | stable |

This is how the set tells a tool's stable from its beta: by the tool's
channel, never by a tag. One build per version, tagged `vX.Y.Z`, is
held first by beta and then by stable. A `-beta.N` tag would make a
version stable with no approval, and the stable build would be one no
host ran on beta.

### The same keys in each tool

```toml
# sluice, a branch (my proposal: `required` becomes `require`; policy and approvers are new)
[branches.main]
require   = ["#check-static", "headwater:check"]
policy    = "auto"             # a bolt set to manual in Rollway waits for an approval
approvers = ["chuck"]

# timber, a channel (my proposal: `policy` written out; today `approvers` implies it)
[channels.flake.stable]
require   = [{ kind = "verdict", check = "set:boot", signers = ["sluice"] }]
policy    = "manual"
approvers = ["chuck"]

# timber, an installation (built)
[installations.machines.srv]
channel   = "beta"
policy    = "manual"
approvers = ["chuck"]
```

### A bolt's landing

A held bolt is a merge whose policy is `manual`. Its two events go in
the newest version of Rollway's schema that no stable set holds
(boomdrive-design's ruling, 2026-12-11):

| Event | Fields | Signed |
|---|---|---|
| `BoltPolicySet` | `bolt`, `policy` (`auto` or `manual`), `by`, `at` | no |
| `BoltApproved` | `bolt`, `head` (the commit approved), `by`, `at`, `signature` | yes, as a member's answer to a proposal in Rollway is |

sluice lands a `manual` bolt only at the head an approval names, once
its checks pass, and only where the approval's signer is among the
gate's approvers; work added after it needs a new approval. The approval
is signed and checked as a member's answer to a proposal in Rollway is:
by the member's signing passkey in OpenSSH's `webauthn-sk` form, or by a
security key on a host, each registered in the account's key log
(boomdrive-design's ruling, 2026-12-11). It is signed because every
agent on a host runs as your user: an approval that carries only a name
is one any agent can write. The landing stays sluice's act.

## The release path

```mermaid
flowchart LR
  subgraph T["a tool"]
    tb["beta"] --> ts["stable"]
  end
  subgraph F["Boomdrive flake"]
    fg["merge gate<br/>build ×3 · boot"] --> fb["beta"] --> fs["stable"]
  end
  subgraph C["crew"]
    cb["beta"] --> cs["stable"]
  end
  ts -->|"pin bump"| fg
  fb -->|"pin bump"| cb
  cb --> mine["your machines<br/>deneb, then the box"]
  cs --> member["another person's Mac"]
  fs -->|"GitHub's latest"| inst["install.sh"]
  classDef yes fill:#f0e7cc,stroke:#7d6110,color:#0e1116
  class fs,cs yes
```

| Repository | Merge gate | beta | stable | Pins from |
|---|---|---|---|---|
| a tool | its checks, `headwater:check` | `auto` on each landing | `auto` once its slower suite passes in CI (my proposal) | the schemas' stable |
| Boomdrive flake | build on three systems, boot, `headwater:check` (decided) | `auto` | `manual`, your approval | each tool's stable |
| crew | its checks, `headwater:check` | `auto` | `manual`, your approval | the flake's beta |
| the machines' repository | its checks | `auto`: deneb, then the box `after` deneb | none | crew's beta |
| the cloud | its checks, the schema compare | `auto`, staging | `manual`, your approval, production | none |

Fast checks gate the merge, and a tool's slower suite, which your rule
of 2026-12-03 keeps out of every gate, gates its stable. Your approval
sits where a version reaches other people: the flake's stable, crew's
stable and the cloud's production.

### The flake's gate

Decided: the build on three systems and the boot are required checks
of the flake's merge gate. The Linux checks run on GitHub's runners
through sluice's Actions pool. The boot runs as it does in `cache.yml`:
its NixOS guest under QEMU on GitHub's arm runner, which gives no KVM.
Each check is a moon task of the flake's repository. A tool's pin bump
waits for the gate before it lands: on 2026-12-11 `cache.yml` booted in
4 minutes 34 seconds and built the slowest system in 6 minutes 23
seconds, its jobs side by side.

```toml
# boomdrive/.config/sluice.toml (decided: the checks; the keys are my sketch)
[branches.main]
require = ["#check-static", "set:build", "set:boot", "headwater:check"]
systems_for."set:build" = ["linux-x64", "linux-arm64", "macos-arm64"]
systems_for."set:boot"  = ["linux-arm64"]

# boomdrive/.config/timber.toml (my proposal)
[[component]]
name = "flake"
outputs = ["install.sh"]
prefix = "v"

[signers.sluice]                     # sluice's signer, as the cloud's policy names it
kinds = ["verdict"]
checks = ["set:build", "set:boot"]

[acceptance]
require = [
  { kind = "verdict", check = "set:build", signers = ["sluice"] },
  { kind = "verdict", check = "set:boot",  signers = ["sluice"] },
]

[channels.flake.stable]
policy = "manual"
approvers = ["chuck"]

[installations.flake.github]         # the release install.sh reads as latest
channel = "stable"
target.github_release = { credential = "github", assets = ["install.sh"] }
```

### Your machines and another person's

Decided. your machines follow their repository's beta, and the box
waits on deneb's report, which timber's `after` does:

```toml
# machines/.config/timber.toml, the machines (my proposal for the keys)
[installations.machines.deneb]
channel = "beta"

[installations.machines.box]
channel = "beta"
after = ["deneb"]

[installations.machines.srv]
channel = "beta"
policy = "manual"
approvers = ["chuck"]
```

A machine's deployer reads nothing of the boot and nothing of the cloud.
A version that fails the flake's gate never lands, so crew never pins
it, and the machines' repository never carries it. The queued unit of the machines' repository that would
read the boot has no work left.

### A member's Mac

Decided as the goal: timber's apply on the Mac, once a day, follows
stable, checks the version before it switches, and reports what the Mac
runs. It needs an adapter that sets the Mac flake's input and switches,
and a daily timer. Until both are built, you tell the member when to pull.

```toml
# the member Macs (my proposal)
[installations.crew.member-mac]
channel = "stable"
roster = true                        # each member's Mac joins by itself
target.darwin_flake = {}             # sets the input to the version, then switches
```

## The schemas

### Today

- The cloud defines each schema a tool writes, under
  `workers/control-plane/stores/`, `sockets/` and `calls/`. The build
  lays them into the archive's `schemas/` (`scripts/schemas.ts`), so
  every control-plane version already carries its schema set, inside
  the artifact timber names by digest (built).
- Your deploy from your Mac (`apply.sh`) runs `publish-schemas.sh`:
  a check, the deploy, then one commit on `boomdrivedev/schemas`
  `main`, which writes each schema's `marks.json`: staging's deploy
  marks beta, production's marks stable (built).
- One tree holds both sets, told apart by a file. A beta version is
  rewritten in place on `main`. The mark comes from the stage's name.
  The rule that a stable version never changes is a shell check at the
  deploy, proved by fixture tests in bare git repositories.
- weir pins the repository at `3713d313` and reads `marks.json`. The
  repository holds eight schemas; flume's store v1 to v4 are all stable.

### Two sets, one branch each

The schema set is an output of the cloud. Since the cloud's version
moves from beta to stable, so does its set:

```mermaid
flowchart LR
  src["cloud main"] -->|"gate: stable<br/>versions unchanged"| v["control-plane version<br/>bundle + schema set"]
  v --> b["beta"] --> stg["staging runs it"] -->|"reports"| sb["branch beta"]
  b -->|"your approval"| s["stable"] --> prd["production runs it"] -->|"reports"| ss["branch stable"]
  ss -->|"pin bump"| tool["each tool's main"]
  sb -.->|"a bolt testing<br/>a new version"| wip["a tool's bolt"]
```

- `boomdrivedev/schemas` holds two branches, `beta` and `stable`. Each
  commit on a branch is one whole set: its tree is exactly the
  `schemas/` of one control-plane version, and its message names the
  version and the archive's digest. A branch's history is the line of
  sets it held.
- At any time the head of `beta` is the set staging runs, and the head
  of `stable` is the set production runs. The branch is the mark, so
  `marks.json` goes.
- A pin is a commit, which git addresses by content, and the tool's lock
  holds it with its hash.

### Who publishes a set

Two installations of the control plane, with a repository adapter that
writes a branch. `after` is built: an installation that names it moves
only once the named installations report they run the version, so a set
is published only after a running cloud speaks it.

```toml
# boomdrive-cloud/.config/timber.toml (my proposal)
[installations.control-plane.schemas-beta]
channel = "beta"
after = ["staging"]
target.schemas = { branch = "beta" }

[installations.control-plane.schemas-stable]
channel = "stable"
after = ["production"]
target.schemas = { branch = "stable" }
```

The adapter's apply runs `weir schema publish`, which commits the
version's set onto the branch with the boomdrivedev App's token; its
read runs `weir schema published`, which answers the version the
branch's head names. The keys follow timber's `adapter-definitions`
spec, and the change settles them.

### Each rule, and what enforces it

| Rule | Enforced by | Where it runs |
|---|---|---|
| A stable schema version never changes or goes | `weir schema compare`: each version in the `stable` set is in the candidate, byte for byte | the cloud's merge gate; the first run of production's deploy; `weir schema publish` before it moves `stable` |
| A beta schema version can change | nothing: a beta set is any set staging ran | staging's and test drives' data can break, as you accept |
| A tool's release writes only stable versions | the tool's main pins a commit of `stable` alone | `headwater:check` in the tool's merge gate |
| The flake takes only tools' stable | the flake pins only versions on each tool's stable | `headwater:check` in the flake's merge gate |
| The cloud leads | a set exists only once a cloud ran it | `after` |

The compare runs again at production's deploy for one case the merge
gate cannot see: you promote an older version to stable after a newer
merge changed a beta version that both carry. That version becomes
stable in its older form, and the newer version's promotion would change
it. Production's deploy compares against what production runs, one
deploy at a time, so it refuses that deploy.

A tool writes every version in its pinned set, with no marks to read.
Work on a new version pins `beta` on its bolt and tests against
staging; the bolt merges once the set reaches `stable` and headwater
bumps the pin.

### Changes by repository

| Repository | Adds | Removes |
|---|---|---|
| boomdrive-cloud | the two installations and the `schemas` adapter; the compare as a required check and as the first run of production's deploy | `publish-schemas.sh`, `check-published-schemas.sh`, `test-schema-checks.sh`, the publish step of `apply.sh` |
| `boomdrivedev/schemas` | branches `beta` and `stable`, written only by the boomdrivedev App | `main` and each `marks.json` |
| weir | `weir schema compare`, `publish` and `published` in `weir-schema`, tested in Rust | reading `marks.json` |
| headwater | a lookup for a branch's line, and `headwater check`: each pin is a version its dependency channel held | none |
| each tool | a headwater binding to `stable`; `headwater:check` in its gate | none |

Five accepted or proposed claims change with it:
`each-schema-the-cloud-reads-is-defined-in-the-cloud-and-published`,
`each-tool-offers-only-schema-versions-the-cloud-speaks`,
`flume-events-lists-the-versions-the-cloud-speaks-apart-from-those-its-schema-holds`,
`a-released-schema-version-never-changes` and
`weir-schema-reads-a-published-schemas-marks-and-writes-nothing-from-them`.

## Signing and attestation, with the cloud and without it

You asked for one design of how timber and Boom sign, attest and store
what they sign, in the cloud and in the tools with no cloud.

### Where it stands, 2026-12-11

| What | Status | Where |
|---|---|---|
| A host's key is registered and revoked in the account's own signed log of keys, proved by an RFC 9162 tree | built | boomdrive-cloud spec `account-key-log`, `src/account.ts` |
| A member's signing passkey is registered in that log, signs a Boom act and a Rollway answer itself, and certifies a short-lived key for every other act | decided | Boom `a-members-signing-passkey-is-registered-in-each-accounts-key-log` |
| A Boom act is an OpenSSH signature (`sshsig`) by a security key or a passkey (`webauthn-sk`) | built | Boom `a-persons-act-in-boom-is-an-ssh-signature-by-a-security-key` |
| A Boom person is a member id, checked against the account's key log offline | decided today | Boom `a-person-in-boom-is-a-member-of-the-drives-account` |
| A decision is an in-toto statement in a DSSE envelope, signed by the short-lived key, whose certificate the control plane issues naming the member id | decided, not built | Boom `sign-decisions-as-standard-claims-in-a-chained-log` |
| timber checks a member's move by that certificate and a log entry, under a Sigstore trusted-root file that the repository commits (`[roots]`) | built | timber specs `passkey-signer`, `policy-file` |
| timber checks CI by GitHub's workflow identity under Sigstore's root; a host by its SSH key listed in the policy; KMS by the key's ARN | built | timber specs `workflow-identity-signer`, `host-key-signer`, `key-service-signer` |
| timber's releases, moves and reports are events of timber's store for the drive | built | timber spec `drive-store` |
| timber records, in the git ref `refs/timber/root` beside the tags, which store path a moved repository publishes under, pushed without force as a compare-and-swap | built | timber `crates/timber-core/src/history.rs`; Boom `each-repository-keeps-its-own-root-in-the-store` |
| A drive with no cloud keeps an account of its own, whose key log its store holds | decided today | Boom `a-person-in-boom-is-a-member-of-the-drives-account` |

### What does not fit together

1. **Two anchors.** Boom checks a person against the account's key log.
   timber checks a person against a certificate that the cloud issues,
   under a root file. A key revoked in the log stays good for timber
   until the root file changes.
2. **No check without the cloud.** Only the cloud issues certificates,
   so a drive with no cloud cannot check a member's move in timber.
3. **Two kinds of person signature.** A Boom accept and a bolt approval
   are signed by the passkey or security key itself, with a touch. A
   timber move and a cloud decision are signed by a short-lived key
   that one touch unlocks for a session, which any agent running as you
   can use until it lapses.

`refs/timber/root` is no part of this. It names which store path a
moved repository's records live under, so timber reads it to find the
store, and it cannot live in the store it points to. It stays, as a
pointer beside the tags.

### timber is the root

You set the frame on 2026-12-11: timber is the root of signing, of
attestation and of the chain of each act's lineage. timber is sold on
its own, and Boomdrive builds on it, so Boomdrive has no signing of its
own. The key log belongs to timber's domain, and Boomdrive inherits it.

An agent argued against two drafts of this design on 2026-12-11. This
is the design with its fixes.

```
a trust domain (a Boomdrive account, or a local domain that `timber init` makes)
   writes each key event once, and proves it
        │ copied, with its proof, into each drive it reaches
        ▼
each drive's timber store: its publishes, moves and reports, and the keys of whoever may sign in that drive
        ▲ every tool checks a signature here: Boom, Rollway, timber, the cloud's decisions
        │ a revocation is also written into each store that judges a signature
Boom's store · Rollway's store · timber's store, of the same drive
```

1. **One store.** timber keeps its one store per drive. Its key events
   sit there beside its publishes, moves and reports: the keys of each
   principal who may sign in that drive. Boom and Rollway keep no keys.
2. **Identity lives in the trust domain; keys are stored per drive.**
   A principal belongs to a trust domain: a Boomdrive account, or a
   local domain. The domain writes each key event once. Boomdrive's
   Account keeps the domain's log, as built, and copies each event into
   the timber store of every drive that the membership, share or attach
   reaches, through an outbox that retries.
3. **Each copied key event proves itself.** A host can push to timber's
   store, so a key event counts only with its proof: the Account log's
   inclusion proof and signed head, or, with no cloud, an owner's
   signature.
4. **A revocation is ordered where it is judged.** The domain writes a
   revocation into each store of the drive that judges a signature:
   timber's, Boom's and Rollway's. An act counts only where its own
   store ordered it before the revocation. A registration needs no such
   copy: the act signs the key-chain head that it read, and that head
   holds the registration.
5. **The domain is pinned in the repository.** A principal's id is the
   digest of its first key event. A policy names the domain by the
   digest of its first entry, landed through the merge gate, so the git
   remote witnesses it:

```toml
[roots.boomdrive]
domain = "sha256:4c1f…"            # the digest of the domain's first entry

[signers.chuck]
key   = "p_7Q2c…@boomdrive"        # the principal's id, in that domain
kinds = ["promotion"]
```

6. **A person signs every act with the key itself.** Each act of a
   person is an OpenSSH `sshsig` with the presence flag: over the act's
   bytes in Boom and Rollway, and over the DSSE encoding of an in-toto
   statement in timber and the cloud. No session key signs for a
   person. Short-lived certificates stay for machines: CI under
   Sigstore, as built. A touch proves that a person was present, not
   what they were shown.
7. **One key works in every tool.** Each tool takes a passkey
   (`webauthn-sk-ecdsa-sha2-nistp256`) and the security keys
   (`sk-ecdsa-sha2-nistp256`, `sk-ssh-ed25519`).
8. **Each principal's key events form their own chain.** An export
   carries one principal's chain, which proves that no revocation came
   after a signature, without anyone else's keys.

### Without the cloud

| | With the cloud | Without the cloud |
|---|---|---|
| The trust domain | the Boomdrive account | a local domain that `timber init` makes, pinned in `[roots]` |
| Where the keys are checked | the drive's timber store | the `local` drive's timber store |
| A key event's proof | the Account log's inclusion proof and signed head | an owner's signature |
| Owners | the account's owners | the principals that the first entry or an owner's entry names |
| A person signs with | a passkey or a security key | a security key; a passkey works only on the site that made it |
| A public witness | the cloud posts each signed head | the git remote that holds the pinned domain |
| Joining the cloud | none | the owner's key signs a mapping of each local principal to a member, which counts once that member's cloud key signs it too; the `local` stores move whole |

A shared-in member from another account is registered in the drive
when the share reaches it. Both the drive's owner and the member
revoke the member's keys there.

### What it changes

Accepted claims: `sign-decisions-as-standard-claims-in-a-chained-log`,
`a-member-signs-with-a-short-lived-key-on-their-device`,
`signing-identities-are-events-in-the-same-log`,
`the-chain-head-is-anchored-in-a-public-log`,
`a-members-signing-passkey-is-registered-in-each-accounts-key-log`,
`a-yes-that-moves-a-channel-is-the-members-signed-ask`,
`a-change-to-who-signs-a-persons-move-counts-once-an-approver-signs-it`,
`a-customer-exports-and-verifies-their-drive-offline`,
`timber-needs-no-part-of-the-cloud-and-the-cloud-signs-no-timber-claim`,
`a-person-in-boom-is-a-member-of-the-drives-account`,
`a-persons-act-in-boom-is-an-ssh-signature-by-a-security-key` and
`boom-keeps-the-persons-key-in-its-own-settings`; Rollway's two
proposed key claims. Built: timber's `passkey-signer` and `[roots]`,
the cloud's `timber-store` (who writes it) and `account-key-log`.

## timber on its own: two consoles, a ledger, and where a key is made

On 2026-12-12 you asked for timber to stand on its own in the cloud,
as it does on a host:

- app.timber.dev draws a console of timber's alone.
- Boomdrive opens timber in a tab of its own.
- timber holds the signing keys, so Boomdrive's first run registers a
  key in timber.
- timber's store is a ledger, an object of timber's that a drive binds.

An agent argued against each idea. This section gives the design that
holds up.

![A ledger in each way timber runs: with no cloud, timber alone in the cloud, and under Boomdrive](2026-12-11-release-gating-figures/a-ledger-in-each-way-timber-runs.svg)

### Where it stands, 2026-12-12

| What | State |
|---|---|
| One Worker answers at app.boomdrive.dev and app.timber.dev. A sign-up at app.timber.dev starts its account on timber's Free plan. Each product's pricing is at `/pricing` of its address. | built |
| The page picks its sections by the account's plan, never by the address. So an account on Boomdrive's plan sees Boomdrive at app.timber.dev. | built |
| timber's console holds Releases, Waiting on you, Environments, History, and Signers and policy, for an account on timber's plan. A Boomdrive account sees the same pages under Releases (`timber-dev-is-a-way-into-the-same-cloud`). | decided, not built |
| A timber-only account holds drives with timber's store and no other store (the same claim). | decided |
| A signing passkey's site is app.boomdrive.dev, never the other address. A key request at app.timber.dev is refused and sent to app.boomdrive.dev/me (`RELYING_PARTY` in `stages.ts`). | built |
| Signing keys are a section of your profile, `/me` (`your-profile-is-a-page-of-its-own`). | decided |
| A store syncs while `host.toml` names its drive, and the drive `local` never syncs (`a-store-syncs-with-its-object-while-host-toml-names-its-drive`). | decided |

### Two consoles, one app (my proposal)

1. **The address picks the console.** app.timber.dev draws timber's
   console, in timber's brand, for every account. app.boomdrive.dev
   draws Boomdrive's console. Both draw the same page components from
   the one repository, so each page has one copy.
2. **timber's header holds one link.** On a timber plan, it is **Add
   Boomdrive**, to app.boomdrive.dev/pricing. On a Boomdrive plan, it
   is **Open Boomdrive ↗**, to the same account at app.boomdrive.dev.
3. **Boomdrive's top bar holds timber ↗.** It opens the same account
   in timber's console. Each link opens its console in a tab of its own
   name, so a second click goes back to the tab that is open.
4. **Boomdrive keeps no Releases section.** The drive's Operation
   column and its rail still draw timber's records. A yes to a
   channel's move stays one decision: an answer on the rail or in
   timber's Waiting on you answers both.
5. **Each tab holds its own session.** The two addresses share no
   cookie. The second tab signs in through WorkOS, which I expect to
   ask nothing new while the person's WorkOS session stands. A
   sign-out at either address ends both sessions.

```text
app.timber.dev     timber  · Releases  Waiting on you  Environments  History  Ledgers  Keys    Add Boomdrive ↗
app.boomdrive.dev  Boomdrive · Drives  Machines  Repositories  People  Plan  Settings          timber ↗
```

This amends points 2 and 3 of `timber-dev-is-a-way-into-the-same-cloud`
and the built rule that the plan picks the sections.

### A ledger is timber's store, with an id of its own (my proposal)

1. **What a ledger is.** A ledger is timber's store: the chain of its
   signed events, which are key events, publishes, promotions and
   installations' reports. timber already calls its chain of
   promotions the ledger (`the-ledger-is-a-signed-chain-held-behind-a-seam`).
   Boom calls the drive's boom store Boom's ledger
   (`booms-ledger-is-the-drives-boom-store`). In timber's repository,
   the word grows to the whole store, and keeps one meaning there.
2. **Whose it is.** A ledger belongs to one account, or to one local
   trust domain, for life. It needs no drive. A timber-only account
   holds ledgers and no drives.
3. **One drive, one ledger.** A drive binds exactly one ledger, for
   life, and a ledger serves one drive at most. A new drive makes its
   ledger, or binds a ledger of its account that serves no drive. So an
   account that starts on timber keeps its ledger and its history when
   it adds Boomdrive.
4. **In the cloud.** A ledger is one object, as each store is. The
   Account copies each key event, with its proof, into each ledger
   that a member's role or a share reaches.
5. **Not taken: one ledger for several drives.** A person shared into
   one drive would be registered in the ledger, so they could sign in
   the other drive and read its releases. One object would also hold
   two drives (`each-store-of-a-drive-is-one-durable-object`). An
   account with several drives has one ledger for each.

timber takes its ledger from `--ledger`, else `TIMBER_LEDGER`, else the
ledger that the host's drive binds, else `local`. It keeps the ledger's
store in `stores/timber_<ledger>/`.

```console
$ timber ledger list
NAME        ID          DRIVE
boomdrive   lg_4k2p…    boomdrive
tools       lg_9q7c…    (none)
$ timber --ledger tools channels
flume   beta v0.52.0-pre.3   stable v0.51.4
```

### timber alone on a host, the other tools on their own (my proposal)

This is your case. timber keeps the keys, the attestations, the
packages and the releases in the cloud. boom, Rollway, flume and
sluice run on one host with no sync.

1. **The host names a ledger and no drive.** timber's store syncs with
   the ledger's object. boom, Rollway, flume and sluice keep their
   stores under the host's drive `local`, and sync nothing. No plan
   refuses a sync, because the host asks for none.
2. **Each tool checks there.** Each tool checks a signature against
   the host's copy of the ledger.
3. **A revocation reaches each judging store.** On this host, timber
   writes each revocation, with its proof, into boom's and Rollway's
   `local` stores. A host may push a copied key event with its proof
   (`a-key-event-counts-only-with-its-domains-proof`).
4. **Two hosts, one ledger.** Each host keeps its own `local` stores,
   and they never meet. When the account adds Boomdrive, the person
   names the one host whose `local` stores move whole into the new
   drive. Each other host keeps its `local` records.

```toml
# <flume's configuration>/accounts/<account>/host.toml
account_id   = "acct_…"
cloud_origin = "https://app.timber.dev"

[[ledgers]]          # timber's store syncs with this ledger
id   = "lg_9q7c…"
name = "tools"
                     # no [[drives]]: boom, Rollway, flume and sluice stay on `local`
```

This amends `a-store-syncs-with-its-object-while-host-toml-names-its-drive`
and `the-account-copies-each-key-event-into-each-drives-timber-store`.

### A signing key is made at timber's address (my proposal)

1. **The key's site.** A signing passkey's site is app.timber.dev. A
   person makes and removes keys in timber's console, at
   `app.timber.dev/me/keys`. Boomdrive's `/me` lists the keys and
   links there.
2. **Boomdrive's first run.** Its step "Your signing key" opens
   timber's key page. That page makes the passkey, registers it in
   the account's key log, and goes back.
3. **A signature asked on Boomdrive's page.** A yes on the rail is an
   example. Boomdrive's page opens a timber window. The window shows
   what the person signs, takes the touch, and gives back the
   `sshsig`. This works in every browser. Chrome 128 and later and
   Safari 18 and later also sign in Boomdrive's page itself, by
   WebAuthn's related origins: app.timber.dev lists app.boomdrive.dev
   at `/.well-known/webauthn`. Firefox has not shipped related origins.
4. **The command line and `boom page`.** These sign with a security
   key, as decided.
5. **The cost.**
   - Each signing passkey made at app.boomdrive.dev is made again at
     app.timber.dev.
   - Staging answers at one address. To test the timber window, it
     needs a second name in a zone of its own account.

### What it changes in Boom

When you rule, these follow. Each cloud part is a claim of its own.

- **New, timber's:**
  - a ledger is timber's store, with an id of its own;
  - timber takes its ledger.
- **New, the cloud's:**
  - a drive binds one ledger for life;
  - the address picks the console;
  - a signing passkey's site is app.timber.dev;
  - a sign-out at either address ends both sessions.
- **Amended:**
  - `timber-dev-is-a-way-into-the-same-cloud`
  - `each-drives-timber-store-holds-the-keys-that-sign-in-it`
  - `the-account-copies-each-key-event-into-each-drives-timber-store`
  - `timber-takes-its-drive-from-drive-timber-drive-or-local`
  - `a-store-syncs-with-its-object-while-host-toml-names-its-drive`
  - `your-profile-is-a-page-of-its-own`
  - `the-ledger-is-a-signed-chain-held-behind-a-seam`
- **The narrative:** `timber-is-the-root-of-signing` gains this figure
  and the case of timber alone.

## Accepted on 2026-12-12

You accepted, in Boom's entry 4550, the version batch, the signing
design and five narratives: `timber-is-the-root-of-signing`,
`every-promotion-passes-one-gate`,
`a-release-reaches-the-machines-through-each-gate`,
`schema-sets-move-from-the-cloud-to-the-tools` and
`the-familys-events-at-work`, with 42 claims. Among them: no file of a
tree carries a version, and git-cliff in timber names and tags each
version; a release commit is git-cliff's option for its changelog;
each drive's timber store holds the keys that sign in it, and a person
signs each act with the key itself; no public design names a client or
a private person, and Boom refuses a version that names one; the
cloud's part of copying keys is a claim of its own.

## The flows, drawn

Each figure is drawn in the style of `the-familys-events-at-work`, one
column per tool, with the tables that each step changes. The same
figures are in Boom's narratives.

![One gate](2026-12-11-release-gating-figures/one-gate.svg)

![Flow 6: work lands](2026-12-11-release-gating-figures/flow-6-work-lands.svg)

![Flow 7: a release reaches an installation](2026-12-11-release-gating-figures/flow-7-a-release-reaches-an-installation.svg)

![A version reaches the set](2026-12-11-release-gating-figures/a-version-reaches-the-set.svg)

![A schema set reaches the tools](2026-12-11-release-gating-figures/a-schema-set-reaches-the-tools.svg)

![A key reaches each drive](2026-12-11-release-gating-figures/a-key-reaches-each-drive.svg)

## What stays and what goes

| Today | With the design |
|---|---|
| The boot test in `cache.yml`, after the release | A required check of the flake's merge gate |
| Each merge to the flake is a GitHub release | Each merge is a version on beta; the GitHub release follows stable, so `install.sh`'s latest is a version your machines ran |
| crew's update takes every flake release | crew pins the flake's beta through headwater |
| the machines' deployer and its wait of the box on deneb | timber's installations, the box `after` deneb |
| A gate in the machines' repository on the boot, one version let through by name | Gone; nothing replaces it in the machines' repository |
| A held bolt, released with a name and no signature | A bolt whose policy is `manual`, landed at the head a signed approval names |
| Schema marks in `marks.json`, written by the deploy's script from the stage's name | Two branches, written by two timber installations after the environment reports |
| The pair of production and the flake | Ends once the flake takes timber v0.16.0 |

## In Boom

You approved the framework and the schema plan on 2026-12-11, with
their examples in `2026-12-11-delivery-framework-examples.md`: "so i
think it's perfect." Three narratives hold the design and its claims,
each with both pages as its origin. You accepted all three, with the
37 claims they include, in Boom's entry 4415 on 2026-12-11. The accept
superseded `a-bolts-hold-and-release-are-entries-with-no-signature`.

| Narrative | What it holds |
|---|---|
| `every-promotion-passes-one-gate@21dcd4c5f888` | the terms; one gate shape; no gate names a version; an approval names one artifact and is signed; a bolt's landing policy and its signed approval; dependency channels and `headwater check` |
| `a-release-reaches-the-machines-through-each-gate@ab5bb997d4ce` | beta takes each landing and stable waits where others take it; the flake's merge gate builds and boots; the set takes a tool's stable by its channel; crew pins the flake's beta; your machines on beta and others on stable; a member's Mac once a day; `install.sh` follows stable |
| `schema-sets-move-from-the-cloud-to-the-tools@b67266a46cc5` | the schema set; two branches published by two installations with `after`; a stable version never changes, held by `weir schema compare` at three points; each tool pins a stable set |

An approver in a policy file is a local name for a member id under the
account's Boomdrive root, `[signers.chuck] passkey = "mbr_7Q2@boomdrive"`
(timber's `passkey-signer`, built). The cloud certifies a member's keys
(`sign-decisions-as-standard-claims-in-a-chained-log`, accepted, not
built). You asked on 2026-12-11 whether Boom records it so planning
makes the work. Boom held no claim that a Boom person is that member,
so you accepted `a-person-in-boom-is-a-member-of-the-drives-account@bd025a7180a4`
in entry 4418.

### How a version is named, waiting for your accept

The accepted `a-release-tags-a-release-commit-off-main` made each
release a commit off main that writes the version into each file, and
let timber publish a tool only by a change of that rule. beta takes each
landing, so boomdrive-design asked for the change. My proposal, in one
batch:

```
landing on main ──gate──▶ build once ──timber publish──▶ tag vX.Y.Z on that commit ──▶ beta ──approval──▶ stable
                                       (no file of the tree carries a version; the binary names its revision)
```

| Option | What it costs |
|---|---|
| **A. A version is git-cliff's name for the landed commit's build, tagged by timber** (chosen) | a binary's `--version` gives a revision; the version comes from timber or the set |
| B. sluice's landing writes the version into the files | the gate tests a tree that the write then changes |
| C. A release commit off main for each landing | every version is built twice, and the published bytes are not the tested ones |

git-cliff names the version, run by timber's publish under the
repository's `cliff.toml`: a feature, a fix or a breaking change makes
`vX.Y.Z`; any other landing makes `vX.Y.Z-pre.N`, which beta does not
take. No file of the tree carries a version, not even `0.0.0`, and
timber writes the version into each package that it packs. A release
commit is a separate option of git-cliff's: it holds git-cliff's
outputs alone, such as `CHANGELOG.md`, lands on main beside the chain,
and the tag names it; it never writes a version. A GitHub release
follows a channel where a repository installs timber's
`github_release` target, and nowhere else. timber's records live in its
store for the drive, and no branch holds them. stable holds the same
name that beta held. The step that packs an artifact for another system
writes the version into that system's file: timber's projection for a
package, the set for a plugin's manifest.

You rejected `weir-schema-reads-a-published-schemas-marks-and-writes-nothing-from-them@412db06b4a0c`
in entry 4416: "A schema set holds no marks: the beta and stable
branches of boomdrivedev/schemas are the marks, so weir reads none."

## Where I read it, 2026-12-11

- boomdrivedev/boomdrive main `bcdfd3f6`: `flake.nix`,
  `.github/workflows/release.yml`, `.github/workflows/cache.yml`,
  `nix/boot.nix`, `.config/sluice.toml`; GitHub's runs of `cache.yml`
  for v0.54.1 to v0.55.6.
- boomdrivedev/crew main `75fa243e`: `flake.nix`,
  `nix/templates/darwin/flake.nix`, spec `host-setup`.
- the machines' repository, main `2bd8ae2e`: `flake.nix`,
  `docs/architecture/core.md` (`deploy.6`), the timber record of
  2026-11-19, the rejected record of the box's boot gate.
- boomdrivedev/boomdrive-cloud main `3ac9db7ea`: `.config/timber.toml`,
  `workers/control-plane/scripts/publish-schemas.sh` and `apply.sh`,
  spec `published-schemas`, the archived change that speaks timber's
  installations.
- `boomdrivedev/schemas`: its branches, its commits `62bd5c12` and
  `3713d313`, its schemas and flume's `marks.json`.
- boomdrivedev/timber main `8fd95c4b`, tag v0.16.0: specs `policy-file`,
  `installation-apply`, `installation-reports`, `adapter-definitions`,
  `alchemy-adapter`, `github-release-target`, `move-checks`,
  `promotion`, `publishing`, `consumer-layouts`, `file-projection`,
  `command-line`, `release-version`, `component-versions`.
- boomdrivedev/sluice main `480fd070`: specs `check-systems`,
  `actions-pool`.
- boomdrivedev/weir main `966eb7f1`: `devenv.yaml`, crate `weir-schema`.
- boomdrivedev/headwater main `9c1786a`: `README.md`, its lookups,
  `crates/headwater-lookups/src/timber.rs`.
- rollway main: `schema/v1` (`BoltHeld`, `BoltReleased`,
  `ProposalAnswered`).
- Each boomdrivedev repository's main: only boomdrive-cloud holds
  `.config/timber.toml`.
- blueprints: `design/timber/requirements.md` (25, 32, 37, 41, 95, 97,
  107, 128, C.10, C.16), `design/timber/models/the-mvp.md`.
- Inputs relayed by boomdrive-design, 2026-12-11: a member's need for daily updates,
  the machines' planner and design, your words on schema marks, the
  question the unit that makes the set take only stable stopped on, and
  your question on one model for every gated move.
- Boom: `the-one-install-is-a-script-that-adds-the-set-from-the-flake`,
  `the-boot-starts-a-place-before-a-set-reaches-a-box`,
  `a-host-takes-a-release-only-once-its-cloud-speaks-its-versions`,
  `each-schema-the-cloud-reads-is-defined-in-the-cloud-and-published`,
  `each-tool-offers-only-schema-versions-the-cloud-speaks`,
  `flume-events-lists-the-versions-the-cloud-speaks-apart-from-those-its-schema-holds`,
  `a-host-takes-a-release-only-through-each-pin-that-gated-it`,
  `crew-follows-each-set-release-by-an-update-place`,
  `staging-follows-beta-and-production-follows-stable`,
  `a-channel-move-is-signed-by-whoever-makes-it`,
  `a-yes-that-moves-a-channel-is-the-members-signed-ask`,
  `a-released-schema-version-never-changes`,
  `a-bolts-hold-and-release-are-entries-with-no-signature`,
  `a-landing-is-never-a-persons-act`,
  `an-environment-that-waits-converges-only-by-a-promotion`,
  `a-channel-is-its-component-and-its-name`, the Rollway narrative.
