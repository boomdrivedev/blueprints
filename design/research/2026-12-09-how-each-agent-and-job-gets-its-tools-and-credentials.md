# How each agent and job gets its tools and credentials

A research talk, 2026-12-09 to 2026-12-14, held with the person by the
design agent's researcher.

## What this designs

Every agent and every job of a drive needs programs to run and keys to
reach things. This page shows where each comes from today. It then
designs what each agent may reach, by its phase, and where each sign-in
and key lives so that no agent holds one of yours. A mockup of the
console's Access page is beside it:
`2026-12-14-how-each-agent-gets-its-access.html`.

## Where things stand

Read on 2026-12-09, and again on 2026-12-13, at main of each repository
named, in Boom, and in this agent's own environment on the person's Mac.

### Tools

| What | State | Where it was read |
|---|---|---|
| The family's programs and their plugins come from Boomdrive's install, a program and its plugins at one version | built | boomdrive `openspec/specs/service-modules`, `family-packages`; Boom: `plugins-come-from-the-tools-flake` |
| The install puts the plugins into each Claude account's folder by Claude Code's own commands | built | boomdrive's activation; Boom: `the-set-installs-its-plugins-into-claude-code-only-by-claude-codes-own-commands` |
| A repository's own tools and MCP servers come from its devenv shell, which writes Claude Code's files before an agent starts | built | `devenv.nix` of boomdrive, sluice, timber, weir and boomdrive-cloud; Boom: `boomdrives-devenv-declares-its-mcp-servers` and its kin |
| An agent runs a repository's tools as `devenv shell -- <command>`, and no agent runs inside the shell | decided | crew `docs/adr/0024` |
| A check runs in a fresh copy of the repository, in the devenv shell, with a cleared environment that keeps a short list of variables and no key | built | sluice `openspec/specs/equip`, `crates/sluice/src/profiles/checks.rs` |
| An MCP server that the host gives its agents reaches only the work it names | decided, not built | Boom: `an-mcp-server-reaches-only-the-labels-it-names`; flume's roadmap page |
| Plugins reach an agent by four ways: flume's own, the install's, crew's, and a folder list in the environment | built | flume `--plugin-dir`; boomdrive's activation; crew `openspec/specs/host-companions`; boom `openspec/specs/host-module` |

### Credentials of agents

| What | State | Where it was read |
|---|---|---|
| An agent runs in the host user's login environment, with its Claude account's variables over it | built | flume statement 29 and 144; `crates/flume/src/host/mod.rs`; Boom: `an-agent-gets-only-its-prompts-settings-identity-and-place-in-its-login-environment` |
| The person signs in each Claude account once; flume never signs in for an agent | built | flume `guides/agent-settings.md` |
| So every agent holds every sign-in of the person's login. On the Mac: a GitHub sign-in that writes every repository and its workflows and deletes packages, the AWS sign-ins, 1Password's command line, and the SSH key that signs an agent's commits as the person | read | `gh auth status`, `git config`, this agent's environment |
| Every agent on a host runs as the host user of the person who owns the host, with that user's files and sign-ins | decided by you, 2026-12-11, as how things are | Boom: `every-agent-on-a-host-runs-as-its-persons-user` |
| So a person signs each act with the passkey or security key itself, with a touch; no key that one touch unlocks for a while signs for a person, since any agent running as the person could use it | decided by you, 2026-12-11 | Boom: `a-person-signs-each-act-with-the-key-itself` |
| flume stops an agent's own `git push` and `sluice submit`, but not `gh pr create` or `gh api` | built | flume `crates/flume/src/profiles/agent/claude/guard.rs` |
| A host's tools get a GitHub token for one repository from the cloud, for each call, asked by the host's key. The rule leaves out an agent that uses the person's own sign-in | decided; built in the cloud | Boom: `a-repositorys-forge-tokens-come-from-the-control-plane-of-its-account`; boomdrive-cloud `openspec/specs/host-forge-tokens` |
| That token carries all of the Boomdrive App's permissions on its one repository | built | boomdrive-cloud `workers/control-plane/src/github/index.ts` |
| No person's key signs an agent's commit; a short-lived key that the cloud certifies to the host signs it | decided for hosts that the cloud manages; not built | Boom: `what-the-cloud-issues-is-the-clouds-on-every-host` |
| An agent acts as an identity of its own that the cloud issues, never with a person's | decided for the cloud | Boom: `an-agent-acts-as-a-principal-of-its-own` |
| Agents that build read the vendors alone, through each vendor's MCP server with the person's sign-in and a list of denied tools | built | boomdrive-cloud `devenv.nix`; Boom: `a-cloud-session-reads-its-vendors-through-their-mcp-servers` |
| Agents that keep things running act in the vendors with a key of their own for each vendor and environment, read for the command that uses it | decided, not built | Boom: `operations-sessions-act-in-the-vendors-with-keys-of-their-own` |
| crew's design and keep-running agents read Stripe and Cloudflare with keys of their own, kept in 1Password and read as the agent starts | decided, not built | Boom: `a-cloud-session-reads-its-vendors-through-their-mcp-servers` |
| Your hosts' own rules keep every key as a secret of the host and let nothing unattended ask 1Password's app, so your hosts' configuration keeps those keys on the host | proposed | your hosts' configuration repository: its record 0082 and its rules on secrets |
| crew's agents write crew's plans as the person, with the person's GitHub sign-in | decided | crew `docs/adr/0068` |

