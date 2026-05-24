# KI- & Agenten-Konfiguration (Cursor)

Zentrale Ablage für alle Cursor-/KI-bezogenen Projektartefakte. Diese Struktur folgt den Cursor-Best-Practices und ist versionierbar im Repository.

## Verzeichnisstruktur

| Pfad | Zweck |
|------|--------|
| [rules/](rules/) | Persistente Regeln (`.mdc`) — Coding-Standards, Konventionen, dateispezifische Hinweise |
| [skills/](skills/) | Projekt-Skills (`SKILL.md`) — wiederkehrende Workflows und Domänenwissen für den Agenten |
| [hooks/](hooks/) | Hook-Skripte — Automatisierung vor/nach Agent-Events |
| `hooks.json` | Hook-Registrierung (wird bei Bedarf angelegt) |

## Weitere Dateien

- **[../AGENTS.md](../AGENTS.md)** — Übergreifende Anweisungen für Agenten (Projektkontext, Prioritäten)
- **[../docs/plans/](../docs/plans/)** — Projektpläne (nicht Cursor-spezifisch, aber oft von Agenten genutzt)

## Hinweise

- **Projekt vs. global:** Einstellungen hier gelten nur für dieses Repo. Persönliche Skills/Rules liegen unter `~/.cursor/`.
- **Skills:** Nie in `~/.cursor/skills-cursor/` anlegen — das ist für Cursor-interne Skills reserviert.
- **Rules:** Kurz halten (< 50 Zeilen pro Regel), eine Sache pro Datei.
