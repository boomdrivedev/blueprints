# How a drive's members share and own its work

A research talk, 2026-12-13, held with the person by the design agent's
researcher.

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
(Rollway) and boomdrive-cloud, on 2026-12-13.

| What | State | Where it was read |
|---|---|---|
| A person reaches a drive only through access to it, given to them or to a role they hold | decided, accepted | Boom: `a-member-reaches-a-drive-only-through-a-grant` |
| An account's roles are member, viewer, reviewer, operator, identity-admin and owner; a role allows, and never owns | decided, accepted | Boom: `an-accounts-roles-are-five-sets-of-permissions` |
| Only the account's owners add and remove people, on the People page | decided, accepted | Boom: `an-accounts-people-page-embeds-workoss-user-management` |
| Each person has an id the cloud makes; a login or an email is kept only in one table | decided, accepted | Boom: `every-member-is-named-by-a-minted-member-id` |
| A piece of work has one owner or none, never a role; a person hands work off by naming a new owner; the owner sorts Pending You and never stops another person from answering | decided, accepted; not built | Boom: `an-item-has-one-owner-or-none`; no owner in boomdrive-cloud or Rollway on main |
| A question can be sent to one person, who can have access to that question alone | decided, accepted; not built | Boom: `a-decision-can-be-addressed-to-a-member` |
| What a person makes themselves needs no yes from them | decided, accepted | Boom: `what-a-member-makes-is-approved-by-their-act` |
| Whether an author may approve their own work is the account's choice | decided, accepted | Boom: `separation-of-duties-is-the-accounts-choice` |
| Every step that can wait for a yes is written with `require`, `policy` and `approvers` | decided, accepted | Boom: `every-tools-policy-spells-a-gate-with-require-policy-and-approvers` |
| sluice's `approvers` lists person ids | built | sluice `crates/sluice-core/src/policy.rs` |
| timber's `approvers` lists names from its own `[signers]` table | built | timber `crates/timber/src/profiles/policy/file/` |
| Every file names approvers the same way and holds no key; how it writes a person is open | decided, accepted | Boom: `every-gate-names-its-approvers-as-members` |
| An approval is signed with the approver's own key, which the account's list of keys holds | decided, accepted | Boom: `every-approval-is-signed-with-its-approvers-passkey`, `a-members-signing-passkey-is-registered-in-each-accounts-key-log` |
| Every agent on a host runs as the host's person | decided, accepted | Boom: `every-agent-on-a-host-runs-as-its-persons-user` |
| The planning tool's settings name your key | built | Rollway `openspec/changes/archive/2026-12-11-a-drive-plans-with-rollways-commands/design.md`, 8 |
| No account has teams | built: none | boomdrive-cloud main |

## 1. Three questions, three places

Sharing a drive asks three questions. Each has its own answer, kept in
one place.

```mermaid
flowchart LR
  Q1["Who can see it?"] --> P1["The account<br/>people and roles"]
  Q2["Who is asked?"] --> P2["The work<br/>one owner"]
  Q3["Who must say yes?"] --> P3["The repository's file<br/>a team"]
  style P1 fill:#e3f2fd,stroke:#1565c0
  style P2 fill:#fff3e0,stroke:#ef6c00
  style P3 fill:#e8f5e9,stroke:#2e7d32
```

- **Who can see it and act** is the account's: its people, their roles
  and their access to each drive. Owners change it on the People page.
- **Who is asked and told** is the work's owner: one person, or nobody.
  The owner gets the cards first. Anyone with access can still answer.
- **Who must say yes** before a bolt is merged, or a release moves to
  stable, is the repository's file. The file names a team.

The three never stand in for each other. Owning a bolt does not let
you approve it, and being on a team does not give you access to a
drive.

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

The planner makes one proposal for each owner, so each of you answers
only your own work. Bolts from both of you can touch the same
repository: sluice merges them one at a time, as it does now.

### Three more cases

**Someone approves and builds nothing.** A lead or a tester says yes
before `crew` reaches stable. They own no work. They are on the team
the file names.

**Someone outside answers one question.** A client is asked whether a
screen is right. They see that question alone (decided:
`a-decision-can-be-addressed-to-a-member`).

