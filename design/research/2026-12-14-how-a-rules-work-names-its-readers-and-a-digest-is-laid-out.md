# One way in, reports for teams, and updates that each repository takes

A research talk of 2026-12-14, held with the person by the design
agent's researcher. It began from the person's two notes on the
narrative `a-release-goes-down-to-each-pin-and-up-to-each-manager`, on
its table of settings words and on templates for reports. The design
agent then brought the person's ask for one way in for every source and
a palette in place of Start work.

The examples, mockups and screens are drawn on
[reports, updates and the palette](2026-12-14-reports-and-updates.html),
which the person reviewed in Crit over four rounds. Open it in a
browser.

In this page an **inbox rule** is a line of the drive's inbox settings
that says "when this comes in, do that", as an email program's inbox
rules do. In the person's words, a **rule** is something every change
must keep true, a different thing.

Read on 2026-12-14: weir main `4cb9ff6c`, millpond main `b7bbea3`,
headwater main `30bee28`, boomdrive-cloud main `7ad0ce2af`, boom main,
the statements of weir, millpond and headwater in this repository, Boom's
claims on drive `32eaa027-ca86-8bc8-aaa8-f77481c0a7c1`, and Flywheel
Next's ideas in boomdrive-cloud `design/research/flywheel-next-ideas.md`.

## 1. One way in

A meeting's transcript, words a member types, and words a member's agent
sends all reach the drive's inbox the same way. Each is an offer, which a
host takes as a capture with its signals. None of them starts work.

```mermaid
flowchart LR
  M["a meeting"] -->|transcript| E["eddy on a host"]
  A["your agent"] -->|"capture tool"| C["the cloud"]
  P["you, typing"] -->|"⌘K"| C
  E -->|offer| I["millpond: a capture"]
  C -->|offer| I
  I --> CU["curation"]
  I --> R["inbox rules"]
  I --> RP["reports"]
```

| Step | State | Where it was read |
|---|---|---|
| eddy offers each recorded meeting | decided, accepted | Boom `eddy-is-millponds-adapter-for-recorded-meetings` |
| Words the cloud takes are offered to the inbox | decided, accepted; not built | Boom `words-the-control-plane-takes-are-offered-to-the-inbox`; no capture method in boomdrive-cloud main |
| millpond's intake takes offered lines on a host | built | millpond main, `crates/millpond/src/main.rs` |
| The cloud's MCP server has the tools drives, rail, pick, answer and add | built | boomdrive-cloud main, `packages/page-socket/src/catalogue.ts` |
| The design system's Palette | built; no page uses it | boomdrive-cloud main, `packages/design-system/src/Palette` |
| Start work, a form that launches a kind | built | boomdrive-cloud main, `packages/ui/src/views/start.tsx` |

The palette is the page's one place to type. Plain words are a capture.
A leading `/` is a command that calls the same method as a control. A
bare number answers that card. `/intent <words>` is a capture marked as
the start of a new intent. ⌘K, Ctrl+K or `/` opens it, and Start work
goes. No command launches work: work starts from an accepted intent.

The cloud's MCP server gains a `capture` tool, which calls the palette's
method under the member's name and names the client:

```console
⏺ boomdrive · capture
    drive: "acme-web"
    words: "Globex wants orders exported as CSV"
    intent: true
  ⎿  Offered to acme-web's inbox under your name, from Claude Code,
     marked as a new intent. It starts no work.
```

The offer is an event of millpond's store, `CaptureOffered`, that the
cloud writes for the member: its delivery, the member's id, the surface,
the client, the words whole, the new-intent mark and the time. A host's
intake takes it as the built `CaptureTaken`, keyed `<surface>/<delivery>`.
The word offer is millpond's own: an adapter's line is an offer too.

## 2. How a person is named

A member has the id that the cloud makes and an alias, unique in the
account. Teams and members share one set of @ names in an account.

| Where | How it names a person |
|---|---|
| a tool's records and events | the member's id |
| a repository's file, a drive's settings | a team only, `@release` |
| a screen, a card, a command's output | name and alias: Raj Patel @raj |
| the palette, a note, an answer | `@raj` mentions Raj; the record keeps the id |

## 3. Reports for teams

A drive sets up any number of reports, from any source of its inbox, and
none is built in. Boomdrive's plugins give default reports, at their
version. A drive takes one by name and version, or adds its own in its
inbox settings or a plugin of its own. A report names the account's
teams that read it, never a person, and each issue reaches each member
of those teams as a card. A report's page holds a section for each drive
that it covers, and every reader gets the same page.

