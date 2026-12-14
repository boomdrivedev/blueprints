# How each agent and job gets its tools and credentials

A research talk, 2026-12-09, held with the person by the design agent's
researcher.

## What this designs

Every agent and every job of a drive needs programs to run and keys to
reach things. This page shows where each comes from today. It then
designs one way for every key: who holds it, where it lives, and how it
reaches the one program that uses it, at the moment of use. It also answers
the question that held the vendor keys for crew's agents: whether a key
lives in 1Password or on the host.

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
| timber asks SecretSpec for a key, as a file for one run | proposed | blueprints `design/timber/requirements.md` (118) |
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

## 2. The design: three kinds of key, one rule each

| Kind | Examples | Where it lives | How it reaches use |
|---|---|---|---|
| **Issued** | a GitHub token for one repository; a token to sync a tool's history; later, a certificate for a commit key | nowhere: Boomdrive Cloud makes it for each call | the host's key signs the ask; the program holds it for the call |
| **Yours** | your Claude accounts; your GitHub, AWS and 1Password sign-ins; your passkey | your devices | you use them; an agent uses only the Claude account it runs on |
| **Made for a job** | a vendor key for one environment, a deploy key, a token that publishes a release, a meeting service's token | 1Password, in a vault of the drive's | the host finds it by name at the moment of use, for the one program that names it |

```mermaid
flowchart LR
  you["you"] --> vault["drive's vault in 1Password"]
  vault --> sa["host's 1Password service account"]
  sa --> ss["SecretSpec"]
  ss --> mcp["vendor MCP server"]
  ss --> deploy["deploy tool"]
  ss --> reader["meeting reader"]
  hostkey["host key"] --> cloud["Boomdrive Cloud"]
  cloud --> tok["token: one repository, one call"]
  tok --> git["agent's git: read"]
  tok --> merge["sluice: merge"]
  claude["Claude account"] --> agent["agent"]
  classDef yours fill:#e8eefc,stroke:#3557b7,color:#000
  classDef issued fill:#e3f4e8,stroke:#2e7d32,color:#000
  classDef made fill:#fff4d6,stroke:#b7791f,color:#000
  class you,claude yours
  class hostkey,cloud,tok,git,merge issued
  class vault,sa,ss,mcp,deploy,reader made
```

My proposal, as four rules:

1. **An agent holds none of your sign-ins but its Claude account.** It
   reads GitHub with an issued token for one repository, which can
   only read. sluice merges with a token that can write.
2. **A key made for a job is named, never copied.** The program that
   uses it names it: timber's host file, a vendor MCP server's helper,
   a meeting reader's list. The host finds the name through SecretSpec
   when the program runs.
3. **Nothing that runs unattended asks you.** A host reads 1Password
   through a service account that sees only the drive's vault. Its
   token is the host's second lasting secret, kept beside the host's
   key in the macOS keychain or systemd's encrypted credentials.
4. **A key reaches only its program.** It goes as a file for one run,
   or as a header that the MCP server's helper reads as it connects.
   It never goes into an environment that every child process
   inherits.

On a person's own Mac with the person there, SecretSpec can use the
1Password app instead, which asks for Touch ID. A host that keeps its
keys as files of its own, as your boxes do, names that store as
its SecretSpec provider. Either way the rule and the names stay the
same; only the host's configuration changes.

An unattended host's SecretSpec settings, as SecretSpec's 1Password
page gives them:

```toml
# ~/.config/secretspec/config.toml
[defaults]
provider = "onepassword+token://boomdrive-keys"
# the service account's token comes from the host's credential store
credentials = { service_account_token = "keyring" }
```

## 3. Who gets what

| Who | Tools from | GitHub | Vendor and deploy keys | Signs its commits with |
|---|---|---|---|---|
| An agent that builds a change | the install, and the repository's devenv | an issued token that reads | none; vendors read through MCP sign-ins that only read | the host's key, later a key the cloud certifies |
| An agent of crew that designs or plans | the same | the same; crew's plan writes need a token of their own for crew's plan repository | read-only vendor keys, by name | the same |
| An agent of crew that keeps things running | the same | the same | a key for each vendor and environment, by name, for the one command | the same |
| A check | the repository's devenv | none | none | does not commit |
| sluice's merge | its own program | an issued token that writes one repository | none | the Boomdrive App |
| timber's release and deploy | the repository's devenv, and the target's own tool | the CI job's own identity | by name, as a file for one run | does not commit |
| A meeting or message reader | the install | none | by name | does not commit |
| You | your own login | your sign-in | your 1Password | your own key |

