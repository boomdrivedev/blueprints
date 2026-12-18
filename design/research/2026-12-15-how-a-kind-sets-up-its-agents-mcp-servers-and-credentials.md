# How a kind sets up its agents, their MCP servers and their credentials

A research talk, 2026-12-15, held with the person by the design agent's
researcher.

## What this designs

flume starts every agent from a kind: flume's recipe for a piece of
work, with its steps and the agent that each step starts. The talk of
2026-12-09 to 2026-12-14 decided what each phase may reach and where the
vendor sign-ins live: in the drive's gateway in Boomdrive Cloud. This
page designs the rest. It shows how an agent's MCP servers and
credentials come together when flume starts it, from six levels: the
agent's own Claude setup, the host, the repository, the kind and its
steps, the phase, and the drive's gateway. It says what each level owns,
which one wins where two name the same server, and how a kind's servers
meet the gateway.

## Where things stand

Read on 2026-12-15 at GitHub's main of flume (`1c49a216`),
boomdrive-cloud (`598f94c8`), boomdrive (`b6f8f1a7`) and crew
(`850f8370`), in Boom, and on deneb in this agent's own environment.

| What | State | Where it was read |
|---|---|---|
| flume starts Claude Code with flume's own plugin, the step's model and instructions, and the host user's login environment with the Claude account's variables over it | built | flume `openspec/specs/agent-profile`; Boom: `an-agent-gets-only-its-prompts-settings-identity-and-place-in-its-login-environment` |
| Each setting of an agent comes whole from the first of eight levels that gives it: the launch, then the host's settings for the repository, the kind, the stream and every agent, then the repository's, then the kind's | built | Boom: `an-agents-settings-are-resolved-at-its-start-from-the-layers-in-order`; flume's statement, clause 32 |
| A level may give Claude Code's own settings. flume writes them to a file that `--settings` names, and refuses a key that the account, flume or a person owns, and any value shaped like a credential | built | flume `openspec/specs/own-settings`, `crates/flume/src/profiles/agent/claude/settings.rs` |
| That list of refused keys holds none of Claude Code's keys for MCP servers, so a kind or a repository can turn on every server of a repository's `.mcp.json` for its agents | built; my reading | the same file |
| A Claude account is a folder and the variables that the host's settings name for it. The folder holds the Claude sign-in, your settings, your plugins, your instructions, the claude.ai connectors of the sign-in, and each vendor sign-in made in it | built | your host's flume settings; `~/.claude-sub-amadden` on deneb |
| Agents and your own Claude sessions share those folders. Every agent gets your plugins, such as Plannotator and Crit, your Gmail, Drive and Calendar connectors, your own instructions, and the Cloudflare, WorkOS and Stripe sign-ins that you made in the folder | built | the same; boomdrive-cloud `devenv.nix` |
| Plugins reach an agent four ways: flume's own, the install's, crew's, and a list of folders in the account's variables | built | the talk of 2026-12-09; your host's flume settings |
| A repository's devenv writes `.mcp.json` and approves each server that it names; the account's settings approve every repository's servers | built | `devenv.nix` of boomdrive and boomdrive-cloud; Boom: `boomdrives-devenv-declares-its-mcp-servers`; the account's `enableAllProjectMcpServers` |
| A host may name its MCP servers and the phases that may have each one, and no kind adds a server | decided, not built; flume's own list of clauses holds it back until the question of how a host's servers reach an agent is answered | Boom: `an-mcp-server-reaches-only-the-labels-it-names`; flume `crates/flume-conformance/src/clauses.rs` |
| Each phase has one default for every connection of a drive, and a kind never grants itself access | decided by you, 2026-12-14 | Boom: `access-is-granted-by-phase`, `the-drive-keeps-what-each-phase-gets` |
| A kind may declare its phase, and the host's settings may give it another | built | flume's statement, clause 180 |
| On a host that the cloud serves, agents run as two users of their own. Each phase's work runs as its user, in a clone of that user's | decided by you, 2026-12-14; the parts for flume proposed on 2026-12-15 | Boom: `agents-run-as-two-users-of-their-own`, `each-place-runs-as-its-phases-user-in-that-users-own-clone`, `a-hosts-users-name-the-labels-whose-places-run-as-them` |
| The drive's gateway serves four tools. An agent reaches it as one HTTP MCP server, and the server's headers carry an identity that the cloud issued for the agent's drive and phase | decided by you, 2026-12-14; proven by the spike, not built | Boom: `the-gateway-runs-agents-code-in-code-mode`, `an-agents-identity-names-its-drive-phase-and-place`; boomdrive-cloud `design/research/2026-12-14-code-mode-gateway-spike` |
| On a host with no cloud, SecretSpec reads an MCP server's key by name when the program that names it runs | decided by you, 2026-12-14 | Boom: `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server` |
| Given `--strict-mcp-config` and a list, Claude Code loads the servers of that list alone: the claude.ai connectors and a plugin's own servers drop out. Tools that a plugin adds through its hooks module stay | read | Claude Code 2.1.327 on deneb, three runs on 2026-12-15 |

## 1. Today: six levels add to an agent, and none takes away

```mermaid
flowchart LR
  folder["your Claude folder<br/>plugins · connectors · vendor sign-ins"] --> agent["agent"]
  plugins["plugins<br/>four ways"] --> agent
  repo["repository<br/>.mcp.json"] --> agent
  host["host settings"] --> agent
  kind["kind and its steps"] --> agent
  flume["flume"] --> agent
  classDef risk fill:#fde2e1,stroke:#c0392b,color:#000
  classDef ok fill:#e3f4e8,stroke:#2e7d32,color:#000
  class folder,plugins,repo risk
  class host,kind,flume ok
```