```mermaid
flowchart LR
  I[("the drive's inbox")] -->|"since the last issue"| R["a report"]
  R -->|"one page"| T["@web-team"]
  T --> K1["Kim's card"]
  T --> K2["Sam's card"]
```

Inbox rules keep their windows. A rule acts on what it gathered, such as
an update once a day, and its kind can be a command or an agent's.

### How a report is written

How a report's page is written, built and checked is not settled. The
person, in Crit, 2026-12-14: "The fact that this was such a drastic
change bothers me. Let's put a pin in this and leave any boom claims
related to this part undecided and/or proposed only." The person asks
the designer to have a working prototype built of its configs and
formats.

The whole design is proposed in Boom, in the narrative
`how-a-report-is-written` and its nine claims, and the person holds it
unaccepted. The person, 2026-12-14: "I still want it in Boom. I just
don't want to accept it in Boom. I don't want to lose all the work that
you did." The prototype starts from it:

- The person chose json-render (Vercel Labs, Apache-2.0, 0.24.0 when
  read) for the cloud's parts: a list of parts with their fields, which
  the agent fills, `validateSpec` checks and `<Renderer>` draws.
- A second agent, at the person's ask, argued that a report is a brief:
  a few plain keys (`name`, `title`, `window`, `covers`, `send_to`,
  `instructions`, `extends`, `notes`), plain instructions with an
  outline, house rules of the cloud on what the agent may condense, the
  last issue as the form to keep, and a check that every advisory and
  major version is on the page and no heading is checked. The researcher
  recommends it. The mockup's fifth section draws it.
- Whether a report is its own entry of the settings, apart from inbox
  rules, because a report reads and takes nothing. The person: "I could
  be convinced that reports are the way to go."
- A window in plain words, `interval`, `day` and `time` as in
  Dependabot's schedule, for rules and reports alike.
- The store's events for an issue: `IssueStarted`, `IssueWritten` and
  `IssueRefused`, with the tables `issues` and `issue_captures`.

## 4. Updates that each repository takes

Two questions, two places. A repository's own `.config/headwater.toml`
says which packages it takes and from which release line. The drive's
inbox rules say how urgent each release is and when its work runs.

```toml
# acme/web-app/.config/headwater.toml
[binding]
advisory_lookups = ["osv"]

[[timber]]
prefixes = ["pkg:github/acme/"]
channel  = "stable"

[updates]
ignore = ["pkg:npm/left-pad"]
```

headwater states, on each release, the repositories it is offered to:

```text
key    release/cargo/tokio/1.43.1
facts  level      = "patch"
       advisories = ["GHSA-rr8g-9fpq-6wmg"]
       offered_to = ["acme/web-app", "acme/infra"]
```

The drive's rules match those facts and name no repository. Each rule's
kind runs in each repository that the release is offered to:

```toml
# acme-web's inbox settings
[[rules]]
name     = "security-updates"
when     = { fact = "advisories", exists = true }
kind     = "headwater/bump"
priority = "high"

[[rules]]
name     = "routine-updates"
when     = { fact = "level", in = ["patch", "minor"] }
kind     = "headwater/bump"
priority = "low"
window   = "0 6 * * *"
```

| Step | State | Where it was read |
|---|---|---|
| A repository's file names the release line of each package | built | headwater main, `crates/headwater-core/src/check.rs` |
| A release's facts: level, advisories | decided | headwater's statement, 71 |
| `[updates] ignore`, and `offered_to` on a release | proposed | this talk; headwater's statement, section 9 |
| A rule with a kind and no repository runs in each repository a release is offered to | proposed | this talk; weir's statement, 122 and 131 |
| `repositories = "pinning"`, `to` and a project's managers | removed from the statements | weir's statement, 122, 130, 131 and C.9 |

## 5. The work the design asks for

| Repository | The work |
|---|---|
| boomdrive-cloud | A capture method, which writes `CaptureOffered` to millpond's store for the member, with the surface, the client and the new-intent mark |
| boomdrive | The runner hands each offer to millpond's intake on a host |
| boomdrive-cloud | The drive page's header holds the design system's Palette: ⌘K, Ctrl+K and `/`; plain text captures; `/intent`; the catalogue's commands that the grants allow |
| boomdrive-cloud | Start work goes: its buttons, `start.tsx` and its styles, and the page's call of the launch method |
| boomdrive-cloud | The MCP server's `capture` tool |
| millpond | A capture marked as a new intent is proposed to curation as one; the `offers` table |
| weir | A rule with a kind and no repository runs in each repository of a release's `offered_to`; no `to`, no `repositories = "pinning"`, no project managers |
| headwater | `[updates] ignore`; a release's `offered_to` |
| boomdrive-cloud | Each member's alias, in one @ space with the account's teams, beside each name; `@` mentions |
| the designer | A working prototype of reports' configs and formats |

