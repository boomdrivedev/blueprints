# How every page shares one design for each act

A research talk, 2026-12-14, held with the person by the design agent's
researcher. It settles how an act that more than one page offers, such
as a note, an accept, a send back, an answer or a key's wait, looks and
reads the same on each page, whoever serves the page: boom page on a
host, the console on a host, timber's console, or the cloud's drive
page. It also checks each page against the five rules of
`how-a-page-of-the-family-treats-a-person`.

## Where things stand

Read in Boom and on GitHub's main on 2026-12-14: boomdrive-cloud at
`dd67452f74f7`, boom at `de6286a198b5`, timber at `fe637b85aa8c`, crew
at `e259d0da3117` and site-theme at `ad6232b`. boom page's fix in
progress was read at boom `accabb468dd2`, which is not on main.

| What | State | Where it was read |
|---|---|---|
| Every page that a tool serves keeps five rules: nothing typed is lost, a wait or a failure shows where the person acted, each field says what it takes, a let-go act leaves nothing running, and a browser test proves each behavior | decided by the person, 2026-12-14 | Boom: `how-a-page-of-the-family-treats-a-person@7d55475a9e56` |
| Boom's judge crate gives a narrative's paragraphs as HTML, and boom page and the cloud both draw them | decided, built | Boom: `booms-judge-crate-gives-a-narratives-page`; boom `crates/boom/src/page.rs` |
| Each page draws its own forms around those paragraphs; the cloud removes any form from the judge's HTML | built | cloud `packages/ui/src/components/narrative.tsx` |
| The cloud's note box is a copy of boom page's note box, made by hand | built | cloud `packages/ui/src/components/note.tsx`, which names boom's `note_box` |
| The cloud's design system is React components on React Aria, styled by one set of CSS variables, with `bd-` classes for each form | decided, built | Boom: `build-our-own-components-on-headless-primitives-styled-by-one-set-of-tokens`, `style-comes-from-one-set-of-tokens`; cloud `packages/design-system/README.md` |
| The cloud's colors and type are site-theme's, exact | built | cloud `packages/design-system/README.md`; site-theme `src/tokens.css` |
| boom page has colors of its own, blue and amber, and none of site-theme's | built | boom `crates/boom/src/page.rs`, `STYLE` |
| boomdrive-cloud is a private repository; boom, timber and site-theme are public, under MIT or Apache-2.0 | built | GitHub |
| The cloud's page writes each act's label and key once, in a catalogue that its drawer and its MCP server both read | built | cloud `packages/page-socket/src/catalogue.ts` |
| A note on the cloud's page is on a whole paragraph; the page selects no words | decided; not built | Boom: `a-note-on-the-page-is-on-a-whole-paragraph`; no note form in cloud `packages/ui` |
| boom page's note form has one box, and keeps the words that the person selects as a quote they can clear | proposed | boom `accabb468dd2`, change `the-page-waits-for-a-touch-without-reloading-and-frees-the-key` |
| The cloud's command box is the one place to type a capture or a command; a form's field for an act's own input does not break it | decided | Boom: `the-palette-is-the-one-place-to-type` |
| boom page signs with the person's security key through `ssh-keygen` on the host | decided, built | Boom: `boom-signs-and-checks-a-persons-act-through-weir-sign`, `boom-page-signs-the-acts-that-end-a-round-with-the-key-of-booms-settings` |
| The cloud signs with the member's passkey in the browser, one passkey for each address | decided, built | Boom: `a-members-signing-passkey-is-registered-in-each-accounts-key-log`, `the-book-and-the-drawer-take-notes-and-send-them`; cloud `packages/ui/src/components/round.tsx` |
| Every tool takes a passkey and both kinds of security key | decided | Boom: `every-tool-takes-a-passkey-and-both-security-key-types` |
| The console on a host is the cloud's app, served against the host's stores | proposed: a trial build | flume place `elaboration--a-local-console-over-this-machines-stores`, boomdrive-cloud `design/research/2026-12-14-local-console-spike/`, not on main |
| timber's console is a part of the cloud's app at app.timber.dev | decided | Boom: `timber-dev-is-a-way-into-the-same-cloud` |
| `timber serve` draws a status page on the host, with no form and no script | built | timber `crates/timber/src/commands/serve/page.rs` |
| crew writes a board page on the host, with a search field and a word field | built | crew `plugin/lib/page.html` |

## What the talk decided

The person decided each point below in the talk's interview on
2026-12-14, choosing among the options that the researcher drew. Where
the researcher filled in a detail that the person's answer left open,
the point says so. The drawn version is
[the page of this talk](2026-12-14-how-every-page-shares-one-design-for-each-act.html).

### 1. One act, one design, in one open package

An act that more than one page offers has one design: one look, one set
of words for each of its states, and one key. Today the cloud's note box
is a copy of boom page's, made by hand, and boom page has colors of its
own.

The design lives in site-theme, which is public and under MIT or
Apache-2.0. The cloud's design system can't hold it, since
boomdrive-cloud is private and boom, Rollway and timber are open. The
package keeps three parts:

