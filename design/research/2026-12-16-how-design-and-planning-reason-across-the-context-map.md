# How design and planning reason across the context map

A research talk of 2026-12-16 between the person and boomdrive-design's
researcher. The question: how does the context map let an agent that
designs or plans see across the whole system, so that it knows which
context is responsible for each need, builds each capability once in
that context, and writes each decision and rule where it belongs? The
answer holds for any system a drive works on: a website, a business
process or a family of command-line tools.

Each step says whether it is **built**, **decided** (accepted in Boom,
with nothing built), or **my proposal**. The last section says where
each fact was read, and when.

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
4. **Words that many contexts share are a shared kernel, and the
   shared kernel is a context.** The person ruled it on 2026-12-16,
   reading that 19 terms bind the whole system today. The shared
   kernel is a context of its own that holds those terms, and each
   context that uses them links to it.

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
| an aggregate, an entity or a domain event | a term of its context | my proposal |
| an invariant of the model | an invariant bound to the context that keeps it | my proposal |
| a choice about the model | a decision bound to each context whose model it changes | my proposal |
| a line on the map | a relationship between two contexts | decided |
| a shared kernel | a context that holds the shared terms, linked to each context that uses them | the person, 2026-12-16 |
| a chapter of the design book | a narrative that explains a context or a relationship | built |

Relationships join contexts only. Two aggregates in different contexts
never link to each other: they meet through their contexts'
relationship, as a published language, an event or a translation.
Inside one context, an aggregate refers to another by its identity
alone, and that is a rule of the context.

## How an agent reasons across the map

My proposal. An agent that designs or plans reads the whole map: each
context with what it is responsible for, and each relationship with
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
  kernel["Shared kernel<br/>release, channel,<br/>promotion"] -. shared kernel .- dep
  kernel -. shared kernel .- web
```

Planning then proposes one unit in Deployments for the workflow, and a
unit in each other repository that calls it, after the first.