Each level adds servers and settings; no level removes one. An agent
that builds a change in boomdrive-cloud holds your WorkOS, Stripe and
Cloudflare sign-ins and your Gmail, whatever its phase. Your host's
settings ask each building agent, in words, never to post to
Plannotator's inbox, which a plugin in your folder offers every agent.
The agent holding this talk got that plugin's instruction with its
first prompt.

## 2. The design: flume writes each agent's whole list

When flume starts an agent, it writes one list of the agent's MCP
servers and starts Claude Code with that list alone
(`--strict-mcp-config --mcp-config <the list>`). No server reaches the
agent from anywhere else. This holds on every host by default.

```mermaid
flowchart LR
  subgraph levels["each level"]
    drive["drive<br/>phase defaults · gateway"]
    host["host<br/>its servers · users · accounts"]
    repo["repository<br/>its servers"]
    kind["kind<br/>what each step needs"]
  end
  levels --> flume["flume, at the start<br/>writes one list"]
  flume --> list["the agent's list"]
  list --> agent["agent<br/>loads the list alone"]
  folder["agent's Claude folder<br/>sign-in · install's plugins"] --> agent
  classDef ok fill:#e3f4e8,stroke:#2e7d32,color:#000
  class flume,list ok
```

The list holds, in this order:

1. flume's own server.
2. The drive's gateway, `gateway`, where the drive has one: one HTTP
   server, whose headers come from flume host for this agent alone.
3. The host's servers that the agent's phase may have.
4. The repository's servers, which its devenv names.

The file flume writes for a construction agent in boomdrive-cloud:

```json
{
  "mcpServers": {
    "flume": { "command": "/Library/Application Support/Boomdrive/flume", "args": ["mcp"] },
    "gateway": {
      "type": "http",
      "url": "<the drive's gateway>/mcp",
      "headersHelper": "/Library/Application Support/Boomdrive/flume identity --headers"
    },
    "mcp.devenv.sh": { "type": "http", "url": "https://mcp.devenv.sh" },
    "cloudflare-docs": { "type": "http", "url": "https://docs.mcp.cloudflare.com/mcp" }
  }
}
```

A headers helper is a setting of Claude Code for a server that it
reaches over the network: a command that Claude Code runs each time it
connects to that server, which prints the headers that Claude Code then
sends with each request. flume's command asks flume host for this
agent's identity and prints it as the `Authorization` header. So no file
and no variable of the agent holds the token, and a fresh one comes at
each connection. The gateway spike reached its gateway this way.

```
$ flume identity --headers
{"Authorization": "Bearer eyJhbGciOiJFUzI1NiIs…"}
```

Each step of a kind gives its own model, mode, instructions and Claude
Code settings, as flume does today, and names its own needs, so one step
may need the gateway and the next none. The phase holds for the whole
piece of work. It picks the user that the work runs as and that user's
copy of the repository, and both stay the same from step to step. A
step that needs to act asks the operation phase, as every other agent
does.

Claude Code's own settings for MCP servers become flume's:
`enableAllProjectMcpServers`, `enabledMcpjsonServers`,
`disabledMcpjsonServers`, `allowedMcpServers` and `deniedMcpServers`.
flume refuses a level that writes one, as it refuses a level that writes
the model or the environment.

### Your own setup, where agents run as you

A person who runs Boomdrive on their own computer with no Boomdrive
Cloud may want Claude to work as they set it up. The host's settings
may turn that on where the host's agents run as the person:

```toml
# flume's host settings, on your own computer with no cloud
[agents]
servers = "account"    # the default is "listed"
```

flume then starts Claude Code with no strict list: the agent gets the
servers of the person's Claude folder, its connectors and its plugins,
and flume adds the host's servers for the phase. flume refuses the
setting on a host whose agents run as users of their own, since nothing
of the person's is in their folders and a vendor is reached only
through the gateway there.

### What each level owns

| Level | Owns | Never gives |
|---|---|---|
| The agent's Claude folder | the Claude sign-in; the install's plugins | your plugins, connectors, settings or vendor sign-ins |
| The host | its Claude accounts and agent users; each kind's phase; its own servers, each with the phases that may have it; where SecretSpec reads; whether agents that run as its person keep that person's setup | a vendor's key to a drive that has a gateway |
| The drive | its connections and their sign-ins; each phase's default and exceptions; its gateway | anything that runs on a host |
| The repository | its tools, and the MCP servers that its devenv names | a sign-in, a key or a phase |
| The kind and its steps | the program, model, mode, prompts and Claude Code's own settings; the servers each step cannot work without | a server, a sign-in, a key or its own phase |
| The phase | what each agent reaches, from the drive's defaults and exceptions | |

A repository's server is one of the repository's tools. An agent can
already run any program of the repository and reach any address from its
shell, so a server that holds no sign-in gives it nothing new. What
gives access is a sign-in, and the agent's Claude folder holds none
apart from Claude's own. A repository's server that needs a vendor
sign-in finds none, and the agent reaches that vendor through the
gateway instead.

## 3. One name for each server and connection

Each MCP server and each connection has one name, the same on every host
and drive.

A connection is one vendor account or environment, such as WorkOS
Staging (`vendor-sign-ins-live-in-the-drives-gateway`). Its name has two
parts: the vendor, from the gateway's catalog of vendors, and the
environment, which the drive names when it adds the connection, as
timber names its installations. So WorkOS is the vendor, and
`workos.staging` and `workos.production` are two connections of it.

