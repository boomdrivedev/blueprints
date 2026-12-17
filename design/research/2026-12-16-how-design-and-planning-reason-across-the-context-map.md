# How design and planning reason across the context map

A research talk of 2026-12-16 between the person and boomdrive-design's
researcher. The question: how does the context map let an agent that
designs or plans see across the whole system, so that it knows which
context is responsible for each need, builds each capability once in
that context, and writes each decision and rule where it belongs? The
answer holds for any system a drive works on: a website, a business
process or a family of command-line tools.

Each step says whether it is **built**, or **decided** (accepted in Boom,
with nothing built), and whose it is: the person's ruling, or the
researcher's design. The person accepted the whole design in Boom on
2026-12-17, at entry 6461. The last section says where each fact was
read, and when.

## What the talk settled

1. **The map is for the agents that design and plan, on any system.**
   The person ruled it on 2026-12-16. The agents that do design work
   and planning read the map to see across the system and to judge
   where each decision and rule belongs. Nothing in the map names a
   tool of the family as such: a context is a part of any system, and
   the family's own drive is one example.
2. **The map tells a reasoning agent what each context is responsible
   for.** The person ruled it on 2026-12-16. The person's example: a
   drive must not build the same GitHub Action in ten repositories.
   The context responsible for deployments builds it once, and every
   other repository uses it. Finding that takes reasoning over each
   context's responsibility and its links, never a match of words.
3. **A rule that one context keeps about another context's data goes
   to the keeping context.** The person chose it on 2026-12-16, from
   three options. The rule binds the context that keeps it and cites
   the link to the context whose data it reads. In a shop, "Checkout
   charges the price that Catalog published when the item entered the
   cart" binds Checkout and cites the link from Catalog.
4. **Words that many contexts share bind a context of their own.** The
   person ruled it on 2026-12-16, reading that 19 terms bind the whole
   system today: "Theoretically this is a shared kernel so that needs
   to be defined as a context". On 2026-12-17 the person set how it
   is named: "a team might have a context called "core utils," which
   might be their shared kernel." The team draws and names that
   context like any other, such as `shop-kernel`. Each context that
   uses the words relates to it by the pattern that fits: a shared
   kernel when the teams own the words together, or a published
   language when one team owns them.
5. **A context can span repositories.** The person chose it on
   2026-12-16, from two options. A context is a part of the model, so
   it holds paths in each repository where its code lives, and the
   map draws it once across them. A website's Checkout holds paths in
   the web app and in the API. Each repository's default context keeps
   the paths that no other context holds.
6. **Design work draws the map and keeps it current.** The person chose
   it on 2026-12-16, from three options, and added that agents adjust
   contexts and responsibilities as the design changes. When a
   repository joins a drive, design work proposes what its default
   context is responsible for. Design work proposes the narrower
   contexts and the relationships, and proposes a new version of each
   as the design moves. The person accepts each version.
7. **The map is a live context map of domain-driven design, in that
   method's words.** The person ruled it on 2026-12-17: "I want to use
   the terminology of domain-driven design because […] what we're
   building is a live context map from that methodology." Shared
   kernel is one of the method's relationship patterns, and Boom gives
   no context a special kind. The researcher's design, from that ruling: a
   partnership or a shared kernel joins two equals with no direction,
   and each other relationship names an upstream and a downstream
   context and the role of each side. The accepted relationship
   decision gives every relationship an upstream and a downstream, so
   it takes a new version.

## What stands today

| Step | State | Where |
|---|---|---|
| A context is a part of the system that owns file paths, each path in one repository | built | Boom, `boom propose --help` |
| Boom holds four contexts: three in sluice and the account's ledger in the cloud | built | Boom's store |
| A decision, rule or term can bind a context | built | Boom, `boom propose --context` |
| No term binds a context: 19 terms bind the whole system, and the others one repository each | built | Boom's store |
| Before an agent's first edit of a file in a context, Boom stops the edit and gives that context's rules | built | boom `crates/boom/src/hook.rs` |
| Each repository has a default context that owns its other paths | decided | `each-repository-has-a-default-context` |
| A relationship between two contexts names its direction, its pattern, why, and the terms that cross it with the side that defines each | decided; its change is held | `a-relationship-between-two-contexts-is-a-claim-of-its-own-kind` |
| The drive page draws the contexts and relationships as the Map | decided | `the-context-map-is-a-second-view-of-the-book` |
| Planning reads the context map | decided; Rollway reads no context | `a-planning-run-plans-new-work-by-reasoning-and-changed-work-by-cheap-packets` |

