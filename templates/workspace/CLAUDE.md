# CLAUDE.md – {{name}}-Arbeitsordner (privat)

Dieser Ordner ist **kein** Git-Repository und wird nie veröffentlicht. Er bündelt die Checkouts der
GitHub-Organisation `{{name}}`. Repo-spezifisches Wissen gehört in die `CLAUDE.md`-Dateien der Repos – die werden
öffentlich, deshalb gehört alles Persönliche hierher. Hier steht der **aktuelle Stand, kurz und oben**; was war, kommt
nach `verlauf.md`. Angelegt {{date}} mit `falkoss/starterpack` (`bin/new-project`).

## Worum es geht

**{{name}}** – {{tagline}}. Ein falkOSS-Projekt (Beschluss der Gesellschafter: OFFEN).
<!-- OFFEN: Zweck, Zielgruppe, Abgrenzung; Herkunft und Bedeutung des Namens. -->

| Ordner | Repo | Inhalt |
|---|---|---|
| `{{name}}/` | `{{name}}/{{name}}` | Software und Doku ({{docs_domain}}, `docs/`) – **{{licence}}**. Regeln: `{{name}}/CLAUDE.md` |
| `brand/` | `{{name}}/brand` | Brand-Kit (vorläufig) – Grafik **CC BY-ND 4.0**, Generator MIT; Kopien in den anderen Repos |
{{#whitepaper}}
| `whitepaper/` | `{{name}}/whitepaper` | Whitepaper (Markdown → Typst → PDF, `build.sh`), Text **CC BY 4.0** |
{{/whitepaper}}
| `website/` | `{{name}}/website` | One-Page (GitHub Pages), Englisch; Impressum/Datenschutz verlinkt auf falkoss.org |
| `.github/` | `{{name}}/.github` | Org-Profil |

**Stand {{date}}:** lokal angelegt, je ein Commit, **nicht gepusht**. Organisation und Repos auf GitHub: OFFEN
(legt der Maintainer an, privat; Texte und Checkliste: `github.md`). Vorschau der Website: `preview_start` mit `{{name}}-website` (Port {{port}}).

## Name und Domains

Prüfung mit `falkoss/starterpack/bin/check-name {{name}}{{check_flags}}` – Ergebnis mit Datum hier eintragen.
Hauptdomain: **{{main_domain}}** (Website), **{{docs_domain}}** (Doku). Pflicht: {{required_domains}}.
Registriert: OFFEN. Markenrecherche (DPMA, EUIPO, TMview, WIPO; Klassen 9/42): OFFEN.

## Zugang

- Token: `.local/developer/agent.env` in diesem Ordner enthält `GITHUB_TOKEN` (fine-grained, Org `{{name}}`: Contents,
  Workflows, Actions je Read and write; Ablaufdatum: OFFEN). **Nie ausgeben, loggen oder in Dateien/Repos/Commits
  kopieren.** Pushen mit leerem Helper vorweg:
  `set -a; . <dieser Ordner>/.local/developer/agent.env; set +a; git -c credential.helper= -c credential.helper='!f() { echo username=x-access-token; echo "password=$GITHUB_TOKEN"; }; f' push`
- `gh`: `nix run nixpkgs#gh --` mit `GH_TOKEN=$GITHUB_TOKEN`.
- Repo-Einstellungen (Sichtbarkeit, Pages, Domains, Secrets) macht der Maintainer, nicht das Token.

## Regeln

- Für alle Projekte gilt `falkoss/starterpack/docs/practices.md`; prüfen mit `falkoss/starterpack/bin/check-project`.
  Abweichungen mit Grund in die `CLAUDE.md` des Repos.
- Git-Identität in jedem Repo und Klon vor dem ersten Commit selbst setzen (`user.name`, `user.email`).
- Mit dem Maintainer Deutsch; in den Repos alles Englisch (Code, Doku, Commits).
- Keine persönlichen Daten in getrackten Dateien. Nichts löschen – nach `_to_delete/` verschieben.
- Belegt vor behauptet; Unbelegtes als `OPEN`/`OFFEN` markieren.
- Kein Tracking, keine Telemetrie, keine extern geladenen Schriften/Skripte. Alles inklusive.
- Commits mit Sign-off (`-s`, DCO), **pushen nur nach Rückfrage**.
- Vor dem Public-Schalten Historien auf einen Commit zurücksetzen (`falkoss/starterpack/docs/setup.md`, Schritt 11).