Each connection holds a key that reaches its own environment alone, such
as a WorkOS key made in the Staging environment. So the vendor itself
refuses a call past the connection's environment, and no agent reaches
production through a staging connection, whatever the gateway's code
does. A connection is what its key reaches. WorkOS's own sign-in
reaches every environment of the team, so no connection holds it.
Stripe's restricted keys work the same way: one for the sandbox, one
for live.

A person who adds a connection gives three things: its name, its key,
and the timber installation whose gate its acts pass. The key goes in
once, on the Connections page, and never in a file. Nothing else is a
setting of the connection:

```toml
# the drive's connections, as Boomdrive Cloud keeps them (sketch)
[connections."workos.staging"]
installation = "control-plane.staging"

[connections."workos.production"]
installation = "control-plane.production"

[connections."stripe.live"]
installation = "control-plane.production"
```

| What | Where it comes from | State |
|---|---|---|
| The vendor | the name's first part | this talk |
| Whose name the vendor's own log shows | what was added: a key made in WorkOS shows as that key, the drive's | this talk |
| Which phase reads and which acts | the drive's phase list | decided: `access-is-granted-by-phase` |
| Whether an act waits for a person, and whose yes | the installation's gate in the repository's `.config/timber.toml`: `policy`, `approvers` and `access` | built in timber `ac033804`; decided for agents' acts: `an-agents-act-passes-its-installations-rules` |
| What the vendor lets the key do | the key's own permissions, such as a Stripe restricted key made to read only | the vendor's |

```toml
# the drive's phase list (decided)
[phases]
inception    = "read"
construction = "read"
operation    = "act"

[[exceptions]]
connection = "stripe.live"
phase      = "operation"
gets       = "read"
```

```toml
# boomdrive-cloud's .config/timber.toml: the gate a promotion passes,
# with access for agents' acts
[installations.control-plane.staging.agents]
policy = "auto"                 # acts go at once

[installations.control-plane.production.agents]
policy    = "manual"            # each act waits
approvers = ["@release"]        # a team of the account
access    = "1h"                # a yes covers one task, up to 1h
```

An operation agent's act on `workos.production` passes three steps.
The phase list gives operation acts. The gate of
`control-plane.production` is `manual`, so the act waits, and a card
goes to `@release`. A member of `@release` says yes with their passkey,
and the task may act for up to an hour
(`a-yes-grants-temporary-access-for-one-task`). Then the gateway calls
WorkOS with the key made in Production, which reaches nothing else. A
construction agent's act stops at the first step. A staging act passes
the same steps, and its gate is `auto`, so it goes at once.

```mermaid
flowchart LR
  agent["operation agent<br/>workos.production<br/>.update_organization"] --> phases["1. phase list<br/>operation acts"]
  phases --> gate["2. the gate<br/>control-plane.production<br/>manual: waits"]
  gate --> vendor["3. WorkOS<br/>the Production key"]
  gate -.-> card["a card for @release<br/>a yes, signed: up to 1h"]
  phases -.-> stop["a construction agent<br/>stops here"]
  classDef ok fill:#e3f4e8,stroke:#2e7d32,color:#000
  classDef bad fill:#fde2e1,stroke:#c0392b,color:#000
  classDef acc fill:#efe5c8,stroke:#7d6110,color:#000
  class phases ok
  class gate acc
  class stop bad
```

The cloud keeps a connection's installation today, with its vendor, its
environment and the most it gives any phase, read or act (boomdrive-cloud
`packages/page-socket/src/answer-claim.ts`, `09cba307`). The phase list
and the gate say the same once each, so the connection drops the most it
gives.

This changes two accepted claims. `vendor-sign-ins-live-in-the-drives-gateway`
let two connections share one sign-in where the vendor's sign-in reaches
both, and the gateway pinned each call to its environment, and gave each
connection the most it gives any phase. Its new version gives each
connection a key or sign-in that reaches its environment alone and its
installation, and leaves what each phase gets to the phase list.
`the-control-plane-keeps-no-customers-credential`
lets the cloud keep a customer's rotating grant alone. Its new version
also lets it keep a key that reaches one vendor environment alone,
which a person adds for a connection, kept encrypted as a grant's token
is and deleted when the connection goes.

The connection's name is the object that the agent calls in a codemode
run:

```js
const users = await workos.staging.list_users();
await workos.production.update_organization(…);  // refused: construction reads
```

A family tool's server takes the tool's name, such as `flume`. A host
with no cloud names its vendor servers as the drive names its
connections, such as `stripe.sandbox`. A repository's servers keep the
names its devenv gives them, and only that repository's own kinds name
them.

A kind's step names the servers it cannot work without, by these names.
flume meets each need before the agent starts:

| The step needs | flume meets it with |
|---|---|
| `flume` | flume's own server |
| a vendor, such as `workos` | any connection of that vendor that the agent's phase gets through the gateway; on a host with no cloud, the host's servers of that vendor that the phase may have |
| one connection, such as `workos.production` | that connection alone, where the phase gets it |
| a repository's server | the server of that name in the repository's list |

```toml
# crew's kind: an operation step that rolls a release out
[[kinds.roll-out.stages]]
name  = "roll-out"
needs = ["flume", "cloudflare"]
```

Where the agent's phase gives no connection or server of a name the
step needs, the step waits before its agent starts, and flume's status
names the server and the phase. The step gets every other server that
its phase gives.

## 4. Which level wins