| Part | Holds | Who reads it |
|---|---|---|
| `tokens.css` | the family's colors, type and space, as today | every site and page |
| `acts.css` | each act's parts: the walked paragraph, the note, the wait for a key, the round's three answers, a refusal | the cloud's design system, and each tool's own page |
| `acts.json` | each act's name, label, key, fields with their labels, and its words while it waits, once it fails and what to do next | the same, and a terminal page such as one sluice may add |

timber publishes the package twice from the same files: for npm, which
the cloud's design system imports, and as a Rust crate, which boom page,
Rollway's page and timber's status page take. The cloud's catalogue of
acts, which its drawer and its MCP server read, takes its labels and
keys from `acts.json`. The package also carries one browser test for each
act, which each page's own suite runs against that page.

```json
{
  "note": {
    "label": "Note",
    "key": "Enter",
    "fields": [{ "name": "words", "label": "Your note on ¶{n}" }],
    "save": { "key": "Mod+Enter", "label": "Save" },
    "close": { "key": "Escape", "words": "Your words stay here as a draft." }
  },
  "accept": {
    "label": "accept",
    "key": "y",
    "signs": true,
    "waits": "Touch {key} to accept.",
    "fails": {
      "timeout": ["The signature timed out.", "Try again, then touch your key when it blinks."],
      "no-key": ["Boom couldn't reach {key}.", "Check that it's plugged in, then try again."]
    }
  }
}
```

Decided by the person: the open package. The researcher's: its three
files, and timber publishing it for npm and as a crate.

### 2. Each open tool keeps its own page, and Boomdrive Local is the cloud's app

Boom, Rollway and timber each serve a page of their own on a host: plain,
standalone, and built from the shared parts. sluice may add a page or a
terminal page, which takes the same words and keys. Boomdrive Local's
console is the cloud's app, run on the host against the host's stores,
for one view of the whole drive there. The trial build of that console
had not been looked at when the talk was held.

Decided by the person.

### 3. A person walks a review by keys

Every page that shows a version for review walks it by keys. The person
asked for this to come first: fast, keyboard-first, with the content
laid out for review.

| Key | Does |
|---|---|
| ↑ ↓, or j k | moves to the paragraph before or after, and marks it |
| → or l, ← or h | steps into an item, or out to the list that holds it, as in the cloud's book |
| Enter, or n | opens a note under the marked paragraph, with the cursor in its box, to type or dictate |
| ⌘ Enter, or Ctrl Enter | saves the note and goes back to the paragraph |
| Esc | closes the box, and keeps its words there as a draft |
| y | accept |
| b | send back, with the open notes |
| d | drop |
| ? | shows every key |

A note is on a whole paragraph, on every page. A person who means a few
words quotes them in the note. A dictation program types into the box
that Enter opens, so the page needs nothing more for it.

In the cloud's drawer, the cursor walks the rail, then the item, then
its paragraphs, as it walks the book's tree
(`the-book-is-read-by-one-cursor-on-one-tree`). Up and down walk the
rail only while the cursor is on the rail. The book's `n` for a note
stays beside Enter.

Decided by the person: the map, and the whole paragraph. The
researcher's: the cursor's levels in the drawer and the book's `n`,
which keep the person's book design of 2026-12-12.

### 4. One touch, at the end of the review

A note is kept when the person saves it, in their name, with no touch.
One touch signs the end of the review: accept, send back with the open
notes, or drop. Today boom page asks for a touch for each note.

Decided by the person.

### 5. The key signs where it is, and the page says the same on each

On a host, the person's security key signs through the host, as the
commands do. In the cloud, the person's passkey signs in the browser.
Boomdrive Local signs through the host too, since a passkey made on a
page at `localhost` was ruled out (`a-local-trust-domain-is-made-by-timber-init-and-joins-by-a-mapping-both-sign`).

One part shows the wait at the act, the same on every page: what to do,
the key's name as timber lists it, the time left, and Cancel. Once the
wait fails, the same part says why in the person's words, what to do
next, and the program's own words under them.

Decided by the person. The researcher's: the part's four lines.

### 6. timber's key store decides which key signs, with an SSH key as the fallback

Every page and command signs with a key that timber's key store holds
for the person: on a host with no account, the store that `timber init`
makes; with an account, the account's. Boom, Rollway and sluice keep no
list of keys of their own.

The open tools also work with no timber. Then a tool signs with an SSH
key named in its settings, and checks each signature against an
allowed-signers file, the format that git uses to check signed commits.
A YubiKey's SSH key and a plain SSH key both work. Each act records
whether a touch signed it, and the page says so at the wait. Any program
that runs as the person can use a key with no touch, so a gate can
refuse an act that no touch signed.

```toml
# ~/.config/boom/config.toml, with no timber
key = { path = "~/.ssh/id_ed25519_sk" }
allowed_signers = "~/.config/git/allowed_signers"
```

Decided by the person: timber's store by default, and any SSH key,
marked, with no timber.

## What the page check found

Each page that a tool serves was read against the five rules. boom
page's narrative page is left out where its fix in progress already
mends it. No tool but boom, timber, crew and the cloud serves a page
with a form. Rule 4 holds on every page read.

