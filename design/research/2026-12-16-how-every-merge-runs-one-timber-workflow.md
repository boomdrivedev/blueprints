# How every merge runs one timber workflow

A unit merged into a bolt and a bolt merged into main run the same
timber workflow: timber publishes the merged commit as a version, moves
each channel that follows it, and the cloud then applies that version
wherever something follows the channel. A bolt's merge gets a
prerelease version that can be deployed. This page shows what runs
today, the one workflow, and the choices the talk settles.

Each step is marked **built** (on GitHub's main, where it says),
**decided** (an accepted claim in Boom, by name), **proposed** (a claim
that waits in Boom, or this page's design).

## What runs today

```mermaid
flowchart LR
  unit["unit"] -->|sluice| bolt["bolt"]
  bolt -->|sluice| main["main"]
  main --> release["release.yml<br/>publish, follow"]
  cloud["the cloud"] -.dispatch.-> timberyml["timber.yml<br/>apply"]
  bolt -.-> nothing["nothing runs"]
```

| Step | What runs it | State |
|---|---|---|
| A unit merges into a bolt, and a bolt into main | sluice, by a push to GitHub; main and `bolt/*` move only through sluice | built (each repository's `.config/sluice.toml`) |
| Main's merge is published and its channels follow | `release.yml`, one step of `boomdrivedev/timber-action`, in boom, flume, millpond, rollway and weir | built (`mains-ci-job-runs-timber-follow-after-its-publish`, `timber-action-publishes-and-follows-a-push-of-the-default-branch`, proposed) |
| sluice's main is published | the `publish` job of sluice's `ci.yml`, 45 lines of its own shell and Nix | built; the odd one out |
| A version is applied where something follows its channel | `timber.yml`, which the cloud starts by dispatch, one step of the same action | decided (`timber-runs-in-a-ci-job-by-its-own-action`); no repository has one yet |
| A bolt's merge is published | nothing: the action refuses a push of any branch but main | built (timber-action's README, "The push") |

Two files hold one job. `release.yml` runs the action on a push of
main, and `timber.yml` runs the same action on the cloud's dispatch.
The action already chooses what to do from the event that started it.

## Where each fact was read

On 2026-12-16, at GitHub's main of each repository: sluice `cfd0e10e9`,
timber `5438db19`, timber-action `b086a8d`, boom `d11d67d2`, flume
`685dc02a5`, millpond `233a1d2`, rollway `b493fd9`, weir `47799db3`,
eddy `3f2e7f5`. Boom's claims were read with
`boom show` in the boomdrive drive at entry 5840.
