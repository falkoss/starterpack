# starterpack

**The falkOSS starter pack** – what a new project usually starts with when it is set up the
[falkOSS](https://falkoss.org) way:

- its own GitHub organisation, with `.github`, `website`, `brand`, the main repository and a `whitepaper`
- a lowercase name that is free – organisation, `.org` and `.dev`, no trademark in the way
- AGPL-3.0-or-later, an SPDX header in every file, REUSE in CI
- a DCO sign-off on every commit, no CLA
- everything included, no telemetry, no tracking, no fonts from elsewhere
- its own look in its own `brand` repository (artwork CC BY-ND 4.0), and "a falkOSS project" in the footer
- documentation on `.dev` from the main repository's `docs/`, built with Jekyll and published by GitHub Actions
- optionally the usual shape of the software: a Rust core with a TUI, an OpenAPI-described API and a Svelte web app
  (`--rust-app`)
- a whitepaper that says why the project exists and what it wants to become, typeset with Typst, DRAFT behind every page until it isn't one
- a changelog and a release workflow: a tag, one approval, then everything is published
- a private working folder and a token that can push but cannot change settings

Here: the rules all projects follow ([docs/practices.md](docs/practices.md)) and the script that checks them, the name
check, the setup steps, and the templates that write all of the above in one step. The starter pack does not make a
project a falkOSS project – falkOSS itself decides that ([docs/setup.md](docs/setup.md), step 2). A project may deviate
from a rule where it has a reason, and writes it down; everything included and no telemetry are not up to a project.

| Path | What |
|---|---|
| [docs/naming.md](docs/naming.md) | how a project gets its name: organisation, domains, trademark, language |
| [docs/setup.md](docs/setup.md) | every step from the name to the first push – what is scripted, what the maintainer does by hand |
| [docs/practices.md](docs/practices.md) | the rules every project follows: repositories, licences, stack, docs, CI, releases |
| [bin/check-name](bin/check-name) | checks a name: GitHub organisation, domains (RDAP/whois), package registries; prints the trademark searches |
| [bin/new-project](bin/new-project) | writes the working folder with all repositories, the brand kit and the token folder |
| [bin/check-project](bin/check-project) | checks whether a project's repositories follow the rules |
| [templates/](templates/) | what `new-project` fills in – one folder per repository; `rust-app/` is laid over `main/` |
| [.github/workflows/](.github/workflows/) | the shared workflows projects call, pinned by commit: `reuse.yml`, `dco.yml`, `pages-jekyll.yml`, `macos-runner.yml`; and the actions `rustup` and `nix` (programs from nixpkgs) |

## Quick start

```sh
bin/check-name spezado --app                       # is the name free?
bin/new-project spezado --tagline "Free accounting for everyone" --app --rust-app
bin/check-project ../../spezado                    # does it follow the rules?
```

`new-project` writes next to the falkOSS working folder (default: the parent of `falkoss/`):

```
<name>/                      private working folder, not a repository
  CLAUDE.md                  private notes (German), from templates/workspace
  .claude/launch.json        website preview
  .local/developer/agent.env GITHUB_TOKEN= (empty, mode 600 – paste the token there)
  .github/                   <name>/.github   – organisation profile
  website/                   <name>/website   – one static page, GitHub Pages
  brand/                     <name>/brand     – the brand kit: generator (MIT), artwork (CC BY-ND 4.0)
  <name>/                    <name>/<name>    – the software, docs/ for .dev, CI (REUSE, DCO; with --rust-app
                                                 crates/, web/, api/, format, lints, tests, cargo deny,
                                                 daily advisories, releases)
  whitepaper/                <name>/whitepaper – Markdown → Typst → PDF
```

Every repository gets `git init -b main`, a remote `https://github.com/<name>/<repo>.git` and a first signed-off
commit. Nothing is pushed and nothing is created on GitHub: the organisation, the repositories, the token and all
repository settings are the maintainer's ([docs/setup.md](docs/setup.md)).

## Requirements

`python3` (3.9 or later, for `check-project` 3.11; standard library only), `git`, `rsvg-convert` (`nix shell nixpkgs#librsvg`)
for the brand kit, `whois` for some domains. The whitepaper build needs pandoc and typst in pinned versions or `nix`.

## Licence

The scripts and the shared workflows: [AGPL-3.0-or-later](LICENSE). The [templates](templates/), there to be copied:
[MIT](LICENSES/MIT.txt) – the headers in them are those of the project they are written into. The texts in
[docs/](docs/): [CC BY 4.0](LICENSES/CC-BY-4.0.txt). The IBM Plex fonts:
[SIL Open Font License 1.1](LICENSES/OFL-1.1.txt).

© 2026 falkOSS – Falcon Lake Open Source Software gUG (haftungsbeschränkt) i. G. and the starterpack contributors
