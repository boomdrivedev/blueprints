# How a drive's members share and own its work

A research talk, 2026-12-13, held with the person by the design agent's
researcher. The settings pages and cards it designs are drawn on
[sharing a drive](2026-12-13-sharing-a-drive.html): open it in a
browser. Each screen is also cut as an image under
`2026-12-13-sharing-a-drive-mockups/`.

## What this designs

A drive has more than one person in it. This page says who owns each
piece of a drive's work, what owning it means, and how that changes
when people join, leave or change jobs. It also says how a repository's
files name a person, so that no file changes when a person does.

In this page, an *intent* is a piece of work a person asks the drive
for. Its design is the decisions and rules that Boom keeps for it. The
planner turns an intent into a proposal of bolts.

## Where things stand

Read in Boom and on GitHub's main of sluice, timber, the planning tool
(Rollway) and boomdrive-cloud, and in WorkOS's documentation, on
2026-12-13.

| What | State | Where it was read |
|---|---|---|
| A person reaches a drive only through access to it, given to them or to a role they hold | decided, accepted | Boom: `a-member-reaches-a-drive-only-through-a-grant` |
| WorkOS holds who may reach each drive; the cloud follows WorkOS's events, `group.member_removed` among them | decided, accepted | Boom: `hold-grants-in-workos-fga-and-check-them-once-when-a-members-socket-opens` |
| An account's roles are member, viewer, reviewer, operator, identity-admin and owner; a role allows, and never owns | decided, accepted | Boom: `an-accounts-roles-are-five-sets-of-permissions` |
| Only the account's owners add and remove people, on the People page | decided by the person, 2026-12-10 | Boom: `an-accounts-people-page-embeds-workoss-user-management` |
| Each person has an id the cloud makes; a login or an email is kept only in one table | decided, accepted | Boom: `every-member-is-named-by-a-minted-member-id` |
| A piece of work has one owner or none, never a role; the owner sorts Pending You and never stops another person from answering | decided, accepted; not built | Boom: `an-item-has-one-owner-or-none`; no owner in boomdrive-cloud or Rollway on main |
| A repository is in at most one waiting proposal, and new work for it joins that proposal | decided by the person, 2026-12-10 | Boom: `a-repository-is-in-at-most-one-waiting-proposal` |
| Every step that can wait for a yes is written with `require`, `policy` and `approvers` | decided, accepted | Boom: `every-tools-policy-spells-a-gate-with-require-policy-and-approvers` |
| sluice's `approvers` lists person ids | built | sluice `crates/sluice-core/src/policy.rs` |
| timber's `approvers` lists names from its own `[signers]` table | built | timber `crates/timber/src/profiles/policy/file/` |
| An approval is signed with the approver's own key, which the account's ledger holds, and every host syncs the ledger | decided, accepted | Boom: `every-approval-is-signed-with-its-approvers-passkey`, `timbers-ledger-is-one-object-for-each-account` |
| The planning tool's settings give your id, your key and its passphrase program | decided, accepted; the key is built | Boom: `rollway-keeps-the-members-key-in-its-own-settings`; Rollway `crates/rollway/src/settings.rs` |
| Every agent on a host runs as the host's person | decided, accepted | Boom: `every-agent-on-a-host-runs-as-its-persons-user` |
| WorkOS keeps groups for each account: made by API or on its dashboard, with events when a member joins or leaves one, and a role on a drive can be given to a group | offered by WorkOS | WorkOS docs: "Groups" (AuthKit), "Assignments" and "Access checks" (FGA), "Events" |
| Each grant and removal of a role is an entry of the account's ledger that an owner's key signs, and the Account keeps no grant | decided by the person, 2026-12-13 | Boom: `timbers-ledger-is-one-object-for-each-account`, `administrative-records-are-plain-tables-in-their-objects` |
| The change that makes the ledger hold each grant stopped, because WorkOS's widget cannot sign a role's change | found by the change's place, 2026-12-13 | flume place `change--the-ledger-holds-each-grant-as-a-signed-entry` |
| A drive's members fill the people list that weir and millpond read, with each person's `teams` | decided | weir's statement, C.2 (`design/weir/requirements.md`) |
| No account has teams | built: none | boomdrive-cloud main |

## 1. Three questions, three places

Sharing a drive asks three questions. Each has its own answer, kept in
one place.

