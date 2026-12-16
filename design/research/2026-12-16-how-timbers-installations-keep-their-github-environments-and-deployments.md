# How timber's installs keep their GitHub environments and deployments

When the timber job deploys an install, GitHub needs two things around
it. Before the deploy, the job needs a GitHub environment that holds
that install's keys and lets only main use them. After the deploy,
GitHub shows a deployment record: which version runs where, and its
address. This page shows who makes each of those today, and the design
the talk settles for any repository that timber deploys from.

Each step is marked **built** (on GitHub's main, or read from GitHub,
where it says), **decided** (an accepted claim in Boom, by name), or
**proposed** (this page's design, or a claim that waits in Boom).

## What the talk decided

Each of the two choices was the person's, on 2026-12-16, from the
options this page shows.

1. **timber's setup makes each install's GitHub environment.** The
   operator's agent runs `timber init actions` with the operator's own
   GitHub sign-in. It makes each environment from the policy, lets main
   alone use it, sets its keys, and removes the ones it made that no
   install names any more. No App permission grows, and the cloud holds
   no key.
2. **timber's action makes GitHub's record of each deploy.** The job
   asks GitHub for no record of its own. The action records the
   version's tag, the install's address, the run, and success or
   failure from timber's signed report.

From those two, my own choices, each cheap to change:

- Each GitHub environment holds one secret, `TIMBER_CREDENTIALS`, with
  a line for each key, so `timber.yml` stays the same for every
  install.
- The setup reads each key from the file that the operator's own timber
  settings name for it, as an apply on a host does.
- A repository may not give two installs that GitHub Actions deploys
  the same name, since GitHub has one environment for each name.
- Every bolt's preview records into the one `preview` environment, and
  its records close when the bolt's branch is deleted.
- A GitHub environment that holds a key lets main alone use it. That
  holds for sluice's environment too, which today lets any branch use
  it.

| Decision | In Boom |
|---|---|
| timber's setup makes each install's GitHub environment | `timbers-setup-makes-each-installations-github-environment@2e56d2341ca1` |
| timber's action records each deploy on GitHub | `timbers-action-records-each-deploy-on-github@55fd372dae51`; changes `every-merge-and-each-deploy-runs-one-timber-workflow` |
| An environment that holds a key lets main alone use it | `a-github-environment-that-holds-a-key-admits-the-default-branch-alone@46d6e81d960f` |
| `timber.yml`'s job turns GitHub's record off, may write deployments, and reads `TIMBER_CREDENTIALS` | `every-merge-and-each-deploy-runs-one-timber-workflow@5c56f8861b4e`, a new version |

The narrative
`how-timbers-installations-keep-their-github-environments-and-deployments@222715618545`
includes the four, and waits on the person in Boom, in the boomdrive
drive. timber's statement holds the two decisions as clauses 146 and
147.

## What GitHub holds today

**Built**, read from GitHub's API on 2026-12-16.

| Repository | GitHub environment | Who may use it | What it holds | Made by |
|---|---|---|---|---|
| boomdrive | `cache-x86_64-linux-beta` and eight more, one for each system and for beta, stable and bolts | main | one 1Password service account token | hand, 2026-12-16 |
| boomdrive | `cachix` | main and tags `v*` | one 1Password service account token | hand, 2026-11-06 |
| boomdrive-cloud | `staging`, `production` | main | one 1Password service account token each | hand, 2026-12-07 |
| timber, sluice | `sluice` | **any branch** | sluice's App key and id | hand, 2026-12-15 |
| nine repositories | `github-pages` | main | nothing | GitHub Pages |

No tool of the family makes or changes a GitHub environment. The
Boomdrive App cannot: it asks to write contents, workflows, actions,
commit statuses, checks and pull requests, and nothing more
(`the-cloud-reaches-github-through-the-one-boomdrive-app-in-every-stage`,
decided). A job's own token cannot either: making an environment takes
a repository's administration permission, which GitHub never gives a
job. `sluice init actions` prints the environment the operator must
make, and `sluice forge check` reads it back (sluice's
`actions-pool` spec, built).

GitHub records a deployment for every job that names an environment:

| Repository | Environment | Deployments | What each record says |
|---|---|---|---|
| boomdrive | `cachix` | 79 | `main` was deployed; no version, no address |
| timber | `sluice` | 32 | `main` was deployed; the job signs a merge and deploys nothing |
| sluice | `sluice` | 48 | the same |
| ten repositories | `github-pages` | up to 100 each | `main` was deployed, with the site's address |

```mermaid
flowchart LR
  person["the person, by hand"] -->|makes| env["GitHub environment<br/>keys, branch rule"]
  dispatch["the cloud's dispatch"] --> job["timber job on main"]
  env -->|keys| job
  job -->|GitHub adds| rec["deployment record<br/>ref main, no version, no address"]
  job --> report["timber's signed report"]
```

What is decided already:

- The timber job's GitHub environment has the install's name and
  holds that install's keys alone
  (`timber-runs-in-a-ci-job-by-its-own-action`, decided).
- One workflow, `timber.yml`, that timber writes from the repository's
  policy, runs every merge, every deploy and a bolt's deletion
  (`every-merge-and-each-deploy-runs-one-timber-workflow`, decided).
- An install may name one https address where it answers
  (`an-installations-address-is-declared-in-its-policy`, decided).
- The cloud holds no customer's key
  (`keep-secrets-per-environment-and-hold-no-customer-credential`,
  decided).

Nothing decides who makes a GitHub environment, which branches it
admits, how its keys get there, when it goes, or what GitHub's
deployment record says.

## Who makes each GitHub environment

Each install that runs in GitHub Actions needs one GitHub environment:
its name, a rule that only main may use it, and its keys. An API makes
all three.

| Option | Who acts | What it costs |
|---|---|---|
| **timber's setup makes them from the policy** | the operator's agent runs `timber init actions` with the operator's own GitHub sign-in | an operator's sign-in with admin on the repository, once per change of installs |
| The operator by hand; timber prints and checks | the operator, in GitHub's settings | the way sluice works today; every new install is clicks in a console |
| The cloud keeps them | the Boomdrive App | the App asks every customer for administration and secrets; the keys pass through the cloud, which holds no customer's key |
| A separate program, such as Terraform's GitHub provider | the operator's own program | a second list of installs beside the policy, kept by hand in step |

**Decided by the person, 2026-12-16: timber's setup makes them**, the
option recommended here. The policy already
lists each install, and `timber init actions` already writes
`timber.yml` from it (decided). The same command, run by the operator's
agent through timber's setup skill, makes the environments, with the
one sign-in that holds admin. No App permission grows, the cloud holds
no key, and the operator types nothing into GitHub's settings.

What `timber init actions` does for each install whose policy says
`runs = { ci = "github-actions" }`:

1. Makes or updates the GitHub environment named for the install.
2. Sets its rule: main alone may use it. The cloud dispatches the job on
   main, a bolt's preview too, so no other branch needs it.
3. Sets one secret, `TIMBER_CREDENTIALS`, with a line
   `<name>=<value>` for each key the install names. It reads each value
   from the file that the operator's timber settings name under
   `[credentials]`, as an apply on a host reads it, and never prints
   it.
4. Marks the environment as timber's with the variable
   `TIMBER_INSTALLATION`, so a later run finds the ones it made.
5. Removes a marked environment whose install the policy no longer
   names, and leaves every unmarked one alone.
6. Sets the repository's variables that `timber.yml` reads,
   `TIMBER_REGISTRY` and `TIMBER_DRIVE`.
7. Refuses a policy that gives two installs GitHub Actions deploys the
   same name, naming both: GitHub has one environment for each name.

```toml
# .config/timber.toml: what the setup reads
[installations.site.live]
channel = "beta"
runs = { ci = "github-actions" }
address = "https://flume.boomdrive.dev"
credentials = { CLOUDFLARE_API_TOKEN = "cloudflare-sites" }
target.cloudflare_workers = { account = "<production's account id>" }
```

```toml
# the operator's timber settings on their own machine: paths, never values
[credentials]
cloudflare-sites = "~/.config/timber/credentials/cloudflare-sites"
```

```console
$ timber init actions
wrote .github/workflows/timber.yml
GitHub environment live: made; main alone; TIMBER_CREDENTIALS set (cloudflare-sites)
GitHub environment cache-x86_64-linux-alpha: removed, no install names it
GitHub environment sluice: not timber's, left
```

```mermaid
flowchart LR
  policy[".config/timber.toml<br/>installs"] --> setup["timber init actions<br/>operator's sign-in"]
  files["operator's key files"] -->|values| setup
  setup -->|writes| wf["timber.yml"]
  setup -->|makes| env["GitHub environment<br/>main alone, TIMBER_CREDENTIALS"]
  env -->|keys| job["timber job on main"]
  job -->|creates| rec["deployment record<br/>tag, address, status"]
  job --> report["signed report"]
  report -->|status| rec
```

When a merge adds an install before anyone runs the setup, its first
dispatch names an environment that does not exist. GitHub makes an
empty one, with no rule and no key. The job finds the install's key
empty and refuses, naming the environment and `timber init actions`.
Nothing deploys with a missing key.

## What GitHub shows of each deploy

| Option | What GitHub's deployment page says | What it costs |
|---|---|---|
| **timber's own record** | the version, by its tag; the install's address; the run; success or failure from timber's report | the job turns GitHub's own record off and makes one through the API |
| GitHub's own record, as today | `main` was deployed, whatever version ran; no address | nothing; the record misleads |
| No record on GitHub | nothing; Boomdrive Cloud is the only view | an operator who uses timber alone sees no deploy on GitHub |

**Decided by the person, 2026-12-16: timber's own record**, the option
recommended here. GitHub's record today names
`main`, while the job deploys the version that the install follows,
at that version's commit. timber's record says what ran, links to its address,
and decides nothing: it mirrors the signed report, which stays the one
record that counts. timber is for any operator on GitHub, and GitHub's
deployment page is where they look.

The job keeps the environment for its keys and asks GitHub for no
record of its own. GitHub has supported this since March 2026
(`deployment: false`). The action then makes the record:

```yaml
# .github/workflows/timber.yml, the job's lines that change
    environment:
      name: ${{ inputs.environment }}
      deployment: false
    permissions:
      contents: write
      deployments: write
      id-token: write
      packages: write
    steps:
      - uses: boomdrivedev/timber-action@v1
        with:
          registry: ${{ vars.TIMBER_REGISTRY }}
          drive: ${{ vars.TIMBER_DRIVE }}
          credentials: ${{ secrets.TIMBER_CREDENTIALS }}
```

| Step | The action's call | What it holds |
|---|---|---|
| before the deploy | create a deployment | ref: the version's tag; environment: the install; payload: the drive, the install, what it follows and the version; `required_contexts: []`, so GitHub waits on no commit status |
| the deploy starts | status `in_progress` | the run's link |
| the report is signed | status `success` | the install's address and the run's link |
| the deploy is refused or fails | status `failure` | the run's link and timber's refusal in a line |

## A bolt's preview on GitHub

**Proposed (my design).** A bolt's preview is one install that follows
each bolt's own `alpha/<bolt>`
(`each-bolt-moves-an-alpha-channel-of-its-own`, decided). Its one GitHub environment, `preview`, holds the key, and
only main's job reads it.

- Each preview's record names the `preview` environment, marked
  transient, with the bolt's own address. A newer record never closes
  another bolt's.
- When a newer version of the same bolt deploys, the action marks that
  bolt's earlier record inactive.
- When the bolt's branch is deleted, the job that takes the preview
  down marks its records inactive. GitHub then shows the preview as
  gone.

One GitHub environment for every bolt keeps the list of environments
short. A GitHub environment for each bolt would need an admin sign-in
to remove at each bolt's end, which no job holds.

## Boomdrive's own repositories

**Proposed**, once timber's setup makes the environments.

| Repository | GitHub environments timber makes | What goes |
|---|---|---|
| boomdrive | the nine cache installs, the site's `live` and `preview` | `cachix` once `cache.yml` goes; `github-pages` once the site moves |
| boomdrive-cloud | `staging`, `production` | nothing |
| each tool's repository | the site's `live` and `preview` | `github-pages` once the site moves |
| timber, sluice | the site's `live` and `preview` | `github-pages` once the site moves; `sluice` stays, sluice's own |

## Found while reading

- The `sluice` environment in timber and in sluice admits any branch.
  sluice's own check asks for main alone. A workflow pushed on any
  branch could name the environment and read sluice's App key.
- GitHub records a deployment for each run of sluice's signing job,
  which deploys nothing: 80 such records across the two repositories.
  `deployment: false` on that job ends them.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: timber `5438db19`,
timber-action `b086a8d`, sluice `cfd0e10e9`, boomdrive `0d11dd46`,
boomdrive-cloud `bb271a1c0`. Each repository's GitHub environments,
their branch rules, secrets' and variables' names, and deployments were
read from GitHub's API the same day. GitHub's documentation was read
the same day: using an environment without a deployment, the
deployments and deployment statuses calls, and the permission that
making an environment takes. Boom's claims were read with `boom show`
and `boom search` in the boomdrive drive at entry 6293.