### Credentials of jobs

| What | State | Where it was read |
|---|---|---|
| sluice merges as a GitHub App: by its own key on a host with no cloud, or by the cloud's token for one repository | built | sluice `openspec/specs/forge-identity`; boomdrive `openspec/specs/forge-tokens` |
| sluice's git never asks a person for a credential | built | Boom: `sluices-git-never-asks-a-person-for-a-credential` |
| A check in AWS CodeBuild or GitHub Actions gets a token that reads one repository; the signing step holds the keys and runs none of the change's code | built, never run live | sluice `openspec/specs/codebuild-pool`, `actions-pool` |
| timber keeps no key. A deploy's key is a file that the host names, which timber hands to the target's own tool | built | Boom: `timber-keeps-no-credential`, `a-targets-credential-is-a-file-the-host-names`; timber `openspec/specs/host-bindings` |
| timber asks SecretSpec for a key, as a file for one run | declined by you, 2026-12-09; timber's statement still shows it as proposed | blueprints `design/timber/requirements.md`, the `[credentials]` clause |
| No machine holds a key that accepts or promotes a release. Main's CI job signs the moves that the policy makes | decided | timber statement 96; Boom: `mains-ci-job-runs-timber-follow-after-its-publish` |
| The person deploys Boomdrive Cloud's production from their Mac, its keys read from its 1Password vault as the apply runs | decided by the person, 2026-12-09 | Boom: `the-person-deploys-production-from-their-mac` |
| A GitHub job deploys each of the cloud's environments with that environment's key alone | decided | Boom: `a-github-job-deploys-each-stage-with-that-stages-key-alone` |
| Each of the cloud's environments keeps its keys in a 1Password vault of its own. SecretSpec names each key and gives it to the deploy; the job reads the vault by a 1Password service account that reads that vault alone | decided by you, 2026-12-10 | Boom: `secretspec-gives-each-stage-its-keys-from-its-vault`, `each-stages-vault-holds-the-keys-that-pick-its-vendor-accounts` |
| The cloud keeps no customer's key, and takes a key's name, never its value | decided | Boom: `the-control-plane-keeps-no-customers-credential`, `the-control-plane-takes-a-secrets-name-never-its-value` |
| A tool that reads meetings or messages for a drive names its keys; nothing says who gives their values | built | weir `openspec/specs/adapter-contract` |
| A host's one lasting key is made on the host and kept in the macOS keychain or systemd's encrypted credentials | built | weir `openspec/specs/host-key`; Boom: `the-hosts-key-is-kept-only-in-the-hosts-credential-store` |
| A person's act in Boom is signed only by their security key or passkey | built | boom `openspec/specs/persons-acts` |

