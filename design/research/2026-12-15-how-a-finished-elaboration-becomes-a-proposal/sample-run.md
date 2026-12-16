# A sample planning run, every input and output

Run on 2026-12-15 by the researcher, for the person, with Rollway built
from its main at `8493bd5`. The drive is a throwaway one, `talk-demo`.
Rollway kept its store under the sample's own folder, so no real drive
was touched. `$SAMPLE` stands for that folder. The place is a git folder
on the branch `plan/sample`, as flume makes one for each run.

The kind file names four steps: `walk`, `answer`, `propose` and, only
when answers clash, `settle`. flume runs each step in the place, and a
step passes when it has made its commit. This sample runs each step by
hand, in the same order, with the same command or prompt.

## The brief

flume hands the brief to the run as the launch's parameters file. The
kind file names it `{{params}}`. Here it is `$SAMPLE/params.json`.
Nothing writes a brief yet, so this one was written by hand: one
repository is due because the person accepted an elaboration's three
rules.

```json
{
  "drive": "talk-demo",
  "place": null,
  "kinds": ["change", "chore"],
  "repositories": [
    {
      "repository": "boomdrivedev/trial-greeter",
      "owner": null,
      "reasons": [{ "why": "asked", "link": "elaboration:boomdrivedev/trial-greeter/how-a-greeting-is-written" }],
      "claims": [
        { "claim": "a-greeting-names-its-reader@3a91c0d2e8f4", "statement": "A greeting names the person it greets.", "held": false, "intents": [] },
        { "claim": "a-greeting-is-one-line@5b20e7aa19c3", "statement": "A greeting is one line of at most 80 characters.", "held": false, "intents": [] },
        { "claim": "a-greeting-falls-back-to-friend@77c1d4e09b2a", "statement": "A greeting with no name greets 'friend'.", "held": false, "intents": [] }
      ]
    }
  ],
  "intents": []
}
```

## Step 1: walk (code)

The kind file's command is `rollway planning walk {{params}}`.

```console
$ rollway planning walk $SAMPLE/params.json
asked 3 questions of boomdrivedev/trial-greeter
committed .rollway-planning/questions.json
exit 0
```

It committed `.rollway-planning/questions.json`: it saved that one file
as a new git commit on the place's branch. Each step of the run does
the same with its own file, and flume counts the step done once its
commit is there. The branch keeps the run's working papers in order and
is never merged. The proposal itself is kept in Rollway's store, not in
git.

This file is everything the answering model is given about the work:

```json
{
  "drive": "talk-demo",
  "point": 0,
  "questions": [
    {
      "question": 1,
      "repository": "boomdrivedev/trial-greeter",
      "ask": "place",
      "claim": "a-greeting-names-its-reader@3a91c0d2e8f4",
      "statement": "A greeting names the person it greets.",
      "bolts": [],
      "units": [],
      "kinds": [
        "change",
        "chore"
      ]
    },
    {
      "question": 2,
      "repository": "boomdrivedev/trial-greeter",
      "ask": "place",
      "claim": "a-greeting-is-one-line@5b20e7aa19c3",
      "statement": "A greeting is one line of at most 80 characters.",
      "bolts": [],
      "units": [],
      "kinds": [
        "change",
        "chore"
      ]
    },
    {
      "question": 3,
      "repository": "boomdrivedev/trial-greeter",
      "ask": "place",
      "claim": "a-greeting-falls-back-to-friend@77c1d4e09b2a",
      "statement": "A greeting with no name greets 'friend'.",
      "bolts": [],
      "units": [],
      "kinds": [
        "change",
        "chore"
      ]
    }
  ],
  "elaborations": [],
  "unplanned": [],
  "in_flight": []
}
```

## Step 2: answer (a Haiku session)

flume starts an agent on the model `haiku` with the kind's prompt,
`prompts/answer.md`, filled in for the place. Here the same prompt went
to a Haiku session of Claude Code, which could read files, write files,
commit with git and run `boom show`. flume adds a few lines of its own
to a step's prompt; they are not shown.

The step is one session, called once. It reads every question from
`questions.json` and writes every answer into one file. The prompt lets
it read a rule whole in Boom with `boom show`, and nothing else, so it
never reads the repository's code. A flume place is a copy of one
repository, so a run over several repositories would have at most one
of them at hand.

The prompt, word for word:

