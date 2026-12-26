# Setting up a project

From the name to the first push. **[script]** marks what starterpack does, **[maintainer]** what is done by hand – creating
organisations and repositories, tokens and every repository setting (visibility, Pages, domains, secrets) stay with
the maintainer; the agent token cannot change them on purpose.

## 1. Name [script + maintainer]

`bin/check-name <name> [--app] [--eu] [--de]`, then the manual checks in [naming.md](naming.md). Buy the required
domains once the name passes. Write down where the name comes from – the text goes onto the website, the profile, the
README and the whitepaper ([naming.md](naming.md#explaining-the-name)).

## 2. Decision [maintainer]

A project with its own organisation, domain, brand, team or money needs a decision of the falkOSS shareholders; a
small project without any of these goes to **falkoss-labs** instead and needs none. Record the decision in
`falkoss/legal` (private).

## 3. GitHub organisation [maintainer]

- Create `github.com/<name>` on the free plan. It belongs to a **business**, not to a person: `falkOSS – Falcon Lake
  Open Source Software gUG (haftungsbeschränkt)`, with `i. G.` at the end until the company is registered. Contact
  e-mail: `support@<name>.org`, which has to receive mail (a forward is enough).
- Two owners, so that nobody is locked out.
- Settings → Authentication security: **require two-factor authentication** for everybody. Turn it on for your own
  account first.
- Settings → Repository → General → Releases: **immutable releases** for **all repositories**. It counts for releases
  made from then on. A workflow has to attach every file before the release is published: `gh release create <tag>
  <files>` does, as does a draft that is published last; `gh release upload` to a published release fails.
- Profile: display name `<name>` (lowercase), a one-line description of its own, the e-mail, the URL of the main domain.
- Team **`core`**, with the maintainers. Description: `The maintainer circle: reviews, releases, security and RFC
  decisions.` Then Settings → Organization roles → Role assignments: give the team **All-repository maintain** and
  **Security manager** (one at a time).
- Verify the domains in the organisation (DNS TXT) once they are registered.

`new-project` writes all texts for the organisation, the team and the repositories, filled in and with a checklist, to
`github.md` in the working folder ([template](../templates/workspace/github.md)).

## 4. Repositories and token [maintainer]

Create, **private** to begin with: `.github`, `website`, `brand`, `<name>` and, if there is one, `whitepaper`. Empty – no
README, licence or .gitignore (the first commit comes from starterpack) – and with the object format **SHA-256**
(an option when creating a repository, a public preview on GitHub; it cannot be changed later, and a SHA-1
repository does not accept the SHA-256 history starterpack writes).

Every repository gets a one-line description, from `github.md`: `<name>/<name>` has its own, like the organisation; the
others share the same wording in all projects. `website` and `<name>` also get their address as the website. Wikis
off – the documentation is in `docs/`.

Token – a **fine-grained personal access token** (<https://github.com/settings/personal-access-tokens/new>):

| Setting | Value |
|---|---|
| Resource owner | the organisation `<name>` (the organisation may have to approve it) |
| Repository access | All repositories |
| Contents | **Read and write** |
| Workflows | **Read and write** |
| Actions | **Read and write** |
| Metadata | Read (added automatically) |
| Everything else | no access – no Administration, no Pages, no Secrets |
| Expiration | as long as allowed; note the date in the working folder's `CLAUDE.md` |

Paste it into `<name>/.local/developer/agent.env` in the working folder after `GITHUB_TOKEN=` (step 5 creates the file,
mode 600). Never print, log or commit it. Each organisation has its own token – never mix them.

## 5. Working folder [script]

```sh
bin/new-project <name> --tagline "One line in English" [--app] [--eu] [--de] [--whitepaper] [--rust-app]
                       [--licence MIT] [--accent "#5AA9E6"] [--port 8014]
                       [--api-port 18080] [--identity "name <email>"]
```

It writes the working folder next to `falkoss/` with `CLAUDE.md` (German, private), `.claude/launch.json`, the
repositories with SHA-256 objects, a first signed-off commit and their remotes, and `.local/developer/agent.env`. The
brand kit is generated in `brand/` with a provisional design and its artwork is copied into `website/`, the profile and
the main repository's `docs/assets/` (and `web/public/`). With `--rust-app` the main repository gets the Rust core, TUI,
API and web app ([practices.md](practices.md)). It never overwrites: an existing folder stops it. The API port defaults
to the website preview port + 10000, so the two never meet.

Every repository gets a git author and committer in its own config, so that no commit carries the machine's default (a
real name, a host name): `--identity`, or else the one in the starterpack checkout's own config. A clone needs it set
again.

`bin/check-project <name>` says whether the folder follows the [practices](practices.md) – run it after every larger
change, too.

The CI of every repository calls the shared workflows of starterpack, pinned to the commit of the checkout that wrote
it – that commit must be on GitHub (`new-project` warns if it is not).

## 6. First push [maintainer's OK]

Push only after the maintainer said yes. In each repository, with an empty credential helper first (otherwise the
keychain answers with old data):

```sh
set -a; . <working folder>/.local/developer/agent.env; set +a
git -c credential.helper= -c credential.helper='!f() { echo username=x-access-token; echo "password=$GITHUB_TOKEN"; }; f' push -u origin main
```

`gh` takes the same token as `GH_TOKEN`; without it installed: `GH_TOKEN=$GITHUB_TOKEN nix run nixpkgs#gh -- …`.

## 7. Domains and Pages [maintainer]

- DNS at the registrar: apex A records to GitHub Pages `185.199.108.153`, `185.199.109.153`, `185.199.110.153`,
  `185.199.111.153`; `www` as CNAME to `<name>.github.io`. DNSSEC where possible.
- `website`: Settings → Pages → Source **GitHub Actions**; custom domain; **Enforce HTTPS** once the certificate is
  there. Then add `canonical`, `og:url`, an absolute `og:image` and `Canonical:` in
  `.well-known/security.txt`.
- `<name>`: Settings → Pages → Source **GitHub Actions** (never a branch), custom domain `<name>.dev`, **Enforce
  HTTPS** – the documentation from `docs/`, as soon as the main repository is public (Pages from private repositories
  needs a paid plan). With Actions the domain lives in the settings; no `CNAME` file is needed.
- All other domains: redirect 301 to the main domain.
- Mail: `support@falkoss.org` is the contact until the project has its own mail (MX, SPF, DKIM, DMARC).

## 8. Brand [maintainer + script]

Replace the provisional design in `brand/generate.py` (mark, wordmark, colours – the export part in
`brandkit.py` stays), run it, and copy the artwork where `brand/README.md` lists it: `brand/web/*` to `website/`,
the favicons and the lockup to `<name>/docs/assets/` (and `<name>/web/public/`), the lockups to `website/assets/` and
`.github/profile/assets/`. Set the social preview (`png/social/<name>-social-1280x640.png`) in each repository's
settings and the avatar (`png/social/github-avatar-500.png`) in the organisation and in the team `core`. Update the
colours in the whitepaper template.

## 9. falkOSS [script + maintainer]

- falkOSS working folder `CLAUDE.md`: the project, its organisation and folder.
- **Once public:** add it to falkoss.org and the falkOSS profile (icon from the brand kit to
  `website/assets/projects/`), in the agreed order, and its building blocks to the map of the stack
  (`falkoss/stack`, `data/`).

## 10. Releases [maintainer]

Before the first tag, in **every repository with a `.github/workflows/release.yml`** (the main one, `apps`, …):

- Settings → Environments: **`release`** with the team `core` as **required reviewer**, for tags `v*` only – GitHub
  makes a missing environment by itself, without reviewers, and nothing would ask; `candidate` refuses a release
  without them. On the free plan, reviewers need a public repository. "Prevent self-review" stays off while there is
  only one maintainer: nobody else could approve.
- **`crates-io`**, **`npm`**, **`pub-dev`** as needed, for tags `v*` only, without reviewers.
- Every crate on crates.io, as below. No registry token is stored on GitHub.

For macOS jobs on a Mac of our own (`macos-runner.yml`), the organisation's secret `RUNNERS_TOKEN`: a fine-grained token
that may only read the organisation's self-hosted runners. Then Settings → Actions → General: approval for runs of
**all outside contributors** – a pull request can name the Mac's labels itself.

### A new crate

For every crate that will be published, before the first tag that contains it – `candidate` refuses a release with a
crate that crates.io does not know:

1. On crates.io, a token that expires soon, with the scopes `publish-new` and `change-owners`; then `cargo login`.
2. Publish the placeholder, an empty crate `0.0.0` that reserves the name, outside of the repository:

   ```sh
   cargo new --lib --vcs none <crate> && cd <crate>
   printf '//! Reserved for <name>: https://github.com/<name>/<name>\n' > src/lib.rs
   # Cargo.toml: version = "0.0.0", description, license and repository as in the real crate
   cargo publish
   ```

3. Once per organisation: grant crates.io access to it, or it does not see the team. An owner does that under the
   organisation's Settings → Third-party Access → OAuth app policy, or under their own Settings → Applications →
   Authorized OAuth Apps → crates.io → Organization access → **Grant**. Then
   `cargo owner --add github:<name>:core <crate>`.
4. On crates.io, in the crate's settings: **trusted publishing** from GitHub – the repository `<name>/<name>`, the
   workflow `release.yml`, the environment `crates-io` –, then **require trusted publishing**.
5. `cargo logout`, and revoke the token on crates.io.
6. The first real version comes with the next release, through `release.yml`. `bin/check-project <name> --online
   --only crates-io` says whether team and requirement are set; which workflow and environment crates.io names, only
   its settings show.

## 11. Before going public [maintainer]

- Reset each repository's history to one commit (the projects start their public history clean).
- Check: no personal data, no paths like `/Users/…`, REUSE clean, CI green; the name is explained on the website,
  in the profile, the README and the whitepaper, with no OPEN left.
- Switch visibility: `.github` and `website` first, the main repository with its first release.
- In every public repository: Settings → Security → **Private vulnerability reporting** on. `SECURITY.md` sends people
  there; while it is off, the button is missing.
- In every public repository, once its history is the one commit: Settings → Rules → Rulesets, both **active** and with
  an empty bypass list. On the free plan they need a public repository.
  - Branch ruleset `main`, target the default branch: **restrict deletions**, **block force pushes**. Nothing else – a
    fast-forward push to `main` stays possible.
  - Tag ruleset `releases`, target `v*`, where there is a `release.yml`: **restrict updates**, **restrict deletions**.
    If a release fails after its tag, run the workflow again; if the commit itself is wrong, take the next version.
- `bin/check-project <name> --online --only github-protection` says what is missing.
- Trademark: a professional search, then the word mark (classes 9 and 42) – filed by falkOSS.