## 1. Today: jobs are fenced, agents are not

```mermaid
flowchart LR
  subgraph yours["your sign-ins"]
    gh["GitHub: write all"]
    aws["AWS"]
    op["1Password"]
    key["your SSH key"]
  end
  install["Boomdrive install"] --> agent["every agent"]
  devenv["repository's devenv"] --> agent
  devenv --> check["checks"]
  yours ==> agent
  hostkey["host key"] --> cloud["Boomdrive Cloud"]
  cloud --> token["token: one repository"]
  token --> sluice["sluice merges"]
  classDef risk fill:#fde2e1,stroke:#c0392b,color:#000
  classDef ok fill:#e3f4e8,stroke:#2e7d32,color:#000
  class yours,gh,aws,op,key risk
  class check,sluice,token ok
```

A check holds no key. sluice merges with a token for one repository.
timber hands a deploy's key to the one tool that uses it. Every agent,
however, starts in your login, so it can do anything you can: push to
any repository, change its workflows, delete packages, act in AWS, and
sign its commits as you.

Three places give three answers for a vendor key. Boom reads it from
1Password as the agent starts. Your hosts' configuration keeps it on
the host. flume puts it in the Claude account's environment, where
every program the agent starts can read it.

## 2. The design: access by phase

Every agent works in one phase: inception, construction or operation.
The phase decides what the agent may reach. Inception and construction
agents read. Operation agents act. A production act waits for your yes.

| | Inception | Construction | Operation |
|---|---|---|---|
| A vendor reached with a sign-in: any vendor with an MCP server or an API description, such as WorkOS, Stripe or Cloudflare | read | read | act; in production, only with temporary access you approved |
| A vendor that trusts the cloud's identity: GitHub, AWS, Google Cloud, Azure | read | read | act; in production, only with temporary access; on GitHub, sluice alone merges |
| Keys a tool needs on the host | none | none | by name, for the one program |
| Your sign-ins | none | none | none |

An agent of another phase that needs an act, such as a check of a feature
against WorkOS, asks the operation phase, as crew's design agents ask its
operations agents today. The operation agent acts under the environment's
rules.

Each access comes one way:

| Access | Where it comes from | State |
|---|---|---|
| A vendor reached with a sign-in | a connection in the drive's gateway, which holds your sign-in: any vendor with an MCP server, or with an API description that the gateway serves as one | proposed |
| GitHub | the cloud's token for one repository, for each call | built; read-only for agents proposed |
| A vendor that trusts an outside identity: AWS, Google Cloud, Azure | the cloud as an identity provider that the vendor trusts, and a role for each phase and environment | proposed |
| The agent's own identity | the cloud, asked by the host's key, for one agent of one phase, for minutes | decided (an agent acts as itself); its shape proposed |
| A key a tool needs on the host: a meeting or message reader's token, an MCP server's key on a host with no cloud | SecretSpec, by name, when the program that names it runs | decided by you, 2026-12-14 |
| A deploy's key | the file that the host's timber settings name, which timber hands to the target's own tool | built (`a-targets-credential-is-a-file-the-host-names`) |
| Your sign-ins | your devices; no agent | proposed |

```mermaid
flowchart LR
  subgraph host["your computer"]
    ops["operation agents"]
    rest["inception and construction agents"]
  end
  subgraph cloud["Boomdrive Cloud"]
    id["agent identity"]
    gw["gateway"]
    tok["GitHub token"]
    oidc["cloud roles"]
  end
  ops --> gw
  rest --> gw
  id -.-> ops
  id -.-> rest
  gw --> vendors["vendors with a sign-in"]
  gw -. production act .-> card["your card"]
  tok --> rest
  tok --> ops
  oidc --> ops
  oidc --> rest
  classDef you fill:#e8eefc,stroke:#3557b7,color:#000
  classDef cloud fill:#e3f4e8,stroke:#2e7d32,color:#000
  class card you
  class id,gw,tok,oidc cloud
```