```mermaid
flowchart LR
  Q1["Who can see it?"] --> P1["Access<br/>people and teams"]
  Q2["Who is asked?"] --> P2["The work<br/>one owner"]
  Q3["Who must say yes?"] --> P3["The file<br/>a team"]
  style P1 fill:#e3f2fd,stroke:#1565c0
  style P2 fill:#fff3e0,stroke:#ef6c00
  style P3 fill:#e8f5e9,stroke:#2e7d32
```

- **Who can see a drive and act in it** is the account's: its people,
  their roles, and each drive's access, given to a person, a role or a
  team. Owners change it in the account's settings.
- **Who is asked and told** is the work's owner: one person, or nobody.
  The owner gets the cards first. Anyone with access can still answer.
- **Who must say yes** before a bolt is merged, a release moves to
  stable, or a repository's design is accepted, is a team that the
  repository names.

The three never stand in for each other. Owning a bolt does not let
you approve it, and being on a team that approves does not let you
see a drive you have no access to.

## 2. The ways a drive is shared

### Your two cases

**One person designs, others build.** You make intents and their
design. Amy and Sam own the bolts that come from them: they follow
progress and tests, fix what fails, and see each bolt merged.

```mermaid
flowchart LR
  C(("You")) --> I["Intent<br/>and design"]
  I --> P["Proposal"]
  P --> B1["Bolt"]
  P --> B2["Bolt"]
  B1 --- A(("Amy"))
  B2 --- S(("Sam"))
  style I fill:#fff3e0,stroke:#ef6c00
  style B1 fill:#e8f5e9,stroke:#2e7d32
  style B2 fill:#e8f5e9,stroke:#2e7d32
```

You answer the proposal, since it comes from your intent. Amy gets each
card about her bolt: a failed check, a bolt that waits, a test result.
You still see everything, and either of you can answer any card.

**Each person owns their own.** You and Amy each make intents. The work
from each intent stays with whoever made it.

```mermaid
flowchart LR
  C(("You")) --> I1["Intent"] --> B1["Bolts"]
  A(("Amy")) --> I2["Intent"] --> B2["Bolts"]
  style I1 fill:#fff3e0,stroke:#ef6c00
  style B1 fill:#fff3e0,stroke:#ef6c00
  style I2 fill:#e3f2fd,stroke:#1565c0
  style B2 fill:#e3f2fd,stroke:#1565c0
```

Where your work and Amy's touch the same repository, they share one
proposal, in a part for each of you (section 5).

### Three more cases

**Someone approves and builds nothing.** A lead or a tester says yes
before `crew` reaches stable. They own no work. They are on the team
the file names.

**Someone outside answers one question.** A client is asked whether a
screen is right. They see that question alone (decided:
`a-decision-can-be-addressed-to-a-member`).

**A repository belongs to a group.** The `cloud` team has access to
the cloud's drive, and its merges wait for that team's yes. New work in
the cloud's repository goes to the person the drive names for it.

### What other tools do

| Tool | Who owns a piece of work | How a file names who approves | When someone leaves |
|---|---|---|---|
| GitHub | an issue's assignees | `CODEOWNERS` names `@user` or `@org/team`; one owner's yes is enough | a name with no access is skipped, so no one is asked |
| GitLab | an issue's assignees | `CODEOWNERS` names `@user`, `@group` or a role such as `@@maintainer`; a section can ask for two | leaving a group unassigns the person from its issues; an entry with no one left passes on its own |
| Linear | one assignee for each issue | no file; a team's settings | not said in its docs |

GitHub's settings give a repository's access to teams and people side
by side, and a file names a team, so a change of people happens once,
in the team. The drive's access page follows it. GitLab's rule that an
entry with no one left passes on its own is the case to avoid: a team
that empties stops the merge, and never lets it through.

Read on 2026-12-13:

- GitHub: "About code owners", "About teams", "Available rules for
  rulesets".
- GitLab: "Code Owners" with its syntax and advanced pages, "Merge
  request approval rules", "Groups".
- Linear: "Teams", "Assigning issues", "Triage". Its page on projects
  could not be read.
- WorkOS: "Groups", "Fine-grained authorization", "Assignments",
  "Access checks", "Identity provider role assignment", "Events",
  "Organization membership".

## 3. Roles and teams live in the account's ledger

