# The cache

A cache entry is bytes a build left on any host, named by their digest
and the build identity; any host that built them writes it, and any
host whose build identity matches reads it (52). The same bytes are one
store object whether a cache entry or an artifact names them, and
writing bytes is never an offer (100). It is the lowest of the
three levels of trust: "someone built this", covered by no claim beyond
the writing host's own.

A cache entry is never an artifact (53). Reading one offers nothing and
accepts nothing; no channel, index or policy names one. The same bytes
become an artifact only through a publish, which attaches the claims
that make them worth trusting. A cache entry may be removed at any time,
and a build whose entry is gone builds again (54); nothing accepted or
released is ever removed because of what the cache does.

The cache lives in the same content-addressed store as the artifacts,
under the least-trusted name, which is what lets a cache hit, an
accepted artifact and a released version be the same bytes at three
levels of trust without a copy. Where the store is a registry, the
cache may be a separate, cheaper registry or a local one; the digest is
the same either way (1).

A verifier's rebuild reads no cache entry it did not write (55), so a
poisoned cache input never reaches a version the policy asked to have
rebuilt (30).

moon's output archives are the first cache entries: an archive keyed by
the task hash, pushed by the host that ran the task and replayed by any
worktree or fleet host with the same hash. moon reads its own outputs
directory before it asks any remote, and every checkout on a host
shares that directory, so the cache reaches moon as a consumer layout
(C.11): `sync` renders into the directory the entries whose task hashes
the landing's verdicts name, for the landed revisions the checkout
descends from, and a task whose inputs are unchanged since that base
hashes the same and replays. The archive is the store's blob, so
rendering an entry is a link, never a copy; the unpacking that follows
is moon's own, as on any hit. A step after a landing pushes the archives
that landing's build left. Nothing speaks moon's remote protocol, since
the directory is what moon reads first; a registry profile that cannot
link renders by one copy.

Every checkout takes the drive's results this way, before its first
build, as it is made ready: an agent's worktree, a place where sluice
runs checks, and a forge's machine before its checks (149). `sync`
writes each result that a trusted pass names for the host's system,
for the newest merge of the branch the checkout starts from. A test
that left no files needs no bytes: its pass is its whole result, and
`sync` writes it in the build tool's form.

A pass names the digest of each file its check made, and every reader
takes a check's file by that digest alone (150). So any host may write
a cache entry under any build identity, and only the bytes that a
trusted pass names are ever used.

Each popular build tool joins the same way, by a build profile that
reads its records and a cache that `sync` writes in the tool's own
form (C.18):

| build tool | the cache `sync` writes |
|---|---|
| moon | its outputs folder, one archive for each task hash |
| Nix | the host's Nix store, which Nix fills from the drive's Nix cache |
| Bazel | its disk cache, by action digest |
| Gradle | its local build cache |
| Nx | its local cache folder |
| Turborepo | its local cache folder |

No process of timber speaks a build tool's remote cache protocol. A
result that arrives after a checkout was made ready runs once more in
that checkout, which costs that one run.