## How domain-driven design maps onto Boom

The design takes its shape from domain-driven design, and Boom holds
it in the claims it already keeps.

| Domain-driven design | In Boom | State |
|---|---|---|
| bounded context | a context: its name, what it is responsible for, its paths | built |
| its language | the terms bound to the context | built; no term binds a context |
| an aggregate, an entity or a domain event | a term of its context | decided |
| an invariant of the model | an invariant bound to the context that keeps it | in the accepted narrative |
| a choice about the model | a decision bound to each context whose model it changes | in the accepted narrative |
| a line on the map | a relationship between two contexts | decided |
| partnership, shared kernel, customer and supplier, conformist, anticorruption layer, open host service, published language | the pattern a relationship names | decided |
| two equals: partnership, shared kernel | a relationship with no direction | decided |
| each side's role: open host service and published language upstream; conformist or anticorruption layer downstream | an end of a relationship | decided |
| separate ways | no relationship | decided |
| words that many contexts share | a context the team draws and names, such as `shop-kernel`, related to each context that uses it | the person, 2026-12-16 and 2026-12-17 |
| a chapter of the design book | a narrative that explains a context or a relationship | built |

Relationships join contexts only. Two aggregates in different contexts
never link to each other: they meet through their contexts'
relationship, as a published language, an event or a translation.
Inside one context, an aggregate refers to another by its identity
alone, and that is a rule of the context.

## How an agent reasons across the map

Decided, the researcher's design. An agent that designs or plans
reads the whole map: each context with what it is responsible for,
and each relationship with
its pattern and what crosses it. For each need in its design, it names
the context responsible, and the work goes there.

```mermaid
flowchart TD
  need["a need in the design:<br/>every repository deploys on merge"] --> who{"which context is<br/>responsible for it?"}
  who -->|"one is, and offers it"| use["each repository's work uses it"]
  who -->|"one is, and lacks it"| build["the work goes there first;<br/>the others' work comes after it"]
  who -->|"none is"| new["the design proposes a context,<br/>or a wider responsibility, for the person"]
  use --> bind["each decision and rule binds<br/>the context responsible"]
  build --> bind
  new --> bind
```

The example of the deploy workflow, on a drive of four repositories:

```mermaid
flowchart LR
  dep["Deployments<br/>builds, publishes and<br/>promotes each release"] -->|"open host service:<br/>one deploy workflow"| web["Web"]
  dep --> api["API"]
  dep --> docs["Docs"]
  kernel["release-kernel<br/>release, channel,<br/>promotion"] ---|"shared kernel"| dep
  kernel ---|"shared kernel"| web
```

Planning then proposes one unit in Deployments for the workflow, and a
unit in each other repository that calls it, after the first.

The rest of the design is the researcher's, and each part is decided:

- **The brief carries the whole map.** Each design and planning launch
  gets one line for each context, with what it is responsible for and
  its repositories, and one line for each relationship, with its
  direction and pattern. A drive of a hundred contexts gives a map of a
  few hundred lines, which every reasoning session can hold. The
  neighbourhood of one repository alone hides the context that already
  offers a capability, which is the case the map is for.
- **A context's statement says what it is responsible for.** Its body
  says what it offers its neighbours and what it leaves to them. An
  agent reasons over those words, so a context that names only its
  paths gives it nothing.
- **A context's language is the terms that bind it.** Each term binds
  the context that defines it, and the words that many contexts share
  bind a context the team draws for them. An aggregate or an event is
  a term of its context, with no mark of its own.
- **A need that no context is responsible for** gets a new context, or
  a wider responsibility for an existing one, which design work
  proposes and the person accepts.

## The map as a brief gives it

An example of the map's lines in a brief, for the shop:

```text
context catalog (web, api): keeps each product and its price; offers prices to every context
context checkout (web, api): takes a cart to a placed order; keeps each order's total
context shipping (api): ships each placed order once
context shop-kernel (web, api): money and customer, the words that catalog, checkout and shipping share
relationship catalog -> checkout: catalog offers an open host service and a published language; checkout conforms; price crosses
relationship checkout -> shipping: customer and supplier; order-placed crosses, checkout defines it
relationship shop-kernel -- catalog: shared kernel; money and customer cross
relationship shop-kernel -- checkout: shared kernel; money and customer cross
relationship shop-kernel -- shipping: shared kernel; customer crosses
```

