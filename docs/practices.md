# Practices

The rules every falkOSS project follows, and what `bin/new-project` writes. They are binding since 2026-12-26; where
they leave something open, [kernoid](https://github.com/kernoid/kernoid) is the reference.

- **Checked:** `bin/check-project <folder>` checks what a script can – a rule it checks carries its name here, like
  `changelog`. The others are for whoever writes or reviews a change.
- **Deviating** takes a reason, written down in the repository's own `CLAUDE.md`. `check-project` reads it there and
  reports a deviation instead of a finding:

  ```markdown
  ## Deviations from falkOSS practices

  - `unsafe`: the core calls Apple's Virtualization framework, which has no safe interface.
  ```

- **Not up to a project:**
  - *Everything included* – one edition, every feature free; no paid tiers, licence keys or unlocks.
  - *No telemetry* – only connections that are technically needed or that users start themselves.
- **Before 1.0** nothing has to stay compatible; what breaks is in the changelog, with what to do.

## Repositories

| Repository | When | What | Licence | Domain |
|---|---|---|---|---|
| `.github` | always | organisation profile and the default community files of every repository: CODE_OF_CONDUCT, CONTRIBUTING, SECURITY, SUPPORT, issue and pull request templates | CC BY 4.0 | – |
| `website` | always | the landing page, GitHub Pages through Actions | AGPL-3.0-or-later | `.app` for an app, else `.org` |
| `brand` | always | the brand kit: generator, artwork, fonts – the one source of the look | generator MIT, artwork **CC BY-ND 4.0**, fonts their own (e.g. OFL) | – |
| `<name>` | always | the software and its documentation (`docs/`) | AGPL-3.0-or-later (MIT where it fits better) | docs on `.dev` |
| `whitepaper` | always | why the project exists and what it wants to become: Markdown → Typst → PDF | text CC BY 4.0 | – |
| `apps` | while app stores are wanted | desktop and mobile apps that use only the open API | MIT | – |
| protocol | when it stands apart from the core | the specification and its library, in a repository or an organisation of its own; the core is one implementation | specification CC BY 4.0, library MIT | its own `.org`/`.dev` |

The other repositories carry **copies** of the brand's artwork – updated by copying from `brand`, never edited in
place, and marked CC BY-ND 4.0 in their `REUSE.toml`. Name and logo are protected by trademark law, not by a licence.

### The whitepaper

Every project can explain itself. Its whitepaper says **why** it exists and **what it wants to become**; what it is
today is in the main repository – README, documentation, specifications, RFCs, changelog (`whitepaper`).

- **The same chapters in this order:** The problem · How it came to this · What there is today · The idea · The vision ·
  Why free and open · The name · Sources. A paper may put chapters of its own between them.
- **It opens with the same sentence:** that it says why the project exists and what it wants to become, and that what it
  can do today is in the main repository, with the link. A vision is an aim, not a promise.
- **No state in it:** no versions, dates of releases, roadmap or lists of finished features. So it does not age with
  every release.
- **What it says about others has a source,** from their own documentation where possible, with the day it was looked
  up – and it says what they do well, too.
- **Short is fine.** Two pages that explain the project are better than ten that fill the chapters.

falkOSS itself has one for the stack as a whole, beside its manifesto; small projects without an organisation of their
own (falkOSS labs) need none.

## Licences

- Every repository: `LICENSES/`, `REUSE.toml`, an SPDX header in every own source file, REUSE checked in CI (`reuse`).
- Software AGPL-3.0-or-later. MIT for apps that go into app stores, libraries made to be built into other programs
  (protocol libraries, clients of an API), and templates to copy.
- The API description (`api/openapi.json`) is MIT, so that other clients may generate code from it – in `REUSE.toml`
  and in its own `info.license` (`api-licence`).
- Texts – whitepapers, specifications, documentation prose (`docs/**/*.md`) – CC BY 4.0, so text can move freely
  between them (`docs-licence`).
- Contributions with a DCO sign-off (`git commit -s`), checked in CI on pull requests **and on pushes** (`dco`); no CLA.

## The software (`--rust-app`)

- **One core, many interfaces.** A Rust workspace: `<name>-core` (the domain, no I/O), `<name>-store`,
  `<name>-service` (every command and query – the only layer interfaces use), `<name>-api`, `<name>-tui` and the binary
  `<name>` (`serve`, `tui`, `openapi`). The web app and the apps use the API; the API is also the licence boundary.
- **kernoid first:** what kernoid has is used, not built again; what is missing there is asked for there. Then own code,
  then somebody else's. Before a release, a project moves to kernoid's current release.
  OPEN: the template does not build on kernoid yet; it will once `kernoid-core` and `kernoid-runtime` are published.
- **Own code first** (`own-code`), before anything from outside the falkOSS stack – crates, npm and Dart packages, for
  the build and the tests, too. The stack is to stand on its own: we write as much as makes sense and only as much as is
  needed. Before a dependency is taken, and when the code around one is touched, we ask:
  1. *Is there a more elegant way?* Without the function, with the standard library or the platform, or with what the
     stack or a dependency already there can do.
  2. *How much of it do we need?* What counts is our own cut, not the size of the library. If that takes under 2000 lines,
     we usually write it, from the standard and with its test vectors.
  3. *How good is what there is?* Well maintained, widely used and established code is a reason to take it; one that is
     abandoned, has a single user or brings much along is a reason to write our own. What the ecosystem has agreed on,
     like serde, is not replaced: that would cut us off from the others, and the wheel is not invented again everywhere.
  4. *Is it worth having in the core of the stack?* What more than one project can use is written in kernoid, not in
     the project.

  Cryptographic primitives and other code that security rests on stay with established, proven libraries. Formats and
  protocols over them may be our own, in `kernoid-crypt`.

  It is a matter of weighing: own code is welcome as a rule, and in doubt the maintainer is asked. What is taken stands in
  `dependencies.toml` with its reason; `OPEN:` begins the reason of one that is still to be decided or replaced.
- **Rust:** edition 2024, the toolchain pinned in `rust-toolchain.toml`, workspace lints, `rustfmt.toml`, `cargo deny`.
  `rust-version` is the toolchain's version, unless CI builds with the older one it names (`rust-version`).
- **`unsafe_code = "forbid"`** for the workspace; only crates at a foreign boundary (`-ffi`, `-wasm`, `_bridge`) have
  lints of their own, with the reason in their `Cargo.toml` (`unsafe`).
- **crates.io:** every crate is published, except those for tests and those at a foreign boundary (`publish`). A
  published crate carries all it needs: the web app is built into the crate that embeds it.
  A project has its crates' names in order before it publishes the first of them; until then they keep
  `publish = false`.
- **Names of crates** say the same in every project (`crate-names`, [below](#names-of-crates)).
- **API:** REST and JSON, described in OpenAPI **from the code** (utoipa); `api/openapi.json` is checked in and CI
  checks it matches. GraphQL only where a project needs it.
- **TUI:** ratatui; everything with the keyboard, and with the mouse – a click does what the key does.
- **Web app:** Vite and Svelte 5 with TypeScript – 6 until Svelte supports 7 –, Node 26, pnpm; types and client
  from `api/openapi.json` (openapi-typescript, openapi-fetch); the build embedded into the binary (rust-embed, from a
  folder inside the crate) with a strict Content-Security-Policy.
  Svelte because more contributors know it. An example or a demo that only wraps a Rust core in WebAssembly, like those
  of birdokulo's map, may use SolidJS.
- **Apps:** Flutter where they are cross-platform or mobile, native for macOS or Linux otherwise – in their own MIT
  repository while app-store distribution is wanted; built for the platforms below.
- **Dependencies** are pinned by the lock file, and CI builds with `--locked` (`locked`). `Cargo.toml` of a published
  crate names open ranges (`"1.0.228"`, not `"=1.0.228"`): an exact version there keeps other programs from building
  the crate in (`open-ranges`). `package.json` of an app, which nobody depends on, names exact versions.
- **Age:** each version the newest that is at least 14 days old – `scripts/check-age.py` for Cargo,
  `minimumReleaseAge` for pnpm (`pnpm-age`). Younger may be the smallest version that fixes a security advisory, named
  with it, and falkOSS's own packages: the wait guards against other people's.
- **i18n:** English source strings; translations next to them.

### Names of crates

Settled 2026-12-26. A crate is named `<name>-<role>` with a role from this table, or `<name>-<topic>` after what it is
about (`crypt`, `mime`, `map`, `law`); a topic must not look like a role. The program itself is `<name>`, without `-cli`.

| Ending | What it is | What does not belong there |
|---|---|---|
| `-core` | a project's innermost part, without I/O: the types and rules its other crates build on | files, network, database, processes |
| `-store` | where a product keeps its data, and how it syncs them | rules of the domain |
| `-service` | every command and query; the only layer interfaces use | HTTP, presentation |
| `-api` | the product's HTTP interface: routes, OpenAPI, login | the commands themselves |
| `-server` | a whole server for many people, with accounts, which other programs can build in | what a single device needs, too |
| `-client` | talks from outside to a running server or service of the project | the commands themselves |
| `-tui`, `-gui` | the interface in the terminal; a native window | – |
| `-web` | the built web app as files, with its security headers | the API's routes |
| `-i18n` | translated texts and the choice of language (in Flutter packages: `l10n`) | – |
| `-ffi`, `-wasm`, `_bridge` | bindings to C, WebAssembly, Flutter; never on crates.io | logic of its own |
| `-test-…` | helps tests only; never on crates.io | – |
| `-db`, `-http` | kernoid's alone: the interface to databases, and the protocol HTTP itself | a product's tables; a product's interface |

- **Not used for crates:** `-app` (now `-service`), `-base` (`-core`), `-locales` (`-i18n`), `-cli`, and `-sdk`, which is
  for packages on npm and pub.dev – a client in Rust is `-client`.
- The feature `log` is the signed log of events; what a program prints about itself is `logging`.
- A renamed crate that was published gets one last version without code that names its successor.

## Platforms

What apps and binaries are built and released for – fewer targets, shorter builds, smaller downloads (from kernoid's
apps, 2026-10-31):

| System | Versions | Architectures | On request from the community |
|---|---|---|---|
| macOS | 27 and later | Apple silicon (arm64) | – Intel is never built |
| iOS, iPadOS | 27 and later | arm64 | – |
| Android | 13 (API 33) and later | arm64 (`arm64-v8a`) | x64 |
| Windows | 11 and later | x64 | Arm64 |
| Linux | – | x64, arm64 | other architectures |

“On request” means a target is added once the community asks for it (an issue), not in advance. The Rust toolchain
(`rust-toolchain.toml`) lists only the targets that are built.

## Documentation and websites

- Documentation on `<name>.dev` from `docs/` in the main repository: Jekyll with the theme Just the Docs in the
  project's colours, built and published by GitHub Actions (`pages-jekyll.yml`), never from a branch.
- Websites and documentation load nothing from elsewhere (no font services, no external scripts), track nothing, and
  carry `.well-known/security.txt` where they are the project's front door (`security-txt`).
- The changelog's page is made from `CHANGELOG.md` when the documentation is built (`pages-jekyll.yml`, `changelog`),
  never kept a second time.
- With Pages through Actions the custom domain lives in the repository settings – no `CNAME` file.
- Each project has its own name, logo, colours and website; falkOSS appears only as publisher ("a falkOSS project",
  copyright). Imprint and privacy policy are falkoss.org's.

## CI

- **Every push:** format, clippy, tests and `cargo deny` on **Linux and macOS** (`ci-checks`); further targets (Windows,
  mobile, WASM) where the core has to run.
- **Every day:** the advisories for the locked dependencies (`advisories.yml`), so that one published between two
  pushes is seen (`advisories`).
- **Shared workflows** of starterpack are called pinned by commit; a fix there reaches a project when it moves the pin:
  `reuse.yml`, `dco.yml`, `pages-jekyll.yml`, `macos-runner.yml`.
- **Tools come from Nix**, on Linux and macOS alike, not from `apt-get` or Homebrew (`nix-tools`): the action
  `.github/actions/nix` of starterpack puts programs from one pinned nixpkgs on the path, runs builds beside libraries
  from there (`with-libraries`), and installs Nix where it is missing. In time all Linux and macOS runners are our own omaflake VMs: NixOS has no `apt-get`, and jobs beside each
  other must not change the machine. Left out are jobs in a container, which have that image's system, and the libraries
  that published programs are linked with (`release.yml`, `binaries.yml`): from Nix they would run on no other system.
- **macOS jobs** take the project's own Mac if one is online, else GitHub's – chosen by `macos-runner.yml`
  (`macos-runner`). Releases may be built there too. Pull requests never are: the Mac stays as a job leaves it. This
  chooses and does not protect – the repository's settings must ask for approval before workflows of outside
  contributors run.
- Every action is pinned by commit, with its version as a comment (`actions-pinned`).

## Releases

- Before a repository goes public, its history is reset to one commit.
- **`CHANGELOG.md`** in the root, after [Keep a Changelog](https://keepachangelog.com/en/1.1.0/): `## [Unreleased]`, then
  `## [1.2.3] – 2026-12-26` (`changelog`).
- **A release is a tag `vX.Y.Z`** on a commit of `main` that passed `ci.yml`, and runs `.github/workflows/release.yml`
  (`release-workflow`):
  1. `candidate` only reads: the tag is on `main`, `main`'s run passed, version and changelog fit
     (`scripts/release-check.sh`), and the environment `release` has a reviewer.
  2. `approve` waits for a maintainer – once, before anything carries the version in public.
  3. Then everything is published: crates, packages, images, apps.
  4. `announce` makes the release on GitHub from the changelog; before 1.0 a pre-release.
- **The apps share the project's version numbers** (`app-versions`, checked with `--online`), so that everybody sees what
  belongs together:
  - A release of the main repository is complete when its `apps` are out, too, with the same number. They are adapted to
    it and tested first; nothing releases them by itself.
  - The first two places are always the same: apps 0.4.x belong to the project's 0.4.x.
  - Every number is given once. A correction of the apps alone takes the next one, and the main repository leaves it
    out: apps 0.4.3, then the project's 0.4.4 and its apps 0.4.4.
  - Both `scripts/release-check.sh` refuse what does not fit: the apps' a version other than the project's they are built
    for allows, the main repository's a number the apps have used. An app that has not begun counts from its first release.
- **Only `release.yml` publishes packages** (`publish-from-release`); an image of a commit (`sha-<commit>`) may come from
  `ci.yml`.
- **No stored tokens** for crates.io, npm and pub.dev: trusted publishing, with the environments `crates-io`, `npm` and
  `pub-dev`, which admit only tags `v*` (`no-registry-tokens`).
- **Every crate on crates.io** (`crates-io`, checked with `--online`):
  - belongs to the organisation's team `core`, too (`github:<name>:core`), never to one person alone;
  - *requires* trusted publishing: crates.io then refuses every token, also a maintainer's.
- **A new crate** starts as an empty placeholder `0.0.0`, published by hand with a token – trusted publishing can only
  be set up for a crate that exists. Then the team, trusted publishing and the requirement are set, and the token is
  revoked. Its first real version already comes from `release.yml` ([setup.md](setup.md#a-new-crate)).
- The environment `release` must exist **with a reviewer before the first tag**: GitHub makes a missing one without.
- **What is published stays as it is:** a tag `v*` is never moved or deleted (`github-protection`), a release on GitHub
  is immutable. A mistake is corrected by the next version.
- Servers also come as a container image on ghcr.io with a `deploy/compose.yaml`.

## Settings on GitHub

[setup.md](setup.md) says where each is. `github-protection` is checked with `--online`; the last two only the
organisation's settings show.

- **`main`** cannot be force-pushed or deleted, in every public repository; tags `v*` neither moved nor deleted, where
  there is a `release.yml` (`github-protection`). Nobody is exempt, owners included.
- **Private vulnerability reporting** is on in every public repository (`github-protection`).
- **Two-factor authentication** is required of everybody in the organisation.
- **Immutable releases** are on for all repositories of the organisation.

## Working on it

- **English** in every repository – code, texts, commits. Claims need a source; the unverified is marked **OPEN**.
- **Git identity:** every repository and clone names its author itself (`user.name`, `user.email` in its own config),
  so that no commit carries a machine's default (`identity`).
- **Every repository** has the object format SHA-256 (`sha-256`). A SHA-1 repository cannot be switched: it is replaced
  by a new one with the history written again, which gives every commit and tag a new hash. That is the maintainer's
  step, one project at a time. Until then the check names it.
  - What reads repositories through libgit2 cannot open SHA-256 ones (tried on 2026-12-29: cargo 1.99.1 with a `git`
    dependency, Nix 2.36.0 with `github:` and `git+` inputs). A repository whose
    unpublished crates others take from Git cannot move until cargo can read it, and says so as a deviation. A flake is
    named by its archive, which works, in the documentation, too:
    `https://github.com/<name>/<name>/archive/refs/tags/v1.2.3.tar.gz`.
- **The private working folder** `<name>/` is no repository. Tokens are in `<name>/.local/`, never in a repository. Its
  `CLAUDE.md` says where things stand, first and briefly; what happened goes to a file of its own.
