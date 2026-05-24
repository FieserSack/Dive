# Agenten-Anweisungen — Dive

Übergreifender Kontext für KI-Agenten in diesem Repository.

## Projektstruktur (relevant für Agenten)

- **Godot-Projekt:** `project.godot`, Spielinhalt unter `scenes/`, `scripts/`, `assets/`, `config/` (`res://…`)
- **Pläne:** [docs/plans/INDEX.md](docs/plans/INDEX.md) — Plan-Index; Phasenpläne in [docs/plans/phases/](docs/plans/phases/)
- **Cursor-Konfiguration:** [.cursor/](.cursor/) — Rules, Skills, Hooks (siehe [.cursor/README.md](.cursor/README.md))

## Arbeitsweise

- Bestehende Konventionen im Code befolgen; Änderungen minimal und fokussiert halten
- Neue Pläne in `docs/plans/` mit Datumspräfix und Status ablegen
- Projektweite Agenten-Regeln in `.cursor/rules/` als `.mdc` pflegen
- Wiederkehrende Workflows als Skills unter `.cursor/skills/` dokumentieren

## Sprache

Kommunikation und Dokumentation im Projekt: **Deutsch**, sofern nicht anders vereinbart.
