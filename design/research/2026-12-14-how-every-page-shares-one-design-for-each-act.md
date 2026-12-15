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

## Questions with the person

The first round, asked on 2026-12-14, with the researcher's
recommendation for each:

1. Where one act's design lives. Recommended: an open shared package,
   grown from site-theme, that holds the colors and type and each act's
   look, words and states, which the cloud's design system and each
   tool's own page both take.
2. What a tool's page on a host is. Recommended: boom page and timber's
   status page stay each tool's own page, built from the shared parts,
   and the console on a host is the cloud's app against the host's
   stores.
3. How signing reads the same. Recommended: the key signs where it
   already works, on the host or in the browser, and one shared part
   says the same words in the same place on both.
4. Whether a note is on a whole paragraph or on selected words.
   Recommended: a whole paragraph on every page.
