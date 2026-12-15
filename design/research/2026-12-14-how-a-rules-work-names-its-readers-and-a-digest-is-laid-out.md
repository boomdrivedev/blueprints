# How an inbox rule names who gets its work, and how a digest is laid out

A research talk of 2026-12-14, on two of the person's notes on the
narrative `a-release-goes-down-to-each-pin-and-up-to-each-manager`:
the table of settings words (`to = "project.managers"`,
`repositories = "pinning"`), and templates for the snapshot and the
newsletter.

In this page an **inbox rule** is a line of the drive's inbox settings
that says "when this comes in, do that", as an email program's inbox
rules do. In the person's words, a **rule** is something every change
must keep true, a different thing.

Read on 2026-12-14: weir main `4cb9ff6c`, millpond main `b7bbea3`,
headwater main `30bee28`, boomdrive-cloud main `7ad0ce2af`, the
statements of weir and millpond in this repository, and Boom's claims
on drive `32eaa027-ca86-8bc8-aaa8-f77481c0a7c1`.

## 1. What the two settings words mean

### `to = "project.managers"`

It means: send the page to the managers of each project that the page
covers. A project is an entry of the drive's settings, and it lists
its managers by name from the people list. When a repository of the
project publishes a version, Boomdrive finds the project by that
repository, and so finds its managers.

```mermaid
flowchart LR
  v(["acme/infra<br/>publishes 2.4.0"]) --> p["project<br/>Initech migration"]
  p --> m["its managers:<br/>Raj Patel"]
  m --> page["Raj's Monday<br/>newsletter"]
```

`project.managers` is the code's name for "the managers of the project
this release belongs to". The person never needs that name.

### `repositories = "pinning"`

It means: when a package gets a new version, update it in each
repository of the drive that uses an older version of it.

A repository's lock file records the exact version of each package it
uses. That recorded version is called its pin. Boomdrive reads every
repository of the drive, finds each one whose recorded version is
older than the new release, and opens one update in each.

```mermaid
flowchart TB
  rel(["tokio 1.43.0<br/>is released"]) --> hw["headwater reads<br/>each repository"]
  hw --> a["web-app uses 1.41<br/>older: update"]
  hw --> b["infra uses 1.42<br/>older: update"]
  hw --> c["handbook does not<br/>use tokio: nothing"]
```

A repository moves only along a line it chose. Each repository names,
in its own headwater settings, the release line it takes each package
from, such as stable. An update moves the package only to that line's
newest version, and the repository's merge check refuses a version the
line never had. So no update moves a repository to a version it did
not ask for.

| Step | State | Where it was read |
|---|---|---|
| A repository names the release line of each package it takes | decided, accepted; built | Boom `dependency-channels-are-named-in-headwater-and-checked-in-the-merge-gate`; headwater main `crates/headwater-core/src/check.rs` |
| One release names each repository of the drive that uses an older version | decided, accepted; not built | Boom `a-releases-capture-names-each-repository-of-the-drive-that-pins-it` |
| An inbox rule updates each of those repositories | decided, accepted; not built | Boom `a-rule-aims-its-move-at-what-a-fact-names`; weir main `crates/weir-policy/src/policy.rs` takes `name`, `when`, `kind`, `repository`, `person`, `drop`, `priority` and `window`, and no other field |
| An inbox rule sends its page to each project's managers | decided, accepted; not built | the same claim and the same file |
| A project lists its managers and its repositories | decided, accepted; not built in weir | Boom `a-project-is-an-entry-of-the-drives-settings` |

The words were never built, so changing them changes no code.

## 2. Who gets an inbox rule's work, in plain words

Both values are names from the code. `project.managers` is the dotted
name of a value Boomdrive looks up. "Pinning" in common use means
holding a package still on purpose, the opposite of what the rule
does.

| Option | The settings | What it costs |
|---|---|---|
| A. The code's names | `to = "project.managers"`, `repositories = "pinning"` | Any looked-up list of people can be named. The keeper must know the code's names, and the console must turn them into words. |
| **B. A short list of plain phrases** | `send_to = "each project's managers"` or a list of people; `repository = "each repository that uses it"` or one repository | weir takes only the phrases its list holds, and refuses any other, naming the phrases it takes. A new choice of readers is a new phrase, written in weir's statement first. |
| C. No field: each project names who gets its pages | the project's entry lists its readers; the inbox rule names none | Simple for release pages. An inbox rule about a meeting, such as a client's ask, then has no way to name whom it waits on. |

**Recommendation: B.** The settings read as a sentence, and one phrase
means one thing everywhere. The console's Rules page shows each inbox
rule as that sentence. B keeps every case A serves today, since only
two lists of people are in use: a project's managers and named people.

```toml
[[project]]
name = "Initech migration"
managers = ["Raj Patel"]
repositories = ["acme/infra"]

[[rules]]
name = "weekly-newsletter"
when = { all = [
  { fact = "source", is = "publish" },
  { fact = "level", in = ["minor", "major"] },
] }
kind = "newsletter"
repository = "acme/handbook"
send_to = "each project's managers"
priority = "normal"
window = "0 8 * * 1"

[[rules]]
name = "point-releases"
when = { fact = "level", in = ["patch", "minor"] }
kind = "update"
repository = "each repository that uses it"
priority = "low"
window = "*/30 * * * *"
```

The console's Rules page shows them as:

> **weekly-newsletter**: every Monday at 8:00, write a newsletter of
> the week's minor and major versions, and send each project's managers
> the part about their projects.
>
> **point-releases**: every 30 minutes, update each repository that
> uses an older version of a package that has a new patch or minor
> version.

The phrases weir takes:

| Field | Phrase | Means |
|---|---|---|
| `send_to` | `"each project's managers"` | the managers each project lists, for the projects the work covers |
| `send_to` | a list of names, such as `["Raj Patel"]` | those people of the people list |
| `repository` | a repository, such as `"acme/web-app"` | that one repository |
| `repository` | `"each repository that uses it"` | each repository of the drive that uses an older version of the released package |

The narrative's table of the code's names leaves the narrative. A page
for the person says what the settings do. The code's names stay in the
statements and the code (principle 19).

## 3. How a digest's page is laid out

| Step | State | Where it was read |
|---|---|---|
| Two types of work, snapshot and newsletter, each writing one page for a reader who does not read code | decided, accepted; not built | Boom `a-digest-kind-writes-one-page-from-a-windows-releases`; boomdrive-cloud main holds no kinds |
| One section for each project, written once; each person's page holds the sections of their projects | decided, accepted | Boom `a-report-holds-a-section-for-each-project-of-its-reader` |
| Each person's page reaches them as a card; no email | decided, accepted | Boom `a-digest-reaches-each-person-it-is-for-as-a-card` |
| The page is Markdown, one second-level heading for each project, and the cloud splits it by the heading's words | proposed, not accepted | Boom `a-digests-page-is-the-outcome-of-its-send` |
| The work that builds the two kinds and each person's page | waiting on this talk | flume places `change--a-digest-kind-writes-a-snapshot-or-a-newsletter` and `change--a-readers-reports-hold-a-section-for-each-of-their-projects`, both held |

With the proposed Markdown, the agent lays out the page again each
week, so two issues can look different. A heading spelled differently
from the project's name reaches nobody, and nothing says so.

### Options

| Option | What the agent writes | What it costs |
|---|---|---|
| A. Markdown, a heading for each project | a page of free text | Nothing to build. The look changes from issue to issue, and a wrong heading loses a section. |
| **B. A fixed form for each kind, drawn by the cloud** | the form's fields, as JSON: for each project, its releases and a short summary of each | Two forms to write and keep, and the cloud's parts that draw them. A field the form lacks needs a new version of the form. |
| C. A library that lets the agent build the page from a list of parts: json-render | a page built from parts the cloud lists, such as a project section or a release | The agent still chooses the layout each issue, inside the list. json-render is from Vercel Labs, first released 2026-01-14, at 0.24.0 on 2026-12-09, and changes often. It checks with Zod, where the cloud checks with Effect. |
| D. Markdown with declared tags: Markdoc | Markdown, each project inside a `{% project %}` tag that a schema checks | Close to A, with the project checked. The look still changes from issue to issue. Markdoc is Stripe's, at 0.7.0. |

Three libraries read on 2026-12-14 do not fit. Google's A2UI draws live
screens and writes no stored page. MDX runs code, which Cloudflare
Workers refuses. React Email and MJML write email, and the digest sends
none.

**Recommendation: B.** The form is the template the note asks for: each
issue has the same layout, written once in the cloud's own design
system, and the agent writes only words and numbers. The cloud finds a
project's section by the project's name in a field, which the check
holds to the names the settings give, so no section is lost to a
heading. Neither a skill nor a Claude Code plugin is needed: each type of
work carries its prompt and its form, and its last step checks the page
against the form. A page that fails goes back to the agent with what
failed. If more kinds of report come and need layouts of their own,
json-render is the library to weigh again.

```mermaid
flowchart LR
  r(["the week's releases,<br/>each with its project"]) --> a["the agent fills<br/>the newsletter form"]
  a --> c{"the form's check"}
  c -- "fails: what failed" --> a
  c -- "fits" --> k["millpond keeps the page<br/>with the inbox rule's work"]
  k --> s["the cloud picks each<br/>person's projects"]
  s --> raj["Raj's card"]
  s --> kim["Kim's card"]
```

The newsletter's form, filled:

```json
{
  "form": "newsletter/1",
  "title": "Releases, week of 7 December",
  "from": "2026-12-07T08:00:00Z",
  "to": "2026-12-14T08:00:00Z",
  "projects": [
    {
      "project": "Initech migration",
      "shipped": [
        {
          "repository": "acme/infra",
          "version": "2.4.0",
          "level": "minor",
          "date": "2026-12-10",
          "summary": "Backups now run every hour, where they ran each night."
        }
      ],
      "waiting": [],
      "taken_back": [],
      "patches": 3
    }
  ]
}
```

The snapshot's form, filled:

```json
{
  "form": "snapshot/1",
  "title": "Monday 14 December",
  "projects": [
    {
      "project": "Initech migration",
      "repositories": [
        {
          "repository": "acme/infra",
          "stable": "2.4.0",
          "runs_in": "production",
          "since": "2026-12-10",
          "moved": "Hourly backups reached production."
        }
      ]
    }
  ]
}
```

A quiet morning's snapshot has no project in `projects`. Each person's
page still holds a line for each of their projects with nothing new.

| Part | Kept in | Who owns it |
|---|---|---|
| The two forms, each with its version | boomdrive-cloud, beside the two types of work | boomdrive-cloud |
| The prompt that names the form | each type of work | boomdrive-cloud |
| The check of a page against its form | each type of work's last step | boomdrive-cloud |
| The parts that draw a form | the cloud's design system | boomdrive-cloud |
| The page, as filled | millpond, as what became of the inbox rule's work | millpond |

## 4. What this talk settles

| Question | The researcher's recommendation | Decided by |
|---|---|---|
| How an inbox rule names who gets its work | B: a short list of plain phrases, `send_to` and `repository`, shown on the Rules page as a sentence | waiting on the person |
| How a digest's page is laid out | B: a fixed form for each type of work, drawn by the cloud | waiting on the person |