| Where two levels give | The one that wins |
|---|---|
| a setting: the model, mode, instructions, or a key of Claude Code's own settings | the first level that gives it, whole, as flume does today |
| a server of one name | flume's own, then the drive's gateway with the name of each vendor it connects, then the host's, then the repository's; flume drops the later one, and its status names it |
| what an agent reaches | its phase alone; a host's server names the phases that may have it, and no level below the drive gives a phase more |
| the phase of a piece of work | the host's settings alone, which the install writes for each kind and the cloud sends for the drive; a kind's own word sets only its share of the stream's agents |
| Claude Code's own keys for MCP servers | flume's list |

A kind's word cannot set its phase because a repository declares its
own kinds, and any branch can change that declaration. A branch that
declared its kind an operation kind would then run as the operation
user, with an operation agent's access.

```toml
# flume's host settings: the phase of each kind, as the install writes it
[kinds.research]
label = "inception"

[kinds.change]
label = "construction"

[kinds.fix]
label = "operation"
```

## 5. How a kind's servers meet the gateway

The gateway is one server in the agent's list. Its four tools are the
only vendor tools that the agent sees, however many vendors the drive
connects. The kind's and the repository's servers hold no sign-in, so
they never meet a vendor.

```mermaid
sequenceDiagram
  participant F as flume host
  participant A as agent, as the construction user
  participant H as headers helper
  participant C as Boomdrive Cloud
  participant G as drive's gateway
  F->>F: the work's phase is construction, from the host's settings
  F->>F: the step needs workos: construction reads workos.staging
  F->>A: start, with the list: flume, gateway, the repository's servers
  A->>H: connect to gateway
  H->>F: my identity, with the start's own secret
  F->>C: an identity for this drive, construction, this work and task, signed with the host's key
  C-->>F: a token for ten minutes
  F-->>H: Authorization header
  H-->>A: the header
  A->>G: a codemode run, with the header
  G->>G: construction reads each connection
```

The host's key stays with flume host, which runs as the host user. The
agent's user gets a token for its own phase that lasts ten minutes, and
a program that the agent runs as that user can get no other phase's
token.

## 6. The agent's own Claude setup

On a host with agent users, each Claude account has a folder for each
agent user, in that user's home. The install makes it and writes the
install's plugins into it by Claude Code's own commands
(`the-set-installs-its-plugins-into-claude-code-only-by-claude-codes-own-commands`).
The person signs each Claude account in to it once, at setup. It holds
the Claude sign-in and nothing of the person's. Plugins then reach an
agent one way, the install's, with flume's own plugin beside it.

```
~_boomdrive-build/.claude-agents/<account>/   one Claude account, for one agent user (sketch)
├── the Claude sign-in                                 made once, at setup
├── settings.json                                      the install's
└── plugins/                                           the install's: boom, sluice, crew
```

On a person's own computer with no cloud, agents run as the person and
use the person's folders, as Claude Code does
(`a-persons-own-mac-with-no-cloud-runs-agents-as-the-person`). flume's
list still decides the servers unless the host's settings give the
person's own setup.

## 7. A host with no cloud

A host with no cloud has no gateway. Each vendor server is the host's
own, named as a connection is, with the phases that may have it, and
SecretSpec reads its key when the agent connects to it.

```toml
# flume's host settings (sketch)
[mcp."stripe.sandbox"]
url    = "https://mcp.stripe.com"
key    = "stripe.sandbox"     # a SecretSpec name; flume never holds the value
labels = ["operation"]
```

flume gives the server a headers helper that asks SecretSpec for the
key, so no file and no variable of the agent holds it.

## 8. What the page shows of each agent

flume knows each agent's program, model, effort, mode, the user it runs
as, its phase and its whole list of servers. The drive's page shows them
in each run of a piece of work's drawer: the program by its icon, the
model, effort and mode beside it, and a Servers list that opens to give
each server, the level it came from and what it reaches, with each need
and each server left out.

```
code   run 1 · started 14:02 · running
  [Claude]  Claude Code · Opus 5.5 · effort high · mode full
            construction (the host's settings) · runs as _boomdrive-build · account studio
  ▸ Servers 4 · flume's list
      flume            flume           this piece of work
      gateway          the drive       reads workos.staging, workos.production, stripe.sandbox
      mcp.devenv.sh    the repository  no key
      cloudflare-docs  the repository  no key
      left out: stripe, the repository's: the gateway gives stripe
  ▸ Needs 1 met
      workos: met by workos.staging, workos.production
```

Where a host gives its agents their person's own setup, the list names
flume's own server and the host's, and says that the person's own
Claude adds servers and connectors that flume does not list.

flume tells the drive these facts in a new event of its store at each
start (sketch):

```
AgentStarted {
  place, stage: "code", run: 1,
  program: "claude", model: "claude-opus-5-5", effort: "high", mode: "full",
  user: "_boomdrive-build", account: "studio",
  phase: { name: "construction", from: "host" },
  servers: "listed",
  list: [
    { name: "flume", from: "flume" },
    { name: "gateway", from: "drive",
      connections: [{ name: "workos.staging", gets: "read" }, …] },
    { name: "mcp.devenv.sh", from: "repository" }, …
  ],
  needs:   [{ name: "workos", met_by: ["workos.staging", "workos.production"] }],
  dropped: [{ name: "stripe", from: "repository", by: "drive" }]
}
```

The event holds names and where each came from: never a key, a header,
a command's output or an address with a token in it. `flume status`
reads the same facts.

## 9. One design for every key

The talk came back on 2026-12-17 to ask whether each drive may have one
token to its store of keys, kept in Boomdrive Cloud; whether a key is
pushed to a host or pulled by it; and whether one gateway can serve
agents and tools. You asked for one design rather than an answer to
each case. Most of it is decided, and it needs nothing new in the short
term. It follows the common practice: keys in a secrets manager, read
at the moment of use, a key for each environment, a person's yes for
production, and later, signed identities in place of stored tokens.