| Page | Rule | What breaks | Where |
|---|---|---|---|
| cloud, every account page | 1 | When the session ends, the page goes to the sign-in by itself, and an open form is lost | cloud `packages/ui/src/account-session.ts:107`, `src/socket/connection.ts:528`, `src/stores/store-sync.tsx:258` |
| cloud, profile and People | 1 | A failed renewal of WorkOS's widget swaps the widget, with any form open in it, for a notice | cloud `packages/ui/src/views/widget-token.ts:93`, `src/views/profile.tsx:215` |
| cloud, an answer to a question from work in progress | 1 | Another member's answer closes an open answer field; after "Not done" the field opens again empty | cloud `packages/ui/src/views/question-moves.tsx:90`, `:106`, `:150` |
| cloud, a waiting batch's round | 2 | A failure of the judge shows the error's own words alone | cloud `packages/ui/src/components/round.tsx:366` |
| cloud, a browser with no passkey | 2 | "This browser cannot sign with a passkey." gives no next step | cloud `packages/ui/src/components/round.tsx:238` |
| cloud, the repository filter and the repository pick | 3 | The search field's only words are its placeholder | cloud `packages/design-system/src/RepoFilter/RepoFilter.tsx:54`, `packages/ui/src/views/pick.tsx:339` |
| cloud, the start form | 3 | "Kind" is typed as `flume/fix@1`, where a pick could offer the kinds | cloud `packages/ui/src/views/start.tsx:102` |
| cloud, the design system | 5 | Its components are tested in Node, with no browser | cloud `packages/design-system/vitest.config.ts` |
| cloud, WorkOS's widgets | 5 | The tests put stand-ins in the widgets' place, so no browser drives their forms | cloud `packages/ui/src/views/setup.tsx` |
| timber serve | 5 | The status page is proved by string checks alone | timber `crates/timber/src/commands/serve/serving_process.rs:414`, `tests/end_to_end/serve.rs` |
| crew board | 3 | The search field's and the word field's only words are a placeholder or a hidden label | crew `plugin/lib/page.html:342`, `:358` |
| crew board | 1 | Opening another panel clears an unsent word | crew `plugin/lib/page.html:1057` |
| crew board | 5 | No browser test; the tests check strings | crew `tests/py/test_page.py:149` |
| boom page, Send and the search | 1 | Sending the notes or searching moves away and loses each open note | boom `accabb468dd2`, `crates/boom/src/page.rs:570`, `:594` |
| boom page, a round's reason | 1 | The script keeps open notes' words, and loses a typed reason | boom `accabb468dd2`, `crates/boom/assets/page/page.js:373` |
| boom page, the claims' pages and Waiting on you | 1, 2 | With no script, an answer's reload wipes other open forms; the wait shows only the hint beside the button; a second act gets a bare refusal page | boom `accabb468dd2`, `crates/boom/src/page/claims.rs:840`, `src/page/waiting.rs:114`, `src/page.rs:2234` |
| boom page, every page | 1, 2 | A failure before the key waits, such as a key that the store does not hold, answers a bare page away from the form, and the form's words are lost | boom `accabb468dd2`, `crates/boom/src/page.rs:2229`, `:2298` |
| boom page, the search | 3 | The search field's only words are its placeholder | boom `crates/boom/src/page.rs:585` |
| boom page | 5 | Browser tests drive only the note form, the wait and the figures; the search, the book, the claims' views, Waiting on you's acts and Send have none | boom `crates/boom/tests/browser/` |

What already keeps the rules: no cloud page reloads on a timer; each
field built on the cloud's `text-field.tsx` has a visible label; the
cloud's round says its waits and failures in plain words with Try
again; the cloud bounds a passkey's wait to 300 seconds; timber's
status page has no form; crew says "sending to" at its form; and boom
page's fix in progress mends the narrative page's reload, its note
form, the key's name while it waits, and the end of the signing program
at the bound.


## The work it asks for, by repository

| Repository | Work |
|---|---|
| site-theme | add `acts.css`, `acts.json`, a small script that walks a review by keys for pages drawn on a server, and a browser test for each act; publish them for npm and as a Rust crate through timber |
| boom | boom page takes the crate on each page that offers an act, and drops its own colors; the review keys; a note on a whole paragraph, so the fix in progress drops its selection; a note with no touch; signing through timber's key store, with the SSH key and allowed-signers fallback; and the breaks that the page check found |
| timber | publish the package; give each key in its store a name that a page shows; `timber serve`'s status page takes the crate and gets a browser test |
| Rollway | its page, when it is built, takes the crate |
| boomdrive-cloud | the design system takes the package's colors and act parts; the catalogue of acts reads `acts.json`; the drawer walks a review by keys and takes a note on a whole paragraph; the wait for a key is the shared part; Boomdrive Local signs through the host; and the breaks that the page check found |
| crew | the breaks that the page check found, should its page stay |
| sluice | a page or a terminal page, when it is added, takes the words and keys of `acts.json` |