An arrow, `->`, runs from upstream to downstream. A plain line, `--`,
joins two equals.

## What this changes elsewhere

- `a-launch-reads-only-its-brief` lists what each brief names. The brief
  of a design launch and of a planning launch also names the map, so
  that rule takes a new version. The design agent owns that revision.
- Boom's guidance for writing a context says to draw a context only
  where its rules differ from the rest of the repository. A context is
  drawn where a responsibility differs, so that guidance changes with
  Boom's next change to its skills.
- `the-context-map-is-a-second-view-of-the-book` draws each context
  inside one repository, and each relationship as an arrow. Its new
  version draws a context once across its repositories, a line with
  no arrow between two equals, and each side's role at its end.
- `a-relationship-between-two-contexts-is-a-claim-of-its-own-kind`
  gives every relationship an upstream and a downstream. Its new
  version joins two equals with no direction and names each side's
  role. The held change that builds the relationship kind in Boom,
  `change--boom-holds-each-relationship-between-two-contexts`, takes
  those fields before it is built.

## Where each fact was read

Read on 2026-12-16 in Boom's store for the boomdrive drive at entry
6220, and on GitHub's main of boom (`d11d67d2`), rollway (`6b6fe82`),
boomdrive-cloud (`bb271a1c0`) and flume (`685dc02a5`).

- A context owns path globs in one or more repositories, and a version
  binds a repository, a context or the whole system: `boom propose
  --help`, boom 0.39.0, and Boom's skill for proposing claims.
- The four contexts, and where each term binds: `boom query --json` for
  each repository.
- The edit layer that gives a context's rules before the first edit:
  boom `crates/boom/src/hook.rs`.
- No relationship kind in boom's code, and the held change that adds
  it: `git grep` on boom's main, and `flume status` of the bolt for
  Boom's contexts and relationships.
- The accepted relationship decision, with an upstream and a
  downstream for every pattern: `boom show
  a-relationship-between-two-contexts-is-a-claim-of-its-own-kind`, on
  2026-12-17 at entry 6451.
- Rollway reads no context: `git grep` on rollway's main.
- Boom's first design left open whether the map holds parts finer than
  a context: boom `interview.md`.
- flywheel-next's map held elements inside contexts, with a home for
  each: `flywheel-next/design/models/context-map/model.md`, read for
  reference.

## What the person accepted in Boom

The researcher proposed the talk's design to Boom as one narrative
that includes eight versions. No narrative owned how agents reason
across the map, so the narrative is new. The person accepted all nine
with one accept on 2026-12-17, at entry 6461:

```console
$ boom accept the-context-map-and-how-design-and-planning-reason-across-it@f47a05cb95b9 --drive 32eaa027-ca86-8bc8-aaa8-f77481c0a7c1
```

| Version | What it says |
|---|---|
| `the-context-map-and-how-design-and-planning-reason-across-it@f47a05cb95b9` | the narrative, with the shop and the deploy workflow as its examples |
| `a-context-states-what-it-is-responsible-for@ccbe330738a9` | a context's statement is its responsibility; its body, what it offers and leaves |
| `the-context-map-is-a-second-view-of-the-book@fe19202188b1` | the Map draws a context once across its repositories, and a line with no arrow between equals (a new version) |
| `a-contexts-language-is-the-terms-that-bind-it@17fdd2146705` | each term binds the context that defines it; shared words bind a context the team names |
| `a-relationship-between-two-contexts-is-a-claim-of-its-own-kind@0b9d2cbe08af` | each relationship uses domain-driven design's patterns as given: two equals, or upstream and downstream with each side's role (a new version) |
| `design-and-planning-read-the-whole-context-map@e2015497a7ab` | each design and planning brief carries the whole map |
| `a-capability-is-built-once-in-the-context-responsible-for-it@978c1dd5fda6` | each capability is built once, where it belongs, and used elsewhere |
| `a-rule-about-another-contexts-data-binds-the-context-that-keeps-it@24b9365d15d1` | such a rule binds the keeping context, citing the relationship |
| `design-work-draws-and-revises-the-context-map@168ade57193f` | design work drafts the map and proposes new versions as the design moves |