### Where things stand

Read on 2026-12-17 in Boom and on the stores' own pages.

| What | State | Where it was read |
|---|---|---|
| timber's deploy reads each key that a target names through SecretSpec, at the moment of use, from a vault of that installation's own. timber's setup makes the vault's read-only service account and puts its token in the installation's GitHub environment | decided by you, 2026-12-17 | Boom: `timber-gets-each-credential-through-secretspec`, `timbers-setup-makes-each-installations-github-environment`, `timber-keeps-no-credential`, `a-targets-credential-is-a-file-the-host-names` |
| A host's SecretSpec reads by default from the drive's 1Password vault, through a service account that reads that vault alone, whose token the host keeps in its keychain | decided by you, 2026-12-17 | Boom: `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server` |
| eddy's reader of Wispr Flow signs in once on each machine and keeps and renews that sign-in in the machine's keychain | decided; eddy has no code yet | Boom: `eddys-wispr-part-reads-wispr-flows-remote-mcp-server`; eddy main `3f2e7f5` |
| The cloud keeps no customer's key, other than a renewing grant to Boomdrive's own app | decided | Boom: `the-control-plane-keeps-no-customers-credential` |
| The gateway keeps agents' vendor keys and sign-ins and makes each call itself | decided | Boom: `vendor-sign-ins-live-in-the-drives-gateway`, `the-gateway-runs-agents-code-in-code-mode` |
| SecretSpec reads 34 stores | read | secretspec.dev, its providers |
| 1Password's Credential Broker trades a GitHub Actions job's signed identity for the keys that the job may read, with no token kept. It has no command line or API yet | read, public preview | 1password.com, the Credential Broker's pages of 2026-06-15 and 2026-07-28 |

### The rules

1. No key in a repository, ever. Decided.
2. A tool's key lives in the drive's own secrets manager, one vault for
   each installation, and is read at the moment of use for one run.
   Decided, 2026-12-17.
3. An agent never holds a key. The gateway makes its calls. Decided.
4. A key kept on a machine is in weir's store: the host's own key, a
   person's own sign-in such as Wispr's, and a vault's token on a host.
   Built.
5. One set of rules says who gets what: the phase list and each
   installation's gate. Decided.
6. Later, store by store, a signed identity replaces each stored token,
   and nothing else changes. My proposal.

timber, sluice and eddy are code from a release that a person reviewed,
so each may hold a key for one run, as any deploy does. An agent runs
code that a model wrote a minute ago, so it never holds a key. The
gateway serves agents alone, and no tool goes through it.

### Where each thing is

```mermaid
flowchart TB
  subgraph top[" "]
    repo["the repository<br/>timber.toml: each installation,<br/>its gate, its key's name<br/>no key, ever"]
    vault["1Password, the drive's<br/>a vault for each installation<br/>a read-only service account for each"]
    cloud["Boomdrive Cloud<br/>the phase list · the gateway<br/>each agent's identity<br/>no vault's token"]
  end
  subgraph bottom[" "]
    env["GitHub environment live<br/>the token of one vault<br/>main alone"]
    host["a host, such as deneb<br/>keychain: each vault's token it needs<br/>SecretSpec: which vault for each installation"]
    member["a member's own machine<br/>eddy · their Wispr sign-in<br/>in the keychain"]
  end
  env -->|reads one vault| vault
  host -->|reads its vaults| vault
  host -->|an agent's call| cloud
  classDef acc fill:#efe5c8,stroke:#7d6110,color:#000
  class vault acc
```

A key moves only from a vault to one run. SecretSpec reads it at the
moment of use, gives it to the target's tool as a file in memory or a
variable of that run, and it is gone when the run ends.

```
timber apply site/live           (GitHub environment live, main)
  SecretSpec reads CLOUDFLARE_SITES from vault boomdrive-site-live,
    with live's token
  wrangler gets it as a file in memory, and deploys
  gone when wrangler ends; the log shows ****
```

### Now, and later

| | Now: what you accepted | Later, store by store |
|---|---|---|
| A tool's key | a vault for each installation; a read-only token for each vault, in each GitHub environment and each deploying host's keychain | the vault trusts a run's signed identity, and its token goes; one line of SecretSpec's settings changes, and no repository |
| An agent's key | in the gateway | the same |
| A person's own sign-in | on the person's machine | the same |

The later step waits on the store, and nothing in the short term needs
it. 1Password's Credential Broker does it for GitHub Actions, in public
preview. Since SecretSpec reads 34 stores, a drive can choose a store
other than 1Password with no change to any tool.

### One command for every vault: timber init

My proposal: the person runs one command in a repository, through
timber's setup skill, so their agent drives it and they only paste keys.
It reads timber's policy, which already lists each installation, the
keys its deploy needs, and where its deploy runs. For each installation
it does four things, and run again it does only what is missing:

1. It makes the 1Password vault, if there is none.
2. It makes the service account that reads that vault alone.
3. It asks the person to paste each key the vault lacks.
4. It puts the vault's token where the deploy runs: the installation's
   GitHub environment for a deploy in GitHub Actions, or the keychain of
   the host it runs on for a deploy that runs as a flume run.

```
$ timber init                                  boomdrive-cloud, on deneb (sketch)
installation              deploy runs in   vault   keys     token
control-plane/staging     GitHub Actions   there   2 of 2   GitHub environment staging
control-plane/production  GitHub Actions   made    1 of 2   GitHub environment production
docs/live                 a flume run      there   1 of 1   this host's keychain

WORKOS_API_KEY for control-plane/production is missing.
paste it (hidden) ▸
all set. run timber init again any time; it does only what is missing.
```

