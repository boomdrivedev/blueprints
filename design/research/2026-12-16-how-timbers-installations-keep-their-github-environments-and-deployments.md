# How timber's installs keep their GitHub environments and deployments

The talk started from one question: when the timber job deploys an
install, who makes the GitHub environment that holds its keys, and what
does GitHub show of the deploy? On 2026-12-17 the person widened it to
one design across sluice and timber. That design covers a bolt's
previews, on a host or deployed, and makes GitHub an option of each
tool rather than a part of it. The page with the diagrams, the settings
and the mockups is
[the design page](2026-12-16-how-timbers-installations-keep-their-github-environments-and-deployments.html).
The person approved it in Crit on 2026-12-17 with no comments.

Each step is marked **built** (on GitHub's main, or read from GitHub,
where it says), **decided** (an accepted claim in Boom, by name), or
**proposed** (this page's design, or a claim that waits in Boom).

## What the talk decided

The person's choices, each from the options this page and the design
page show:

1. **timber's setup makes each install's GitHub environment**
   (2026-12-16). The operator's agent runs `timber init actions` with
   the operator's own GitHub sign-in. It makes each environment from the
   policy, lets main alone use it, sets its keys, and removes the ones
   it made that no install names any more.
2. **timber's action makes GitHub's entry for each deploy**
   (2026-12-16). The job asks GitHub for no entry of its own. The action
   adds one with the version's tag, the install's address, the run, and
   the outcome from timber's signed report.
3. **Every bolt's deployed preview shows in one `preview` row on
   GitHub** (2026-12-17), each with the bolt's own address.
4. **A host preview is asked for once, then follows its bolt**
   (2026-12-17). It moves at each merge into the bolt, and ends when
   the branch is deleted or a member stops it.
5. **GitHub shows only what anyone can open** (2026-12-17). A host
   preview at a `.localhost` address shows only in Boomdrive Cloud. The
   person: "the localhost address probably could eventually be
   configured to use Tailnet addresses. We also might consider tunneling
   through a Boomdrive address". The rule turns on who can open the
   address, so such a preview fits it with no change.
6. **One design across sluice and timber, with GitHub as an option**
   (2026-12-17). The person: "GitHub isn't baked in. It's an
   integration option among others".
7. **timber gets every deploy key through SecretSpec** (2026-12-17).
   The person asked "Do you think we could improve the design here if
   we used Secret Spec?" and chose to fold it in. The person then asked
   for no custom code and for the latest release: SecretSpec 0.22.0, of
   2026-12-08. timber uses its Rust library and builds its list of keys
   from the policy, so no repository keeps a `secretspec.toml`. Each
   tool gets a key as it reads one, a file held in memory or a
   variable, and SecretSpec redacts keys from the tool's output.
8. **The vault is the one copy, and the person approves key changes**
   (2026-12-17). Each install's keys live in a store of its own, such
   as a 1Password vault. A CI job reads it with a read-only token that
   the install's GitHub environment holds, which `timber init actions`
   makes with `op service-account create`. Nothing parses a secret.
   Each deploy's report names a keyed fingerprint of each key. An
   install that waits on a yes refuses a changed key until an approver
   signs its move. The person: "I just always thought that felt
   wrong", of a vault edit that reaches production at once.

My own choices, each cheap to change:

- Each tool takes GitHub where it already makes a choice: timber at an
  install's target and its `runs`, and sluice at its forge settings,
  pools and signers. No tool gets a GitHub switch.
- Each GitHub environment holds one secret, a token that reads the
  install's vault alone, so `timber.yml` stays the same for every
  install.
- The setup touches only the environments it marked as its own.
- Each install has a vault and keys of its own, so production's keys
  never sit beside a preview's.
- The book gets two new chapters, three changed ones, and one run of
  five in Part I of its order.

## What Boom holds

The person accepted all of it on 2026-12-17, in one signed entry, 6445,
of the boomdrive drive's store: 28 versions, five chapters with what
they include, the book's order, and the SecretSpec record with its four
changes.

| Chapter or claim | Kind | Version |
|---|---|---|
| `a-bolts-previews` | new chapter | `e03d73834f4a` |
| `github-as-an-option-of-each-tool` | new chapter | `a4ecfd220e78` |
| `how-every-merge-runs-one-timber-workflow` | changed chapter | `df675e42ecfa` |
| `how-timber-applies-an-environment`, titled "How timber applies an installation" | changed chapter | `270aa496899a` |
| `how-the-familys-tools-run-in-github-actions` | changed chapter | `77e1f1340c84` |
| `boomdrive-design-book` | the book's order | `8b3447fd994a` |
| `every-merge-and-each-deploy-runs-one-timber-workflow` | changed record, built on the design role's draft `7f26827cd36a` | `9eb5f64c64a0` |
| `a-github-environment-that-holds-a-key-admits-the-default-branch-alone` | rule, whole system | `7b07caccc831` |
| `a-forge-shows-a-deploy-only-where-anyone-can-open-it` | rule, whole system | `d9922e0ffbe4` |
| `a-forges-entry-of-a-deploy-decides-nothing` | rule, whole system | `82453e9f7cc4` |
| `a-bolts-preview-runs-the-version-its-channel-holds` | rule, whole system | `cf9a7cc3f227` |
| `every-preview-of-a-bolt-shows-the-same-facts` | rule, whole system | `9afb0883057a` |
| `each-installation-in-github-actions-has-a-github-environment-of-its-own` | rule, timber | `c98170b27846` |
| `timbers-setup-changes-only-the-github-environments-it-marked` | rule, timber | `fcc5b0a32fe7` |
| `an-apply-that-cannot-read-its-credential-changes-nothing` | rule, timber and timber-action | `7d5eed66c47b` |
| `timbers-forge-entry-names-the-version-it-applied` | rule, timber and timber-action | `26c31dde4b74` |
| `a-waiting-installation-takes-a-changed-credential-only-on-a-yes` | rule, timber | `4922bb017508` |
| `each-report-names-a-fingerprint-of-each-credential-it-used` | rule, timber and timber-action | `2453ac80da5c` |
| `each-tool-takes-github-where-it-already-makes-a-choice` | record, whole system | `ecc533f6ae89` |
| `a-host-preview-is-asked-once-and-then-follows-its-bolt` | record, Boomdrive Cloud and sluice | `319caeec0aa3` |
| `timbers-setup-makes-each-installations-github-environment` | record, timber | `b9ab45538369` |
| `timbers-action-records-each-deploy-on-github` | record, timber and timber-action | `2698815e6a0c` |
| `a-changed-credential-reaches-a-waiting-installation-by-a-signed-move` | record, timber and Boomdrive Cloud | `d88e5d14d85c` |
| `timber-gets-each-credential-through-secretspec` | record, timber and timber-action; the cause of the four below | `e565f20a69ad` |
| `a-targets-credential-is-a-file-the-host-names` | accepted record, changed by SecretSpec | `3cbffe84a71c` |
| `timber-keeps-no-credential` | accepted rule, changed by SecretSpec | `9f1fbdd83602` |
| `secretspec-reads-each-key-a-host-holds-for-a-reader-or-an-mcp-server` | accepted record, changed by SecretSpec | `6158506b4f96` |
| `the-flakes-module-writes-the-hosts-bindings-file-alone` | accepted rule, changed by SecretSpec | `f561b761a51e` |

The narrative named after this talk,
`how-timbers-installations-keep-their-github-environments-and-deployments`,
is withdrawn: its parts are in the chapters above. timber's statement
holds the setup and the deploy entry as clauses 146 and 147, clause
118 gets each key through SecretSpec, and clause 148 holds a changed
key's signed move.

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
3. Makes a 1Password service account that reads the install's vault
   alone, with the operator's own 1Password sign-in
   (`op service-account create <name> --vault <vault>:read_items`). It
   sets the account's token as the environment's one secret, never
   prints it, and sets the vault's address as the variable
   `TIMBER_VAULT`.
4. Marks the environment as timber's with the variable
   `TIMBER_INSTALLATION`, so a later run finds the ones it made.
5. Removes a marked environment whose install the policy no longer
   names, and leaves every unmarked one alone.
6. Sets the repository's variable that `timber.yml` reads,
   `TIMBER_DRIVE`. The job learns the registry from the cloud.
7. Refuses a policy that gives two installs GitHub Actions deploys the
   same name, naming both: GitHub has one environment for each name.

```toml
# .config/timber.toml: what the setup reads
[installations.site.live]
channel = "beta"
runs = { ci = "github-actions" }
address = "https://flume.boomdrive.dev"
target.cloudflare_workers = { account = "<production's account id>", credential = "CLOUDFLARE_SITES" }
```

```toml
# ~/.config/secretspec/config.toml on a host and on the operator's machine
[defaults.providers]
site-live = "onepassword+token://boomdrive-site-live"
```

```console
$ timber init actions
wrote .github/workflows/timber.yml
GitHub environment live: made; main alone; reads vault boomdrive-site-live
GitHub environment cache-x86_64-linux-alpha: removed, no install names it
GitHub environment sluice: not timber's, left
```

```mermaid
flowchart LR
  policy[".config/timber.toml<br/>installs"] --> setup["timber init actions<br/>operator's sign-in"]
  vault["1Password"] -->|read-only account| setup
  setup -->|writes| wf["timber.yml"]
  setup -->|makes| env["GitHub environment<br/>main alone, vault token"]
  env -->|token| job["timber job on main"]
  vault -->|keys, through SecretSpec| job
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
    env:
      SECRETSPEC_PROVIDER: ${{ vars.TIMBER_VAULT }}
      OP_SERVICE_ACCOUNT_TOKEN: ${{ secrets.OP_SERVICE_ACCOUNT_TOKEN }}
    steps:
      - uses: boomdrivedev/timber-action@v1
        with:
          drive: ${{ vars.TIMBER_DRIVE }}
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
- GitHub records a deployment for each run of sluice's two signing
  jobs, which deploy nothing: 80 such records across the two
  repositories. sluice never calls GitHub's deployments API. The jobs
  name `environment: sluice` to read the App key
  (`crates/sluice/src/profiles/github/workflows/sluice.yml:86,147`,
  built), and GitHub adds an entry by itself. Accepted design has those
  jobs hold no key (`the-leading-host-records-a-pools-signed-result`),
  so they name no environment once it is built.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: timber `5438db19`,
timber-action `b086a8d`, sluice `cfd0e10e9`, boomdrive `0d11dd46`,
boomdrive-cloud `bb271a1c0`. Each repository's GitHub environments,
their branch rules, secrets' and variables' names, and deployments were
read from GitHub's API the same day. GitHub's documentation was read
the same day: using an environment without a deployment, the
deployments and deployment statuses calls, and the permission that
making an environment takes. Boom's claims were read with `boom show`
and `boom search` in the boomdrive drive at entry 6293, and again at
entry 6370 on 2026-12-17. On 2026-12-17, sluice's previews, forge
settings and workflows were read at sluice's main `e375c5837`, and
timber's policy, reports and action again at main of timber and
timber-action; the design page lists each file and line.