## 6. What was decided

<!-- vale Blueprints.Hedges = NO -->
| Decision | Who decided | The person's words |
|---|---|---|
| Every source comes in the same way, as a capture, and none starts work | the person, relayed by the design agent | "whether it's meetings getting transcripts coming in, MCP intents coming in from the MCP tool, or from the command palette, it all comes in the same." |
| An agent's words come through the cloud's MCP server | the person | chose it over Boom's MCP on a host |
| The palette replaces Start work; ⌘K, Ctrl+K or `/` opens it | the person | "I want a command palette like VS Code: Command-P, slash commands"; chose ⌘K, since a browser keeps ⌘P for Print |
| No command launches work; work starts from an intent | the person | chose it |
| `/intent` marks a capture as a new intent | the person | chose it |
| A member is named by an id in records and an alias to people; teams and members share one @ space | the person | "There's an ID and an alias. We should have a defined claim for Boom on how to refer to the member ID and it should be uniform across all systems." |
| A report's readers are teams, never a person | the person | "I would say just the team" |
| A drive sets up any number of reports from any source; plugins ship defaults; a drive adds its own | the person | "You could have 0, 1, 6, or 100 newsletters set up."; "people can extend the system with the plugin or just by adding additional config in their TOML files." |
| A section for each drive, the same page for every reader | the person | chose both |
| A repository's own file says which packages it takes; the drive's rules say when | the person | chose it; "I don't even understand and still don't understand your explanation there or the pinning concept." |
| Inbox rules keep their windows | the person | "I kind of thought we wanted to be able to do certain checks only once a day." |
| A later marketplace in the cloud installs a plugin by the same change its setup skill makes | the person asked that the design allow it; not built | "Eventually there's going to be a use case where there's a marketplace" |
| How a report is written, built and checked waits for a working prototype; its design is proposed in Boom and held unaccepted | the person | "Let's put a pin in this"; "I still want it in Boom. I just don't want to accept it in Boom." |
| A plugin's report names no team; a drive extends one by name and version | the researcher, from how a plugin gives policies | Not taken: a plugin that names teams |
| The offer's event is `CaptureOffered`, millpond's word | the researcher, on the person's question | Not taken: `WordsOffered` |
<!-- vale Blueprints.Hedges = YES -->

## In Boom

| Narrative | Its claims | Where it stands |
|---|---|---|
| `one-way-into-a-drive@fb3625653136` | `every-source-reaches-the-inbox-as-a-capture`, `the-palette-replaces-start-work`, `the-clouds-mcp-server-has-a-capture-tool`, `intent-marks-a-capture-as-a-new-intent`, `work-starts-from-an-accepted-intent` (in place of `a-member-asks-a-drive-to-launch-a-kind`), `words-the-control-plane-takes-are-offered-to-the-inbox@8af367163ae0` | accepted by the person, Boom entry 5272 |
| `a-release-goes-down-to-each-pin-and-up-to-each-manager@47164c2479d3` | `a-repository-says-which-packages-it-takes-and-the-drives-rules-say-when`, `a-releases-capture-names-each-repository-that-takes-it`, `a-releases-work-runs-in-each-repository-that-takes-it`, `a-rules-item-sends-a-place-to-each-repository-that-takes-its-releases`, `a-drive-sets-up-any-number-of-reports`, `a-reports-issue-reaches-each-member-of-its-teams-as-a-card`, `a-reports-page-has-a-section-for-each-drive-and-is-the-same-for-every-reader`, `a-project-is-an-entry-of-the-drives-settings@abad8792a290`, `a-rule-reads-facts-and-age-alone-and-its-keeper-sets-its-outcome@e1e5b22e3383`, `a-member-is-named-by-id-in-records-and-by-alias-to-people` | accepted by the person, Boom entry 5285; it answers the person's two notes |
| `how-a-report-is-written@777e55ebd46a` | `a-report-is-an-entry-of-the-inbox-settings-apart-from-rules`, `a-report-is-a-brief`, `a-reports-page-is-a-json-render-page-of-the-clouds-parts`, `the-cloud-sets-house-rules-for-what-a-report-may-condense`, `a-reports-check-holds-each-advisory-and-major-version-on-the-page`, `a-report-keeps-its-form-from-its-last-issue`, `a-window-is-written-in-plain-words`, `millpond-keeps-each-issue-of-a-report`, `the-console-lists-reports-and-reads-each-rule-as-a-sentence` | proposed, held unaccepted by the person for the prototype |

The statements of weir, millpond and headwater carry the accepted
claims in commit `39512d3`.
