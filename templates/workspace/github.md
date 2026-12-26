# GitHub-Einstellungen für {{name}}

Zum Kopieren beim Einrichten; der Ablauf mit Begründungen steht in `falkoss/starterpack/docs/setup.md`. Die
Einstellungen macht der Maintainer, das Token darf sie nicht ändern. Texte Englisch, weil öffentlich.

## Organisation (Schritt 3)

| Feld | Wert |
|---|---|
| Name | `{{name}}` |
| Beschreibung | {{tagline}}. |
| Mail | `support@{{name}}.org` |
| URL | `https://{{main_domain}}` |
| Ort | Germany |
| Logo | `brand/png/social/github-avatar-500.png` |

Team **`core`** – Beschreibung: The maintainer circle: reviews, releases, security and RFC decisions.
Rollen: *All-repository maintain* und *Security manager*. Logo: dasselbe wie die Organisation.

## Repositories (Schritt 4)

| Repo | Beschreibung | Website |
|---|---|---|
| `{{name}}` | {{tagline}}. | `https://{{docs_domain}}` |
| `.github` | The organisation profile and community files of {{name}}. | – |
| `brand` | The brand kit of {{name}}: logo, colours, icons and their generator. | – |
| `website` | The website of {{name}}. | `https://{{main_domain}}` |
{{#whitepaper}}
| `whitepaper` | The whitepaper of {{name}}: the idea, the design and the plan. | – |
{{/whitepaper}}
| `apps` (falls es sie gibt) | The desktop and mobile apps of {{name}}. | – |

## Erledigt

- [ ] Organisation gehört dem Unternehmen, Profil ausgefüllt, Domains verifiziert
- [ ] Zwei-Faktor-Anmeldung für alle verlangt, unveränderliche Releases für alle Repos an
- [ ] Team `core` mit Beschreibung und beiden Rollen
- [ ] crates.io und andere OAuth-Apps für die Organisation freigegeben, soweit gebraucht
- [ ] Repos angelegt (privat, leer, SHA-256), Beschreibungen eingetragen, Wiki aus
- [ ] Token in `.local/developer/agent.env`, Ablaufdatum in der `CLAUDE.md`
- [ ] Je ein Commit gepusht, CI grün, danach öffentlich
- [ ] Pages und Domains für `website` und `{{name}}`
- [ ] Logo bei Organisation und Team, Social Preview in jedem Repo
- [ ] Private Meldung von Sicherheitslücken in jedem öffentlichen Repo an
- [ ] Ruleset `main` in jedem öffentlichen Repo: Löschen und Force-Push verboten, keine Ausnahmen
- [ ] Ruleset `releases` für Tags `v*` in jedem Repo mit `release.yml`: Verschieben und Löschen verboten
- [ ] Umgebung `release` (Prüfer: Team `core`, nur Tags `v*`) in jedem Repo mit `release.yml`
- [ ] Umgebungen `crates-io`, `npm`, `pub-dev` nach Bedarf (nur Tags `v*`, ohne Prüfer)