A deploy that runs as a flume run goes to any host of the drive that can
take it, and Boomdrive Cloud offers it only to such hosts
(`an-apply-runs-wherever-the-operator-binds-it`, decided). A host can
take it once it holds that vault's token, so running `timber init` on a
host is how that host becomes able to deploy that installation. Most
deploys run in GitHub Actions, so most hosts never need it. On a host,
`timber init` writes SecretSpec's own file, which the person never
edits, and keeps the vault's token in weir's store:

```toml
# ~/.config/secretspec/config.toml (sketch)
[providers.docs-live]
uri         = "onepassword+token://boomdrive-docs-live"
# the vault's token is not here: timber init keeps it in weir's store,
# and timber gives it to SecretSpec when a deploy runs
```

The list of keys comes from what each repository already declares:
timber's policy names each target's key, and a repository whose own
program reads keys, as the cloud's deploy does, lists them in its
`secretspec.toml`.

| | A. timber init, driven by its skill | B. An agent alone | C. A new tool |
|---|---|---|---|
| Costs | timber's setup grows these steps | each run improvised from `op` and `gh` commands; nothing does it the same way twice | a tool to build, release and keep, for steps timber already does half of |

I recommend A. A vault for each installation means one leak opens one
installation's keys. `timber init` makes and checks every vault, so the
number of vaults costs the person no work. One vault for each stage
would mean fewer vaults, but a staging job's token would then read every
staging key.

### The job uses SecretSpec's own names

SecretSpec already names the store in `SECRETSPEC_PROVIDER`, and each
store reads its own token from a variable of its own, such as
1Password's `OP_SERVICE_ACCOUNT_TOKEN`. SecretSpec has no store-neutral
name for a token (secretspec.dev, its provider credentials). My
proposal: the GitHub environment holds those names as they are, and
nothing of timber's. `timber init` writes the store's own token name
for the store it makes, so a drive changes store by running it again.

```yaml
env:
  SECRETSPEC_PROVIDER: ${{ vars.SECRETSPEC_PROVIDER }}             # was vars.TIMBER_VAULT
  OP_SERVICE_ACCOUNT_TOKEN: ${{ secrets.OP_SERVICE_ACCOUNT_TOKEN }}  # the store's own name
```

### How it fits timber, flume and sluice

| Tool | Its part | State |
|---|---|---|
| timber | An installation is the unit: one vault, one gate, one GitHub environment. Its setup makes all three with the operator's own sign-ins, and its apply reads each key through SecretSpec | decided, 2026-12-17 |
| flume | Starts each run, and gives an agent its server list and its identity. It never touches a key | this talk |
| sluice | A gate job that needs a key, such as a check against staging, takes it as timber's apply does, from a vault of its own. Today sluice's GitHub environment holds its App key itself | my proposal |
| Boomdrive Cloud | The phase list, the gateway and each agent's identity. It holds no vault's token | decided |

### One token for the drive, kept in the cloud

Not taken. The cloud keeps no customer's key, other than a renewing
grant to Boomdrive's own app
(`the-control-plane-keeps-no-customers-credential`). A vault's token is
a fixed key, and one that reads every installation's keys would open
them all at once. `timber init` already gives the set-up-once that the
idea was after: it makes each vault's token and puts it where each
deploy runs.

### Two places for keys, one job each

A key lives in one of two places, and each has one way in.

1. A key kept on the machine, such as the host's own key, a person's own
   sign-in or a vault's token on a host, goes in weir's store: macOS's
   keychain through its own `security`, or a Linux user's `systemd-creds`
   (built, weir main `ebd2824e`, `crates/weir-attach/src/key.rs`, which
   keeps a tool's secret beside the host's key).
   An updated tool reads it with no ask
   (`the-hosts-key-is-read-through-macos-own-security`), and weir can
   write it on a Linux server.
2. A key kept in a vault, such as an installation's deploy key, comes
   through SecretSpec (decided, 2026-12-17).

Where the two meet, in a deploy on a host, timber takes the vault's
token from weir's store and gives it to SecretSpec in the store's own
variable, as GitHub Actions gives it from the environment's secret.

```mermaid
flowchart LR
  tool["a tool<br/>timber · eddy · flume host"] --> weir["weir's store<br/>keys kept on the machine"]
  tool --> ss["SecretSpec<br/>reads a vault"]
  ss --> vault["a vault<br/>an installation's keys"]
  weir -.->|on a host: the vault's token| ss
```

SecretSpec's own keychain store is not used. In its own words, "macOS
binds every keychain item to the code signature of the program that
created it", and a build from Nix gets a new signature with each
release, so "macOS therefore asks for the login keychain password the
first time the new build reads each secret" (secretspec.dev, its keyring
store). It asks once for each key, not at every read, but again after
every release of the tool that reads it. So after each update someone
types the password for each key, and a deploy waits until they do.

| | A. Two places, one job each | B. weir as one of SecretSpec's stores | C. SecretSpec's keychain store |
|---|---|---|---|
| How | weir's store for what is on the machine; SecretSpec for what is in a vault | every tool reads through SecretSpec, which reads the machine's keys through a weir program | every tool reads through SecretSpec, which reads the keychain itself |
| Costs | two libraries in a tool that needs both | an extra step and a program for SecretSpec's new protocol, and weir reading through SecretSpec, which reads through weir | after every update, the password once for each key, and a deploy waits for it |

I recommend A. It is what weir and SecretSpec already do, each read is
one step, and nothing calls back into itself.

### Wispr