A phase's access is checked where the access is given, never only on the
host: the gateway checks the identity's phase, the cloud makes GitHub's
token read-only for agents, and AWS's role trusts only its phase's
identity.

## 3. The gateway, built on Cloudflare's Code Mode

Agents still run on your computer. Only the vendor sign-ins move. You
sign in to each vendor once, in the browser, as you add a connector in
Claude. An agent's settings name one MCP server, the drive's gateway, and
the agent connects with its own identity. It never holds your sign-in.

Code Mode is Cloudflare's way to serve many tools as one. The agent sees
one ordinary MCP tool, `codemode`, and writes a short JavaScript function
against typed calls such as `workos.staging.list_users()`. Claude Code
needs no change. Cloudflare's library gives four things this design needs
([how Code Mode works](https://developers.cloudflare.com/agents/tools/codemode/how-it-works/),
[MCP tools with Code Mode](https://developers.cloudflare.com/agents/tools/codemode/mcp/)):

- The agent's code runs in a new sandbox for each run, with no network,
  no files and no keys. It reaches a vendor only through a connector,
  which holds the sign-in outside the sandbox.
- A connector's method can need approval. The run then pauses, and
  `approve()` resumes the same program, or `reject()` ends it.
- Each call is recorded, with replay and rollback.
- Only the connectors that the agent's phase may have are given to its run.

```
your computer                  Boomdrive Cloud: the drive's gateway
┌────────────────────┐        ┌──────────────────────────────────────────┐
│ construction agent │──id──▶ │ codemode: the agent's JavaScript         │
│ operation agent    │──id──▶ │   sandbox: no network, no keys           │
└────────────────────┘        │       │ calls only its phase's connectors │
                              │       ▼                                  │
                              │ workos.staging      read, act            │──▶ WorkOS
                              │ workos.production   read; act pauses     │──▶ WorkOS
                              │ stripe.sandbox …                         │──▶ Stripe
                              │ record of every call                     │
                              └───────────────────┬──────────────────────┘
                                                  ▼ pause
                                        card: temporary access, one task
                                        yes ─▶ approve() ─▶ the run goes on
```

A drive may reach dozens of vendors, and hundreds have MCP servers. The
gateway knows none of them by name: each is a connection that the person
adds from a catalog of vendors with an MCP server, or by a vendor's API
description, which Code Mode's library serves as one
([MCP tools with Code Mode](https://developers.cloudflare.com/agents/tools/codemode/mcp/)).
A connection holds one sign-in for each of the vendor's environments.

The four ways it could be built:

| | Pass-through gateway | Code Mode gateway | The owner's Cloudflare portals | On each host only |
|---|---|---|---|---|
| Where | Boomdrive Cloud | Boomdrive Cloud | the drive owner's Cloudflare account | each host |
| The agent sees | every vendor tool its phase may have | one `codemode` tool | the portal's chosen tools, or the portal's Code Mode | each vendor's server |
| A production card | code of our own | the library's pause and approve | needs a Boomdrive step in front | none |
| Keys reach the agent's code | no | no | no | yes, by SecretSpec |
| Costs | most code of our own; large tool lists in the agent's context | the library is marked experimental; Cloudflare's sandboxes are in open beta on the paid plan | each owner needs Cloudflare's Zero Trust | the phase wall is only the host's |

Cloudflare's MCP server portals are out of beta
([MCP server portals](https://developers.cloudflare.com/cloudflare-one/access-controls/ai-controls/mcp-portals/)):
a portal keeps sign-ins, shows chosen tools and logs each call, and a
machine reaches it by a service token. It has no step that waits on a
person.

**My recommendation: the Code Mode gateway.** It is the only way in which
your production card is a step of the library and not code of our own,
and the agent's context stays small however many vendors a drive adds.
Pin the library's version, and prove it with a small slice first.

### What a run costs

Cloudflare bills each new sandbox
([Dynamic Workers pricing](https://developers.cloudflare.com/dynamic-workers/pricing/)),
and an agent's code is new at each run, so a run costs far more than one
call through the gateway, which needs no sandbox. Two rules keep the cost
at that one charge:

- **Two tools.** The gateway serves `call`, one connector method with the
  same phase check and the same rule for production, beside `codemode`, for code that combines
  calls. A single read pays for no sandbox.
- **Objects sleep.** The agent's connection and the vendors' are
  stateless MCP calls. A Durable Object that holds a connection open
  stays awake, and Cloudflare bills it for all that time.

The gateway counts each run for the drive, and the console's Access pages
show the count. How each plan treats the count is the cloud's
commercial matter: you chose it on 2026-12-14, and it is kept in the
cloud's private pricing pages, not here. The first slice reads the real
count from Cloudflare's analytics.

The cloud's rule that it keeps no customer's key allows this for a
vendor whose sign-in is a grant to Boomdrive's app with a token that
rotates (`the-control-plane-keeps-no-customers-credential`). A vendor
that gives only a fixed key, such as a Stripe restricted key, stays on
the host through SecretSpec, under the operation phase's user, unless you
change that rule.

A host with no Boomdrive Cloud starts each vendor's MCP server itself,
reads its key through SecretSpec, and gives each server only to the phases
it names (`an-mcp-server-reaches-only-the-labels-it-names`). It has no
temporary access, so on such a host only the operation phase's user
holds a production key.

### The first slice

You chose WorkOS in Boomdrive Cloud's staging, with a card:

1. You sign in to WorkOS once, in the browser.
2. A construction agent reads WorkOS's users through `codemode`.
3. The same agent tries to change a setting and is refused: its phase
   reads.
4. An operation agent changes a setting in an environment whose rules
   need a card. Its run pauses.
5. Your card shows the task, the call and the environment. Your yes grants
   temporary access, and the run goes on.
6. The audit log shows each call, with the agent, the phase, the
   environment and the card.

## 4. Temporary access for one task

An act in an environment passes that environment's rules, in the same
three words as every promotion: `require`, `policy` and `approvers`
(`every-tools-policy-spells-a-gate-with-require-policy-and-approvers`).
`policy = "auto"` acts at once; `policy = "manual"` waits for temporary
access that an approver grants.

```mermaid
sequenceDiagram
  participant D as design agent
  participant O as operation agent
  participant G as gateway
  participant Y as you
  D->>O: check the new sign-up flow in WorkOS production
  O->>G: codemode run: workos.production.update_…
  G-->>O: paused: production needs temporary access
  G->>Y: card: the task, the call, up to 1 hour
  Y->>G: yes, signed with your passkey
  G-->>O: the run goes on
  O->>G: more acts of the same task, recorded against the card
  Note over G: the access ends at its time or when the task ends
  O->>D: the answer
```

Your yes is signed with your passkey, as every approval is
(`every-approval-is-signed-with-its-approvers-passkey`). Temporary access
holds one agent, one environment and one task, for a time the card
names, up to one hour. The same yes gives the vendor's acting role, such
as AWS's, for that environment for the same time.

The environments are timber's installations: each one already names its
channel, its adapter and the keys its apply uses. An installation's rules
for agents' acts sit beside them, and each sign-in of a connection
belongs to one installation.

```toml
# .config/timber.toml (sketch)
[installations.control-plane.staging.agents]
policy = "auto"

[installations.control-plane.production.agents]
policy    = "manual"
approvers = ["chuck"]
access    = "1h"
```

## 5. Agents apart from your sign-ins

On a host that Boomdrive Cloud serves, agents run as two system users of
their own, apart from yours: one for the operation phase, and one for
inception and construction. Code that a construction agent runs then
cannot take an operation agent's identity. On a box nobody sits at, each
can be a container instead. You chose two users for now, and may change
it as the design goes on.

A person who tries Boomdrive on their own Mac with no cloud has Claude
Code as it is today, with every tool signed in. A second user would need
each of those set up again. With no cloud, agents run as
the person, as Claude Code does today, and the two users are a setting
the person turns on. With Boomdrive Cloud the gateway holds the vendor
sign-ins either way, and the cloud's setup offers the two users, on by
default for a host nobody sits at.

| | Trying it, no cloud | With Boomdrive Cloud | A box nobody sits at |
|---|---|---|---|
| Agents run as | you, as Claude Code does today | two users of their own; a setting | two users, or a container for each |
| Vendor sign-ins | each vendor's server on the host, as today | the gateway | the gateway |
| GitHub | your sign-in | the cloud's token, read | the cloud's token, read |
| A production act | no temporary access | your card | your card |

## 6. Who keeps the list

The list of what each phase gets is the drive's. It is short however
many vendors a drive connects: each phase has one default for every
connection (inception and construction read; operation acts), and a
connection lists only where it differs, such as Stripe live, which
operation only reads.

The list is the drive's. Boomdrive Cloud keeps it
and sends it to each host with the drive's other work settings, which a
host can pin
(`leave-a-managed-hosts-machine-to-its-manager-and-send-it-policy-controls-and-what-the-cloud-issues`).
A host with no cloud writes the same list in its install. Each repository
says which MCP servers and keys exist for its work (its devenv and its
`secretspec.toml`); the drive says which phases get them.

The console's Access pages in the mockup beside this page show it in
five parts: Connections, a searchable list of the drive's vendors;
Phases, each phase's default and its exceptions; Installations, each
timber installation's rule for agents' acts; Requests, temporary access that waits on you
or is granted; and the Audit log. Who each machine's agents run as is a
column of the console's Machines page. A change that gives a phase more
is a decision on the rail, signed with your passkey.

```toml
# the same list on a host with no cloud: flume's managed settings (sketch)
[mcp.workos]
labels = ["inception", "construction", "operation"]
act    = ["operation"]

[keys."stripe.live"]          # a SecretSpec name
labels = ["operation"]
```

## 7. Smaller things found

Each goes to the repository named, as a fix or a record, once the talk
settles the design.

- **boomdrive-cloud:** the token for one repository carries all of the
  App's permissions; an agent's token should only read.
- **boomdrive-cloud:** any environment's App key can make a token for
  every customer's installation. Someone sets the App's permissions by
  hand on GitHub, and no repository writes them down.
- **boomdrive-cloud:** two design pages still say a host clones with its
  own git access, which the token for one repository replaced.
- **flume:** its guard leaves `gh pr create` and `gh api` open to an
  agent.
- **sluice and timber:** sluice checks a key service's signature from
  the public half its policy holds; timber asks the key service each
  time.
- **timber:** nothing says how a deploy key held as a GitHub secret
  becomes the file that timber's host file names, in a CI job.
- **timber:** its statement's `[credentials]` clause still offers a SecretSpec secret leased as a file, marked proposed; you declined it on 2026-12-09.
- **sluice and timber (my reading, not stated):** a check's release
  step runs in the check's cleared environment, with no registry key.
- **boomdrive, flume, crew:** plugins reach an agent four ways; the
  install's way alone would do.

## What the talk settled

| Question | Your answer | Who decided | What it settles |
|---|---|---|---|
| How agents are kept from your sign-ins | C, a user of the agents' own, with the note "I think we need to think this through a little more holistically" | you, 2026-12-14 | The question became the whole design of access, sections 2 to 6. |
| Which agents get which access | "By label" | you, 2026-12-14 | Each MCP server, sign-in and key names the phases that get it; a kind never grants itself any. |
| Who keeps the list | "I would need to see a more high-fidelity mockup at the end to really be able to grok it"; on the mockup, "I think this is good and it's the right idea", with four notes: hundreds of vendors, a word a user would expect for temporary access, a table that grows with each vendor, and too much on one page; then approved the reworked page in its review | you, 2026-12-14 | Section 6: the drive keeps each phase's default and its exceptions; the cloud sends them to each host, and a host with no cloud writes them in its install. The console shows them on five Access pages. |
| What the other phases may do in vendors | "Read; ask ops to act" | you, 2026-12-14 | Inception and construction read; operation acts. |
| What a production card approves | "A window for one task" | you, 2026-12-14 | Temporary access for one agent, one environment and one task, up to an hour, each act recorded against the card. |
| The gateway | "I like this design conceptually"; "if we could do a small spike on this, that would go a long way" | you, 2026-12-14 | A gateway in Boomdrive Cloud on Code Mode, proven by a small slice before its claims are proposed. |
| The first slice | "WorkOS, staging + a card" | you, 2026-12-14 | Section 3's six steps. |
| How each plan treats the gateway's runs | kept in the cloud's private pricing pages | you, 2026-12-14 | The gateway counts each `codemode` run for the drive and shows it on the Access page; a `call` is not a run. |
| GitHub and AWS | "Yes, same rule" | you, 2026-12-14 | Every phase reads; operation acts; production only with temporary access. |
| Keys a tool needs on the host | "Yes, for those" | you, 2026-12-14 | SecretSpec reads a meeting or message reader's token and an MCP server's key on a host with no cloud; MCP sign-ins go to the gateway. A deploy's key stays the file that timber's host settings name: you declined SecretSpec for timber on 2026-12-09, and the question of 2026-12-14 listed deploy keys without saying so. |
| Which system users agents run as | "I could go with your recommendation of two but I want to reserve the right to change my mind" | you, for now | Two users: operation, and the rest. |
| A person's own Mac with no cloud | "I worry about the multi-user problem being too complex for a user just trying to kick the tires"; then approved section 5's proposal in the page's review | you, 2026-12-14 | With no cloud, agents run as the person, as Claude Code does today; the two users are a setting, on by default for a host nobody sits at. |

## Claims for Boom

They wait in Boom in one batch, the narrative `how-each-agent-gets-its-access@f5f80de98e7f`, which includes the nine claims below; one accept of the narrative accepts them all. `agents-run-as-two-users-of-their-own` supersedes `every-agent-on-a-host-runs-as-its-persons-user`.

**From your decisions**

| Claim | Kind | Binds | What it says | Its relation |
|---|---|---|---|---|
| `access-is-granted-by-phase` | invariant | whole system | Each phase has one default for every connection, and a connection, sign-in or key names only where it differs; a kind may say what it needs and never grants itself any. | widens `an-mcp-server-reaches-only-the-labels-it-names` from servers to sign-ins and keys |
| `only-the-operation-phase-acts` | decision | whole system | Inception and construction agents read each vendor, GitHub and AWS; only operation agents act, and another phase that needs an act asks the operation phase. | amends `operations-sessions-act-in-the-vendors-with-keys-of-their-own` and `a-cloud-session-reads-its-vendors-through-their-mcp-servers` |
| `an-agents-act-passes-its-installations-rules` | decision | timber, boomdrive-cloud | An agent's act through a sign-in passes the rules of the timber installation that the sign-in belongs to, `require`, `policy` and `approvers`: `auto` acts at once, `manual` waits for temporary access. | applies `every-tools-policy-spells-a-gate-with-require-policy-and-approvers` to agents' acts |
| `a-yes-grants-temporary-access-for-one-task` | decision | boomdrive-cloud | An approver's yes, signed with their passkey, grants one operation agent the acts of one environment for one task, for the time the card names and at most an hour; each act in it is recorded against the card. | rests on `every-approval-is-signed-with-its-approvers-passkey` |
| `github-and-aws-follow-the-phase-rule` | decision | boomdrive-cloud, sluice | The cloud's GitHub token reads for every phase and sluice alone merges; AWS trusts the cloud's agent identity and gives a role for each phase and environment; an acting role in a manual environment comes only with temporary access. | amends `a-repositorys-forge-tokens-come-from-the-control-plane-of-its-account` for agents |
| `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server` | decision | boomdrive, flume, weir | SecretSpec reads the token of a tool that reads meetings or messages, and each MCP server's key on a host with no cloud, by name, when the program that names it runs; each host names where SecretSpec reads, the drive's 1Password vault through a service account by default. | leaves a deploy's key to `a-targets-credential-is-a-file-the-host-names` |
| `agents-run-as-two-users-of-their-own` | decision | boomdrive, flume | On a host the cloud serves, agents run as two system users apart from the person's: one for operation, one for the other phases. | supersedes `every-agent-on-a-host-runs-as-its-persons-user` there |
| `a-persons-own-mac-with-no-cloud-runs-agents-as-the-person` | decision | boomdrive, flume | On a person's own computer with no cloud, agents run as the person, as Claude Code does; the agents' two users are a setting that the cloud's setup offers, on by default for a host nobody sits at. | limits `agents-run-as-two-users-of-their-own` |
| `the-drive-keeps-what-each-phase-gets` | decision | boomdrive-cloud, flume | The drive keeps each phase's default and its exceptions; the cloud sends them to each host with the drive's other work settings, and a host with no cloud writes them in its install. | rests on `leave-a-managed-hosts-machine-to-its-manager-and-send-it-policy-controls-and-what-the-cloud-issues` |

**After the first slice**

| Claim | Kind | Binds | What it says |
|---|---|---|---|
| `vendor-sign-ins-live-in-the-drives-gateway` | decision | boomdrive-cloud | Each drive's vendor sign-ins live in its gateway, made once by a person in the browser; an agent reaches a vendor only through the gateway, by its own identity. |
| `the-gateway-runs-agents-code-in-code-mode` | decision | boomdrive-cloud | The gateway serves `call`, for one connector method, and `codemode`, for code that combines calls; an agent's code runs with no network and no keys and reaches only its phase's connectors; a manual environment's act pauses the run until an approver grants temporary access; the gateway counts each run for the drive. |
| `an-agents-identity-names-its-drive-phase-and-place` | invariant | boomdrive-cloud, flume | The cloud issues each agent a short-lived identity naming its drive, phase and place, which the host gives only to an agent that runs as that phase's user. |

The first slice is work for the plan, not a claim.

## Where I read it, 2026-12-14

- Boom: `every-agent-on-a-host-runs-as-its-persons-user`,
  `a-person-signs-each-act-with-the-key-itself`,
  `an-mcp-server-reaches-only-the-labels-it-names`,
  `the-control-plane-keeps-no-customers-credential`,
  `secretspec-gives-each-stage-its-keys-from-its-vault`,
  `each-stages-vault-holds-the-keys-that-pick-its-vendor-accounts`,
  `how-timber-applies-an-environment`,
  `leave-a-managed-hosts-machine-to-its-manager-and-send-it-policy-controls-and-what-the-cloud-issues`.
- flume's statement in this repository: its settings layers, accounts
  and pools, the MCP server clause, and its managed and local layers.
- flume main: the guard still leaves `gh` open.
- Claude Code 2.1.327 on this Mac: an MCP server's `headersHelper` gives
  the headers of each connection.
- Cloudflare: [MCP server portals](https://developers.cloudflare.com/cloudflare-one/access-controls/ai-controls/mcp-portals/),
  [Code Mode](https://blog.cloudflare.com/code-mode/),
  [Code Mode for the Cloudflare API](https://blog.cloudflare.com/code-mode-mcp/),
  [how Code Mode works](https://developers.cloudflare.com/agents/tools/codemode/how-it-works/),
  [MCP tools with Code Mode](https://developers.cloudflare.com/agents/tools/codemode/mcp/),
  [Dynamic Workers in open beta](https://developers.cloudflare.com/changelog/post/2026-03-24-dynamic-workers-open-beta).
- Docker's [MCP Gateway profiles](https://docs.docker.com/ai/mcp-catalog-and-toolkit/profiles/):
  OAuth sign-ins are shared across every profile.
- AWS: [AssumeRoleWithWebIdentity](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoleWithWebIdentity.html).