**A repository belongs to a group.** The cloud's repository is the cloud
group's, and `crew` is the tools group's. New work in a repository goes
to the person the drive names for it, and its merges wait for that
group's yes.

### What other tools do

| Tool | Who owns a piece of work | How a file names who approves | When someone leaves |
|---|---|---|---|
| GitHub | an issue's assignees | `CODEOWNERS` names `@user` or `@org/team`; one owner's yes is enough | a name with no access is skipped, so no one is asked |
| GitLab | an issue's assignees | `CODEOWNERS` names `@user`, `@group` or a role such as `@@maintainer`; a section can ask for two | leaving a group unassigns the person from its issues; an entry with no one left passes on its own |
| Linear | one assignee for each issue | no file; a team's settings | not said in its docs |

GitHub and GitLab let a file name a team, so a change of people happens
once, in the team. GitLab's rule that an entry with no one left passes
on its own is the case to avoid: a team that empties must stop the
merge, never let it through.

Read on 2026-12-13:

- GitHub: "About code owners", "About teams", "Available rules for
  rulesets".
- GitLab: "Code Owners" with its syntax and advanced pages, "Merge
  request approval rules", "Groups".
- Linear: "Teams", "Assigning issues", "Triage". Its page on projects
  could not be read.

## 3. What owning means

An owner is asked and told. An owner is never the only one who can
answer, so work never stops while its owner is away.

| | The owner | A team the file names | Anyone with access |
|---|---|---|---|
| Gets the cards about it first | yes | the cards that ask for their yes | no |
| Is told when it fails or waits | yes | no | no |
| Can answer its cards | yes | yes | yes |
| Can approve a merge or a move to stable | only if on the team | yes | only if the file names no team |
| Can hand it to someone else | yes | no | yes |

Ownership moves down from the intent:

```mermaid
flowchart TD
  I["Intent: its maker"] --> D["Design: the intent's owner"]
  I --> P["Proposal: the intent's owner"]
  P --> B["Bolt: the intent's owner,<br/>or who the drive names"]
  B --> U["Units: the bolt's owner"]
```

- An intent's owner is the person who made it.
- Its design and its proposal take the intent's owner.
- A bolt takes the intent's owner, unless the drive names someone for
  new bolts in that repository, or the proposal names someone.
- A unit takes its bolt's owner.
- Anyone with access hands any piece to a new owner.

For your first case, the drive says who gets new bolts, repository by
repository. It names people, so it lives with the drive on the cloud,
never in a repository's file:

```text
Drive: boomdrive        New bolts go to
  crew                  Amy
  boomdrive-cloud       Sam
  any other             the intent's owner
```

## 4. Where a person is named

A person is named in four places. Each names them in one way.

| Place | How it names a person | Changes when the person does |
|---|---|---|
| A repository's file | a team: `@release` | never |
| A tool's records | the person's id | never: the id outlives a login |
| A piece of work | its owner's id, shown by name | when someone hands it off |
| Your own settings on a host | nothing: your key says who you are | never |

### A repository's file names a team

| How a file writes who approves | Example | When someone leaves or changes job | What it costs |
|---|---|---|---|
| A person's id | `member-7f3a` | every file that names them changes | unreadable; each repository holds a copy of who does what |
| A GitHub login | `@chuck` | every file that names them changes | breaks the rule that records name the cloud's id; a login can be renamed or reused; not everyone has one |
| A role of the account | `@@operator` | nothing changes | every operator of the account can approve every repository |
| Nothing: the cloud alone | (none) | nothing changes | who approves is not in the repository, where its changes are reviewed |
| **A team of the account** | `@release` | the team changes once, and no file does | the account keeps teams, and each host gets a copy |

**Recommendation: a team.** A file names the job, `@release`, and the
account says who does it. When Sam takes over from Amy, an owner
changes the team once, and every repository that names `@release`
follows. A team of one is still a team, so a file never names a
person.

The same team name reads the same in sluice and timber:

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

The account keeps its teams on its People page:

```text
Team       People         Changed by
release    Amy, Sam       an owner, with their key
design     you
cloud      Sam, Ravi
```

- Only the account's owners change a team, and each change is signed
  with the owner's key. A team says who may approve, so changing it
  carries the same weight as adding a key.