No change. eddy's Wispr part keeps and renews the member's sign-in in
the machine's own store, as its accepted claim says, through weir's
store, which already keeps a tool's secret. eddy has no code yet (eddy
main `3f2e7f5`). weir's held step, which reads a reader's key through
SecretSpec, fits a fixed key kept in a vault. A sign-in that renews
stays in weir's store, since two machines that renew one sign-in end
each other's.

## The choices

### How a connection reaches one environment

| | A. A key per environment | B. Both, the drive's choice | C. One shared sign-in |
|---|---|---|---|
| What keeps a staging call off production | the vendor | the vendor, or the gateway for a shared sign-in | the gateway's own check, for each vendor |
| Costs | the cloud keeps a fixed key that a person made, which its rule allowed for rotating grants alone; the person makes and replaces each key | the same rule change, and two ways to keep in the gateway | a gap in the gateway's check could let a staging call reach production |

You chose A.

### How an agent gets its MCP servers

| | A. flume writes the whole list | B. flume adds to what is there | C. Claude Code's machine policy |
|---|---|---|---|
| What reaches an agent | the list alone | the list, the Claude folder's servers, the plugins' and the repository's | what a policy file of the machine allows |
| Status shows | every server, with the level it came from | flume's servers alone | flume's servers alone |
| Costs | flume lists its own server, which its plugin gives today | the person's connectors and sign-ins stay with every agent | the policy binds every user of the machine and cannot differ by phase |

You chose A as the default, with B on a host where agents run as you.

### What a repository's servers are

| | A. Its tools | B. Each needs the drive's yes | C. None reach an agent |
|---|---|---|---|
| Costs | none new: an agent runs the repository's programs already | a list to keep for each docs server | each repository's docs servers move to each host |

You chose A.

### Where the phase comes from

| | A. The host's settings alone | B. The kind's, unless the host's settings give another |
|---|---|---|
| Costs | the install writes a phase for each kind; a kind that none names runs in no phase and reaches no connection | a branch that changes its repository's kind picks its own access |

You chose A.

### Where an agent's Claude setup comes from

| | A. Folders of the agent users' own; the person's on their own computer | B. Folders of the agents' own everywhere | C. A token for each account | D. The person's folders, shared |
|---|---|---|---|---|
| Costs | the person signs each Claude account in once for each agent user | one more sign-in for each account on the person's own computer | one sign-in for each account; flume carries a token for a year through herdr to each agent | every agent keeps the person's plugins, connectors and sign-ins |

You chose A.

### What a step says

| | A. Names what it needs | B. Names what it needs, and gets only those | C. Nothing |
|---|---|---|---|
| Costs | each step that needs a server names it | a step must name every server it uses | a missing server shows only when the agent fails to reach it |

You chose A, with one name for each server, the same on every host and
drive.

## What the talk settled

| Question | Your answer | Who decided | What it settles |
|---|---|---|---|
| How an agent gets its MCP servers | "I think flume writes the list although we want to maybe have some flexibility here. I think we want to consider the use case where somebody is just running boomdrive locally and just wants Claude to work the way they already have it set up. I think the default needs to maybe be the flume-controlled list" | you, 2026-12-15 | Section 2: flume writes each agent's whole list by default. |
| Where an agent may keep its person's own setup | Only where agents run as you | you, 2026-12-15 | Section 2: a host whose agents run as its person may give them the person's setup; flume refuses it on a host with agent users. |
| What a repository's servers are | Its tools | you, 2026-12-15 | Section 2: every step of a repository's work gets them; a vendor sign-in comes only through the gateway or the host. |
| Where the phase comes from | The host's settings alone | you, 2026-12-15 | Section 4: a kind's own word sets only its share of agents. |
| Where an agent's Claude setup comes from | Folders of the agent users' own | you, 2026-12-15 | Section 6. |
| What a step says | Names what it needs; "Yeah the step needs to name the servers it can't live without and we need to have a concept of identity, I guess, around those connections" | you, 2026-12-15 | Section 3: a step's start waits where its phase lacks a server it needs. |
| What identity a connection has | A name for each server | you, 2026-12-15 | Section 3: one name for each server and connection, the same on every host and drive. |
| How a connection is named | on the page's review: "I am not understanding how the connection is called WorkOS yet there are staging and production" | the researcher, on your note, 2026-12-15 | Section 3: a connection is named for its vendor and its environment, as `workos.staging`; a need names a vendor or one connection. |
| A sign-in that reaches staging and production | on the page's review: "If I had one sign-in, that sign-in would have to access staging and production and then I'd be giving agents access to both"; then A key per environment | you, 2026-12-15 | Section 3: each connection holds a key that reaches its environment alone; new versions of `vendor-sign-ins-live-in-the-drives-gateway` and `the-control-plane-keeps-no-customers-credential`. |
| What the page shows of each agent | "since we know the agent type, the model setting, and the MCP servers, we should make these all disclosable in the UI. Maybe have a Claude icon for Claude and then be able to drill in somewhere and see the details of the servers" | you, 2026-12-15 | Section 8: each run in a piece of work's drawer shows its agent and opens to its servers; flume tells the drive in an event at each start. |
| Whether a step's needs vary within a kind | on the page's review: "Can vary by stage within the kind too, right?" | the researcher, on your question, 2026-12-15 | Section 2: each step names its own needs; the phase holds for the whole piece of work. |
| What a connection holds, and when an act waits | on the page's review: the wait "needs to be translated into actual config and policy… line up with our existing policy language for gates"; and the connection's own fields for the most it gives and whose sign-in it holds: "awful" | the researcher, on your notes, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 3: a connection holds its name, its key and its installation; an act waits as the installation's gate in timber says; the phase list alone says what each phase gets. |
| One design for every key | asked for on 2026-12-17: "a best-practice, overall overarching design", loosely tied to the common practice and easy to adopt | the researcher, on your words, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 9: a tool's key in the drive's vault for each installation, read at use; an agent's key in the gateway; a person's own sign-in on their machine; later, a signed identity in place of each stored token. |
| Where Wispr's sign-in lives | on the page's review: "we should stick with the way we built it as is because the whole point is that it's a personal connection versus a team connection" | your lean, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 9: it stays on the member's machine, as built. |
| Making the vaults | "a little utility… to help me set up, manage, and initialize all of the vaults" | the researcher, on your words, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 9: one command, `timber init`, makes and fills each installation's vault and puts its token where the deploy runs. |
| The job's names | on the page's review: "make sure there don't exist already predefined SecretSpec environment variables we should be using instead" | the researcher, on your note, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 9: `SECRETSPEC_PROVIDER` and the store's own token name, nothing of timber's. |
| SecretSpec's keychain, and weir | on the page's review: "SecretSpec supports macOS Keychain. Will we be using that to keep consistency with the Eddy code?"; then "Can we use SecretSpec instead of inside of Weir too?", "is it a one-time thing or all the time?" and "Are you sure it's not too convoluted…" | the researcher, on your questions, 2026-12-17; you approved the page in Crit, 2026-12-17 | Section 9: two places for keys, weir's store for what is on the machine and SecretSpec for what is in a vault; Wispr's sign-in stays in weir's store, as decided. |
| The order of names, the gateway's headers helper, and flume's hold on Claude Code's keys for MCP servers | my choices, cheap to change | the researcher | Sections 2, 4 and 5. |