Two rules disagreed on where a role lives. On 2026-12-10 owners changed
roles in WorkOS's People widget, and WorkOS answered each check. On
2026-12-13 each grant of a role became an entry of the account's
signed ledger. WorkOS's widget cannot take a passkey's signature, so a
role changed there would be a grant that no one signed. A team gives
access to drives and decides approvals, so it is a grant in the same
way. The person chose the ledger for both.

```mermaid
flowchart LR
  S["Cloud's People<br/>and Teams pages"] -->|owner's key| L[("Ledger")]
  L --> C["Every check<br/>cloud and hosts"]
  L -->|copy| W[("WorkOS")]
  W --> I["Sign-in<br/>invitations"]
  style L fill:#e8f5e9,stroke:#2e7d32
  style W fill:#e3f2fd,stroke:#1565c0
```

| | The ledger decides (chosen) | WorkOS decides | WorkOS, then an owner signs |
|---|---|---|---|
| Where an owner changes a role or a team | the cloud's People and Teams pages, with one touch of their key | WorkOS's widget | WorkOS's widget, then a card to sign |
| What every check reads | the ledger, on the cloud and on each host | WorkOS | the ledger |
| What WorkOS keeps | a copy the cloud writes, for sign-in and invitations | the truth | a second list that can disagree |
| A change made in WorkOS alone | counts for nothing; the cloud puts WorkOS back and sends the owners one card | counts | counts once signed |
| What it costs | the cloud's own role and team controls | unsigned grants: whoever controls WorkOS, or the cloud's key to it, can make anyone an owner or an approver | a card for every change |

- An invitation still comes through WorkOS, and a new person's first
  role is the one their invitation holds, written at their first
  sign-in as their first key is.
- After that, only an owner's signed entry changes a role, a team or a
  drive's access. It counts at once, since the owner signs it as they
  make it.
- The cloud takes sign-in, invitations and profiles from WorkOS and
  builds none of them again. Who may act is the ledger's.
- The account has one list of people and teams, shown on
  app.boomdrive.dev and on app.timber.dev. An owner changes it on
  either site. A team's drives show only on app.boomdrive.dev.

A team belongs to the account and holds across all its drives. A file
names the job, `@release`, and the account says who does it. When Sam
takes over from Amy, an owner changes the team once, and every
repository that names `@release` follows. A team of one is still a
team, so a file never names a person.

```toml
# crew/.config/sluice.toml
[branches.main]
require   = ["#check-static", "#check-binary"]
policy    = "manual"
approvers = ["@release"]

# crew/.config/timber.toml
[channels.crew.stable]
policy    = "manual"
bound_to  = "beta"
approvers = ["@release"]
```

- A drive's access can go to a person, a role or a team. Joining a team
  gives its drives; leaving takes them away.
- An approval counts only from someone on the team who can see the
  drive, at the moment they sign. Leaving the team later does not undo
  it.
- A file that names a team the account does not have, or a team with
  no one in it, stops the merge and says which team.
- A file with no `approvers` lets anyone with access who may approve
  say yes, as it does now.
- The teams of a person are the `teams` that the drive's people list
  gives weir and millpond.

## 4. What owning means

An owner is asked and told. An owner is never the only one who can
answer, so work never stops while its owner is away.

| | The owner | A team the file names | Anyone with access |
|---|---|---|---|
| Gets the cards about it first | yes | the cards that ask for their yes | no |
| Is told when it fails or waits | yes | no | no |
| Can answer its cards | yes | yes | yes |
| Can approve a merge or a move to stable | only if on the team | yes | only if the file names no team |
| Can hand it to someone else | yes | no | if their role allows assigning |

Ownership moves down from the intent:

```mermaid
flowchart TD
  I["Intent: its maker"] --> D["Design: the intent's owner"]
  I --> P["Proposal: the intent's owner"]
  P --> B["Bolt: who the drive names,<br/>or the intent's owner"]
  B --> U["Units: the bolt's owner"]
```

- An intent's owner is the person who made it.
- Its design and its proposal take the intent's owner.
- A bolt takes the person the drive names for new bolts in its
  repository. Where the drive names no one, it takes the intent's
  owner. The proposal can name someone else, and whoever answers it can
  change that.
- A unit takes its bolt's owner.
- Anyone whose role allows assigning hands any piece to a new owner.

For your first case, the drive says who gets new bolts, repository by
repository, on its Defaults page. It names people, so it lives with
the drive's settings, never in a repository's file:

```text
Drive: boomdrive        New bolts go to
  crew                  Amy
  boomdrive-cloud       Sam
  any other             the intent's owner
```

## 5. One proposal, a part for each owner

A repository is in at most one waiting proposal, and new work for it
joins that one. So when you already have a proposal waiting and make a
new intent, the planner adds the new work to it, and when your plan is
already approved, the new proposal changes that plan. Two people's work
on one repository is therefore never in two proposals that could
conflict: it is in one.

That one proposal has a part for each owner:

```mermaid
flowchart LR
  P["Proposal"] --> Y["Your part"]
  P --> A["Amy's part"]
  Y --> OK{"every part<br/>has a yes"}
  A --> OK
  OK --> PL["Plan changes"]
  style Y fill:#fff3e0,stroke:#ef6c00
  style A fill:#e3f2fd,stroke:#1565c0
```

- Each unit is in the part of the person who owns the intent it came
  from.
- A bolt that holds units of both your intents is in both parts, and
  waits for both yeses.
- Each part takes its own yes. The plan changes once every part has
  one.
- Anyone with access can answer any part. The card says whose part it
  is, so no one approves another's work without seeing it, and nothing
  stops while someone is away.
- A send-back of one part returns the proposal to the planner. Each
  part the planner leaves as it was keeps its yes.
- A proposal of one person's work is one part, and works as now.

## 6. Where a person is named

A person is named in four places. Each names them in one way.

| Place | How it names a person | Changes when the person does |
|---|---|---|
| A repository's file | a team: `@release` | never |
| A tool's records | the person's id | never: the id outlives a login |
| A piece of work | its owner's id, shown by name | when someone hands it off |
| Your own settings on a host | nothing: your key says who you are | never |

The question that started this talk asked whether the planning tool's
settings on your computer should hold your id. They need not. Your key
signs your approval, every host keeps a copy of the account's ledger,
and the ledger says whose key it is. So the tool reads who you are from
the key, and your settings name only the key:

```toml
# ~/.config/rollway/config.toml
key = { path = "~/.ssh/id_ecdsa_sk", askpass = "~/.local/state/boom/askpass" }
```

## 7. Who accepts a repository's design

Accepting design works like a merge. Boom's settings for a repository
can name a team, and then only someone on that team accepts its
decisions and rules. Where they name none, anyone whose role allows
accepting accepts them, as now. No one accepts their own.

```console
$ boom repo set crew --approvers @design
crew: design accepted by @design (you, Ravi)
```

## 8. When people change

```mermaid
flowchart LR
  L(("Amy leaves")) --> T["Teams:<br/>Amy removed"]
  L --> K["Keys:<br/>revoked"]
  L --> W["Their work:<br/>no owner"]
  W --> C["One card to<br/>the owners"]
  F["Files"] -.-> N["no change"]
  style N fill:#e8f5e9,stroke:#2e7d32
```

| What happens | What changes | What does not |
|---|---|---|
| Someone joins | an owner adds them to the account and to their teams | no file, no record |
| Someone changes job | an owner moves them between teams, signing each change; their drives follow their teams; they hand off their work or keep it | no file |
| Someone leaves | an owner's signed removal ends their roles and teams; their keys are revoked; their open work loses its owner, and one card lists it for the account's owners | no file; their approvals already counted stand |
| Work moves to someone else | its owner, or anyone whose role allows assigning, names a new owner | the work's history keeps who owned it when |

## 9. An agent works for a person

An agent is never a person of the drive. It owns no work, is on no
team, and approves nothing. Every agent on a host runs as that host's
person (decided: `every-agent-on-a-host-runs-as-its-persons-user`).
What an agent finds on a piece of work goes to that work's owner as a
card, whoever's host it ran on. How an agent gets its own keys and
sign-ins is the talk on agents' tools and credentials.

## 10. The screens

Each screen is drawn on [sharing a drive](2026-12-13-sharing-a-drive.html)
and cut as an image under `2026-12-13-sharing-a-drive-mockups/`. Each
list takes its form from GitHub's: a box with the count and filters in
its header, and one row for each item with its picture, its name and
description, its counts, its role and its menu.