## 4. The open choice: how an agent is kept from your sign-ins

| | A. As today | B. Same user, fenced | C. A user of the agents' own |
|---|---|---|---|
| What changes | nothing | flume starts each agent with git and GitHub settings of the agents' own, and Claude Code denies reads of your key folders | Boomdrive's install makes a second user on each host; flume starts every agent as that user |
| What an agent can reach | all you can | less, but the keychain is one per user, so `security` can still read your GitHub token | only what Boomdrive gives it |
| Work | none | small: the Claude account's settings and a few files | larger: herdr opens the agents' panes as that user; the copies of the repositories belong to it and you can read them; each Claude account signs in once under it |
| On an unattended box | the box's user is already the agents' | the same | the box's user is the agents' user |
| A Claude account's sign-in | as today | as today | on the Mac, a user that never signs in at the screen has no open keychain, so each Claude account under it signs in by the long-lived token that `claude setup-token` makes, kept in the host's credential store (my reading of Claude Code's guide) |
| What changes in Boom | nothing | nothing | a new version of the rule that every agent runs as your user |

B's settings, for one Claude account (flume's host file and Claude
Code's settings):

```toml
[[pools.work.accounts]]
name = "work-1"
program = "claude"
env = { CLAUDE_CONFIG_DIR = "~/.claude-work-1", GIT_CONFIG_GLOBAL = "~/.config/boomdrive/agents/gitconfig", GH_CONFIG_DIR = "~/.config/boomdrive/agents/gh" }
```

```json
{ "permissions": { "deny": ["Read(~/.ssh/**)", "Read(~/.config/gh/**)", "Read(~/.aws/**)"] } }
```

C's settings, a sketch of an install option that does not exist yet:

```nix
services.boomdrive.agents = {
  user = "boomdrive-agents";   # holds no sign-in of yours
  readers = [ "you" ];         # who may read the copies of the repositories
};
```

with the agents' own git settings, written by the install:

```ini
[credential "https://github.com"]
  helper = <the host's helper that asks the cloud for a token>
[commit]
  gpgsign = true
[user]
  signingkey = ~/.ssh/agents-signing.pub
```

**My recommendation: C.** Only a user of their own keeps your keychain
and your sign-ins out of an agent's reach; B narrows them and leaves
the keychain open. C has the same shape on your Mac and on a box with
no person, so one design serves every host. Two of the cloud's rules
say that an agent acts as itself and that no person's key signs an
agent's commit. C makes them hold on every host; today they hold only
on hosts the cloud manages.

C changes one rule you accepted on 2026-12-11: that every agent runs as
your user, with your files and sign-ins. That rule says how things are
today, and its own words cover the change: when each agent runs as a
user of its own, the signature with your passkey stays, and its reason
narrows to proof of who approved. The signing design stands as it is.

## 5. The question that held the vendor keys

Where a key made for a job lives, and how a host reads it:

| | 1. A secret of each host | 2. 1Password, through a service account | 3. 1Password, through your app |
|---|---|---|---|
| Where it lives | on each host, entered by hand | the drive's vault | your vault |
| How a rotated key reaches agents | entered again on each host, then a deploy | at the next start, with no deploy | at the next start |
| Runs unattended | yes | yes | no: it asks for your Touch ID |
| Costs | one entry per key per host | a vault and a service account for each drive; its vaults are fixed once made; an agent that starts while 1Password is down starts without the vendor | your presence |

Boomdrive Cloud's own deploys already work as 2: a vault for each
environment, a service account that reads that vault alone, and
SecretSpec in front of it, as you chose on 2026-12-10. 2 makes every
drive's keys for jobs work the same way.

**My recommendation: 2**, read through SecretSpec, so that 1 stays a
host's own choice of where SecretSpec looks. Boom's rule then says what
the key is, whose it is, what it may reach and that it is read at use;
a host's rule says only how that host reads it. Your hosts' rule that
every secret is a secret of the host still holds for the service
account's token, and would change to let that one token read the
drive's vault.

## 6. Smaller things found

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
- **sluice and timber (my reading, not stated):** a check's release
  step, `timber push`, runs in the check's cleared environment, with no
  registry key.
- **boomdrive, flume, crew:** plugins reach an agent four ways; the
  install's way alone would do.

## What the talk settled

Nothing yet.