## In Boom

Proposed on 2026-12-17, after the person approved this page in Crit:
the narrative `how-a-kind-sets-up-its-agents@98bab1eb7c42`, which
includes each claim below. One accept of the narrative accepts them all.

| Claim | Version | |
|---|---|---|
| `flume-gives-each-agent-only-the-servers-it-lists` | `da10d1050768` | new |
| `agents-that-run-as-their-person-may-keep-that-persons-claude-setup` | `12102cb7e0fb` | new |
| `a-repositorys-mcp-servers-are-its-tools` | `08bcae8fc92b` | new |
| `a-places-phase-comes-from-the-hosts-settings-alone` | `13fea8445446` | new |
| `each-server-and-connection-has-one-name-everywhere` | `24869b617295` | new |
| `a-step-names-the-servers-it-cannot-work-without` | `7b93b45bc7d8` | new |
| `a-server-name-comes-from-the-first-level-that-gives-it` | `74d35be74431` | new |
| `the-gateways-headers-come-from-flume-host-for-each-agent` | `708521461ec1` | new |
| `the-page-shows-each-runs-agent-and-its-servers` | `edd8a7ed2a78` | new |
| `an-agent-users-claude-folders-hold-its-sign-in-and-the-installs-plugins` | `f37eace62489` | new |
| `an-agent-never-holds-a-key-and-a-tool-holds-one-for-one-run` | `1b5bd1af2df6` | new |
| `a-key-on-the-machine-is-weirs-and-a-key-in-a-vault-comes-through-secretspec` | `abcb1203da93` | new |
| `a-sign-in-that-renews-stays-where-it-renews` | `15f3c65e3ace` | new |
| `a-signed-identity-replaces-a-stored-token-where-the-store-trusts-it` | `d72ee504253e` | new |
| `vendor-sign-ins-live-in-the-drives-gateway` | `4f0ee177d3d6` | a new version |
| `the-control-plane-keeps-no-customers-credential` | `c268c375af11` | a new version |
| `timbers-setup-makes-each-installations-github-environment` | `49ba9b5f7d96` | a new version |
| `timber-gets-each-credential-through-secretspec` | `d5d0a6b47446` | a new version |
| `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server` | `b19d61c3601d` | a new version |

## Where I read it, 2026-12-15

- Boom: `access-is-granted-by-phase`,
  `an-mcp-server-reaches-only-the-labels-it-names`,
  `the-drive-keeps-what-each-phase-gets`,
  `the-gateway-runs-agents-code-in-code-mode`,
  `vendor-sign-ins-live-in-the-drives-gateway`,
  `a-connection-says-whose-sign-in-it-holds`,
  `an-agents-identity-names-its-drive-phase-and-place`,
  `agents-run-as-two-users-of-their-own`,
  `a-persons-own-mac-with-no-cloud-runs-agents-as-the-person`,
  `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server`,
  `an-agents-settings-are-resolved-at-its-start-from-the-layers-in-order`,
  `the-set-installs-its-plugins-into-claude-code-only-by-claude-codes-own-commands`,
  and the proposals of 2026-12-15 `each-place-runs-as-its-phases-user-in-that-users-own-clone`
  and `a-hosts-users-name-the-labels-whose-places-run-as-them`.
- flume main: `openspec/specs/agent-profile`, `own-settings`;
  `crates/flume/src/profiles/agent/claude/mod.rs`, `settings.rs`,
  `withheld.rs`; `plugins/claude/.mcp.json`;
  `crates/flume-conformance/src/clauses.rs`.
- flume's statement in this repository: clauses 29, 32, 144, 180, 183
  and 195.
- boomdrive-cloud main: `design/research/2026-12-14-code-mode-gateway-spike`,
  its README and `host/`; `devenv.nix`.
- boomdrive main: `devenv.nix`.
- deneb: flume's host settings, the Claude folder
  `~/.claude-sub-amadden`, and Claude Code 2.1.327, run three times with
  and without `--strict-mcp-config` and flume's plugin.