| Screen | Where | What it does | Its claim |
|---|---|---|---|
| People | the account's settings, on both sites | invites through WorkOS; an owner changes a role with one touch of their key | `an-accounts-people-page-signs-each-role-change` |
| Teams, and one team's page | the account's settings, on both sites | each team's people, its drives, and the gates that name it, from the records sluice and timber keep in their stores; an owner signs each change | `the-accounts-teams-page-shows-each-team-and-where-it-is-named`, `sluice-records-each-branchs-gate-in-its-store` |
| Access | a drive's settings | the teams and people who can reach the drive, side by side, each with a role | `a-drives-access-page-lists-its-teams-and-people-side-by-side` |
| Defaults | a drive's settings | the owner of new bolts in each repository | `a-drives-defaults-page-sets-the-owner-of-each-repositorys-new-bolts` |
| An item's owner | the board and the drawer | the owner and where the ownership came from, and a hand-on | `each-item-shows-its-owner-and-where-the-ownership-came-from` |
| A proposal's card | Pending You | a part for each owner | `a-proposal-takes-a-yes-for-each-owners-part` |
| The card after someone leaves | Pending You | their open work, to hand out | `a-member-who-leaves-leaves-their-open-work-unowned-on-one-card` |

## What this leans on

- **The talk on the drive's signed history** keeps people's and
  computers' keys and the account's ledger. This design needs of it
  that every host holds the ledger, so a tool reads who signed from the
  key, and that the ledger holds each change of a team and each grant
  of a drive's access, signed by an owner.
- **The talk on agents' tools and credentials** gives an agent its own
  identity. This design needs only that an agent's work is reported to
  the work's owner.

## What was decided

Asked of the person on 2026-12-13, in the talk.

<!-- vale Blueprints.Hedges = NO -->

| Decision | Who decided | The person's words |
|---|---|---|
| A file names a team of the account as `@release`; owners manage teams in the account's settings, across all its drives | the person | "We would need to be able to manage this from the account settings. I guess the question is whether it's account-level, so it applies across drives, although I do think we might need some clarity in the rules around drives." |
| The cloud takes each people feature that WorkOS offers from WorkOS, except who may act, which is the ledger's | the person | "Make sure we have an invariant, or something that ensures we don't reinvent the wheel when building teams, if we can leverage functionality that already exists in WorkOS." |
| Where a role lives: the ledger decides each role, team and drive's access, each change an owner's signed entry; every check reads it; WorkOS keeps a copy the cloud writes | the person | chose it on the design agent's question of 2026-12-13, between the ledger, WorkOS, and WorkOS with an owner's signature after |
| Teams follow the same answer as roles | the person | chose the recommendation |
| An owner's change of a team counts at once | the person | chose "at once" before the ledger question; it holds, since the owner signs as they make the change |
| A drive's access can go to a team | the person | "I think, yes, I'm going with your recommendation. This seems consistent with my original idea to try to match drives to GitHub and to how GitHub manages its settings. In there you can assign teams or individuals. I think we're headed in the right direction. It would be nice to see a mockup of this though" |
| Your settings name only your key; the tool reads who you are from it | the person | chose the recommendation |
| An intent's owner is its maker; a bolt takes the drive's pick for its repository, else the intent's owner; a unit takes its bolt's owner | the person | chose the recommendation |
| When someone leaves, their open work loses its owner and one card lists it for the account's owners | the person | chose the recommendation |
| A repository can name the team that accepts its design; with none, anyone whose role allows it | the person | chose the recommendation |
| One proposal holds two people's work on a repository, in a part for each owner; each part takes its own yes, and the plan changes once every part has one | the person | On separate proposals: "People should be able to work on their intents and elaborations themselves. We can't have two different proposals, though, that are completely different and conflict with each other." and "if it was just me, I already had an accepted Bolt plan, and then I did a new intent, had a new proposal, or had another proposal that wasn't yet approved, the planner should be amending that." Then chose a part for each owner. |
| Only the account's owners manage teams | the researcher, from the person's ruling of 2026-12-10 that only owners manage people | Not taken: a team's own leads, as GitHub's team maintainers. |
| An approval counts only from someone on the team who can see the drive when they sign; a team that names no one, or that the account does not have, stops the gate | the researcher, from the rule that access comes first and from GitLab's empty-entry case | Not taken: an empty team that passes. |
| A send-back of one part keeps the yes of each part the planner leaves as it was | the researcher | Not taken: every part asked again. |
| The team that accepts a repository's design is named in Boom's settings for the repository, which an owner signs | the researcher | Not taken: a file in the repository, which Boom does not read when a person accepts on the cloud's page. |
| A role or a group changed in WorkOS alone counts for nothing: the cloud writes WorkOS back from the ledger and sends the owners one card | the researcher | Not taken: leaving WorkOS and the ledger apart. |
| One list of people and teams for the account, managed on app.boomdrive.dev and on app.timber.dev | the person | asked: "We also need to determine how Boom Drive and Timber work. Do they share the same list of people and teams?"; chose one list on both sites |
| The drive's page for the owner of new bolts is named Defaults | the person | "It's a bad menu name. It seems like it. This is something more like defaults or something like that" |
| Lists take their form from GitHub's | the person | "This table design is pretty shitty. I know it's just a mockup but we need to be taking cues for our leads from how other systems design their tables like this, like GitHub's" |
| "Named in" reads the gate that sluice and timber each record in their store when a policy file changes on main; the cloud scans no repository | the researcher, on the person's question | The person: "Is this really realistic: scanning repos and deciding which repos define them as the approver, or is this somehow going to get pulled into the Drive Live Store for each of these?" Not taken: the cloud reading policy files from the forge. |