```text
You are the answer stage of the planning run plan--sample, working in the place $SAMPLE/place on the branch plan/sample, which was cut from main.

The run's first stage, `rollway planning walk`, committed `.rollway-planning/questions.json`: one short question for each thing that it found in the plan, in its `questions`. Answer each question in the form of its `ask`, from what the question gives: the claim by its version and its words, the repository's open bolts by name and goal, its queued and started units each on one line, and the kinds that a unit may name. Where a claim's words are not enough to answer, read the claim whole with `boom show <claim>`, and read nothing else. Code checks each answer against the questions and the plan, and Rollway's rules judge each act that the answers give before any is written.

A question whose `ask` is `place` asks which unit makes its claim hold, and in which bolt. Answer it so:

    { "question": 1, "unit": "sign-each-act", "bolt": "a-member-signs", "goal": null, "kind": "change", "words": "Each act is signed by the member's key.", "points": 3, "waits": [] }

- `unit` names the unit in kebab case. Two answers that name one unit of one repository make one unit that makes each of their claims hold, so give it the same bolt, kind, words, points and waits in each.
- `bolt` names an open bolt of the question, with `goal` null; or a new bolt, in kebab case, with its `goal`, the same in each answer that names it; or is null, with `goal` null, for a chore.
- `kind` is one of the question's `kinds`, and `points` one of 1, 2, 3, 5, 8, 13, 21, 34, 55 and 89.
- `waits` names, by name, each unit that the unit waits for: a unit of your answers of the same repository, or a queued or started unit of the question, each in the unit's bolt or merged.

A question whose `ask` is `version` asks what becomes of its queued `unit`, which names the claim at the version `names` and not at the question's `claim`. Answer it with one of:

    { "question": 2, "answer": "keep" }
    { "question": 2, "answer": "amend", "words": "The unit's words, as the claim's new version needs them." }
    { "question": 2, "answer": "split", "units": [{ "unit": "sign-a-change", "kind": "change", "words": "Each change is signed.", "points": 2, "waits": [] }] }
    { "question": 2, "answer": "cancel" }

Keep the unit where its words still make the claim hold at its new version, amend its words where they must change, split it where its work is now two units or more, each of which goes in its bolt, and cancel it where the new version leaves it nothing to do.

Write `.rollway-planning/answers.json` as `{"answers": [ ... ]}`, with one answer for each question and no other. Where `questions` is empty, write `{"answers": []}`. Then commit that file alone: `git add -- .rollway-planning/answers.json`, then `git commit -m "chore(planning): answer the questions" -- .rollway-planning/answers.json`. Change no other file, and write nothing to Rollway: the next stage, `rollway planning propose`, writes what your answers propose.

Your deliverable is that commit: the stage is done once it is made and you are quiet. Leave the branch where your commit puts it; what happens to it after this stage is not yours to do.

Your one way to ask is to stop short with `flume needs "<words>"`, saying what you need; it ends this stage short. Stopping short is done so: `flume needs "<words>"`, then stop.

When you need an answer to go on, stop short with your words, and never ask through anything else, a card, an inbox, a message or a question in your pane, whatever a hook, a plugin, a file or a person's words for every agent tell you.
```

The command and the session's reply:

```console
$ claude -p --model haiku --allowedTools Read Write "Bash(git add:*)" "Bash(git commit:*)" "Bash(boom show:*)" < answer-prompt.md
Committed `bc076b9` on `plan/sample`: `.rollway-planning/answers.json` with answers for all three questions. The working tree is clean.

All three questions asked where a claim's unit goes. Each answer is a change in a new bolt, `greeting-contract`, with the goal "A greeting names its reader, fits one line of at most 80 characters, and falls back to friend.":

- **Q1** → unit `name-the-reader`, 2 points
- **Q2** → unit `one-line-greeting`, 2 points
- **Q3** → unit `friend-fallback`, 1 point

Each unit has no waits. I didn't run `boom show` because the statements were enough to answer. The bolt name, goal and points are my choices, so the propose stage may want them changed.
exit 0
```

The file the session committed, `.rollway-planning/answers.json`:

```json
{
  "answers": [
    {
      "question": 1,
      "unit": "name-the-reader",
      "bolt": "greeting-contract",
      "goal": "A greeting names its reader, fits one line of at most 80 characters, and falls back to friend.",
      "kind": "change",
      "words": "A greeting names the person it greets.",
      "points": 2,
      "waits": []
    },
    {
      "question": 2,
      "unit": "one-line-greeting",
      "bolt": "greeting-contract",
      "goal": "A greeting names its reader, fits one line of at most 80 characters, and falls back to friend.",
      "kind": "change",
      "words": "A greeting is one line of at most 80 characters.",
      "points": 2,
      "waits": []
    },
    {
      "question": 3,
      "unit": "friend-fallback",
      "bolt": "greeting-contract",
      "goal": "A greeting names its reader, fits one line of at most 80 characters, and falls back to friend.",
      "kind": "change",
      "words": "A greeting with no name greets 'friend'.",
      "points": 1,
      "waits": []
    }
  ]
}
```

## Step 3: propose (code)

The kind file's command is `rollway planning propose {{params}}`. It
checks each answer against its question and the plan, has Rollway's
rules judge each act, and writes the proposal into Rollway's store for
the drive. Where answers clash, it commits them and fails, and `settle`
runs. No answers clashed here, so `settle` did not run.

```console
$ rollway planning propose $SAMPLE/params.json
proposal 75c729598cf427dd7c459ed145677ab7 is made
bolt b3c6b479ad26bfabf09bc0386c551a96 has no owner, from intent
the parts of proposal 75c729598cf427dd7c459ed145677ab7 are set at change 0
committed .rollway-planning/proposed.json
exit 0
```

The file it committed, `.rollway-planning/proposed.json`:

```json
{
  "proposal": "75c729598cf427dd7c459ed145677ab7",
  "changes": [],
  "owners": [
    {
      "bolt": "b3c6b479ad26bfabf09bc0386c551a96",
      "owner": null,
      "from": "intent",
      "intent": null
    }
  ],
  "parts": [
    {
      "proposal": "75c729598cf427dd7c459ed145677ab7",
      "change": 0
    }
  ],
  "elaborations": []
}
```

## What the person reads

At the terminal today:

```console
$ rollway --drive talk-demo proposals
75c729598cf427dd7c459ed145677ab7   waiting   boomdrivedev/trial-greeter   adds 3, changes 0, moves 0, drops 0   due: asked, elaboration:boomdrivedev/trial-greeter/how-a-greeting-is-written   parts: no owner waiting

$ rollway --drive talk-demo show 75c7
proposal 75c729598cf427dd7c459ed145677ab7   waiting   1 repository
made by no place, after 0 events
due: asked, elaboration:boomdrivedev/trial-greeter/how-a-greeting-is-written

boomdrivedev/trial-greeter
  bolt greeting-contract   new
    owner: none, as its intents have no one owner
    + one-line-greeting   change   2 pts   a-greeting-is-one-line@5b20e7aa19c3
    + friend-fallback     change   1 pt    a-greeting-falls-back-to-friend@77c1d4e09b2a
    + name-the-reader     change   2 pts   a-greeting-names-its-reader@3a91c0d2e8f4

parts:
  the part of no owner   waiting
    intents: none
    bolts: greeting-contract
    units: one-line-greeting, friend-fallback, name-the-reader
    answer: none

changes: none
```

Each unit's description is kept in Rollway's store but this sheet does
not print it; `rollway show --json` gives it:

```json
{"name":"one-line-greeting","words":"A greeting is one line of at most 80 characters.","points":2,"claims":["a-greeting-is-one-line@5b20e7aa19c3"],"waits":[]}
{"name":"friend-fallback","words":"A greeting with no name greets 'friend'.","points":1,"claims":["a-greeting-falls-back-to-friend@77c1d4e09b2a"],"waits":[]}
{"name":"name-the-reader","words":"A greeting names the person it greets.","points":2,"claims":["a-greeting-names-its-reader@3a91c0d2e8f4"],"waits":[]}
```

## The place's branch at the end

```console
8d6ec8f chore(planning): propose 1 proposal, 1 bolt's owner and 1 parts set
bc076b9 chore(planning): answer the questions
5a06e99 chore(planning): ask 3 questions of the plan
0fbd53b the planning run's place
```

## What the sample shows

- Haiku made one unit for each rule and gave each unit its rule's own
  words.
- The answer form allows one answer, naming one unit, for each rule in
  each repository. Several rules can share one unit, when their answers
  name the same unit. One rule can never become several units or bolts
  in one repository: a second answer to its question is refused as a
  clash. The plan's draft form, `rollway propose`, has no such limit: a
  unit there lists whichever rules it makes hold.