- An approval counts when the person who signed it was on the team at
  that moment. Leaving the team later does not undo it.
- A file that names a team the account does not have stops the merge,
  and says which team. A team with no one in it stops the merge too.
- A file with no `approvers` lets anyone with access who may approve
  say yes, as it does now.

### Your settings name no person

The question that started this talk asked whether the planning tool's
settings on your computer should hold your id. They need not. Your key
signs your approval, and the account's list of keys says whose key it
is. So the tool reads who you are from the key, and your settings name
only the key, as they do now:

```toml
# ~/.config/rollway/config.toml
key = { path = "~/.ssh/id_ecdsa_sk", askpass = "~/.local/state/boom/askpass" }
```

## 5. When people change

```mermaid
flowchart LR
  L(("Amy leaves")) --> T["Teams:<br/>Amy removed"]
  L --> K["Keys:<br/>revoked"]
  L --> W["Her work:<br/>no owner"]
  W --> C["Card to the<br/>drive's owners"]
  F["Files"] -.-> N["no change"]
  style N fill:#e8f5e9,stroke:#2e7d32
```

| What happens | What changes | What does not |
|---|---|---|
| Someone joins | an owner adds them to the account and to their teams | no file, no record |
| Someone changes job | an owner moves them between teams; they hand off their work or keep it | no file |
| Someone leaves | an owner removes them; their keys are revoked; their teams drop them; their open work loses its owner and one card lists it for the drive's owners | no file; their approvals already counted stand |
| Work moves to someone else | its owner, or anyone with access, names a new owner | the work's history keeps who owned it when |

## 6. An agent works for a person

An agent is never a person of the drive. It owns no work, is on no
team, and approves nothing. Every agent on a host runs as that host's
person (decided: `every-agent-on-a-host-runs-as-its-persons-user`).
What an agent finds on a piece of work goes to that work's owner as a
card, whoever's host it ran on. How an agent gets its own keys and
sign-ins is the talk on agents' tools and credentials.

## What this leans on

- **The talk on the drive's signed history** keeps people's and
  computers' keys, and where they are kept. This design needs two
  things of it: a team change signed by an owner, held with the keys,
  so that every host can check it; and the time an approval counts,
  set against a team change as it is against a key's revocation.
- **The talk on agents' tools and credentials** gives an agent its own
  identity. This design needs only that an agent's work is reported to
  the work's owner.

## Questions for you

1. Files name a team, never a person: yes?
2. Your settings on a host name only your key, and the tool reads who
   you are from it: yes?
3. Ownership moves down from the intent, and the drive can name who
   gets new bolts in each repository: yes?
4. When someone leaves, their open work loses its owner and one card
   lists it for the drive's owners: yes?
5. Only the account's owners change a team: yes, or should a team have
   people of its own who run it, as GitHub's team maintainers do?
6. Who accepts a repository's design in Boom: anyone whose role allows
   it, as now, or a team the repository names, as with merges?

## What was decided

Asked of the person on 2026-12-13, in the talk, one question at a time.

| Question | The person's answer |
|---|---|
| How a file names who may approve | A team, which is a WorkOS group of the account, named in files as `@release`. The person: "We would need to be able to manage this from the account settings. I guess the question is whether it's account-level, so it applies across drives, although I do think we might need some clarity in the rules around drives." On the first form of the question: "Make sure we have an invariant, or something that ensures we don't reinvent the wheel when building teams, if we can leverage functionality that already exists in WorkOS." |
| Whether your settings hold your id | No: the tool reads who you are from your key. |
| Who owns the bolts from an intent | The intent's owner, or the person the drive names for new bolts in that repository. |
| A person who leaves | Their open work loses its owner, and one card lists it for the drive's owners. |
| When a change of a WorkOS group counts for approvals | At once, as access does. |
| Who accepts a repository's design in Boom | A team the repository names; where it names none, anyone whose role allows it. |
| How the planner proposes two people's work | Open. The person: "People should be able to work on their intents and elaborations themselves. We can't have two different proposals, though, that are completely different and conflict with each other." and "if it was just me, I already had an accepted Bolt plan, and then I did a new intent, had a new proposal, or had another proposal that wasn't yet approved, the planner should be amending that." |