<!-- vale Blueprints.Hedges = YES -->

## In Boom

One narrative, proposed 2026-12-13, includes the 27 claims that this
talk settles. The person accepted the narrative and each claim on
2026-12-13, in Boom entry 4952.

| Claim | Kind | New or amended |
|---|---|---|
| `how-a-drives-members-share-and-own-its-work@3e41810b3c63` | narrative | new version |
| `the-ledger-holds-each-grant-and-workos-keeps-a-copy@17be5a0937ba` | decision | replaces an accepted claim |
| `an-accounts-people-page-signs-each-role-change@caa691ec4452` | decision | replaces an accepted claim |
| `each-customer-is-one-account-object@2cd07faa88fd` | invariant | amended |
| `administrative-records-are-plain-tables-in-their-objects@a0aade2eb7b6` | invariant | amended |
| `the-cloud-takes-each-people-feature-that-workos-offers-from-workos@e3ab7b540458` | invariant | new |
| `a-team-is-kept-in-the-accounts-ledger@a383fb8bbb2f` | decision | new |
| `team@b3a499ac2c4d` | term | new |
| `a-member-reaches-a-drive-only-through-a-grant@82368c19085c` | invariant | amended |
| `every-gate-names-its-approvers-as-members@807ba36cf18c` | decision | amended |
| `approver@cc2d904982d0` | term | amended |
| `a-stores-gate-records-use-the-gates-words@20787b37e249` | decision | amended |
| `a-gate-counts-an-approval-only-from-its-teams@57c8d11f9248` | invariant | new |
| `a-repository-can-name-the-team-that-accepts-its-design@2384d23faebc` | decision | new |
| `a-boom-record-is-accepted-only-by-a-member-who-may-accept-it@a0fcc1677a91` | invariant | amended |
| `who-signed-is-read-from-the-key@8f5b7f6df2db` | invariant | new |
| `rollway-keeps-the-members-key-in-its-own-settings@4396454e2f57` | decision | amended |
| `work-takes-the-owner-of-the-intent-it-comes-from@fd426f46fa1a` | decision | new |
| `an-item-has-one-owner-or-none@4d6f615e3cc5` | invariant | amended |
| `a-proposal-takes-a-yes-for-each-owners-part@658ffe7d1b4f` | decision | new |
| `a-member-who-leaves-leaves-their-open-work-unowned-on-one-card@81f826a32b63` | invariant | new |
| `the-accounts-teams-page-shows-each-team-and-where-it-is-named@e521c6e2a936` | decision | new |
| `a-drives-access-page-lists-its-teams-and-people-side-by-side@0d1c7f23e7e0` | decision | new |
| `a-drives-defaults-page-sets-the-owner-of-each-repositorys-new-bolts@93d265d1f173` | decision | new |
| `one-list-of-people-and-teams-shows-on-both-consoles@58fa1687269a` | decision | new |
| `timber-dev-is-a-way-into-the-same-cloud@c18b7bdd1711` | decision | amended |
| `sluice-records-each-branchs-gate-in-its-store@f3fdcd2a533f` | decision | new |
| `each-item-shows-its-owner-and-where-the-ownership-came-from@2164b3255f07` | invariant | new |

```console
$ boom accept how-a-drives-members-share-and-own-its-work@3e41810b3c63 --drive 32eaa027-ca86-8bc8-aaa8-f77481c0a7c1
```
