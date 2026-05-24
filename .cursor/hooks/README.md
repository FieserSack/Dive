# Projekt-Hooks

Hook-Skripte für Agent-Events (Audit, Validierung, Kontext-Injektion).

## Einrichtung

1. Skript hier ablegen (z. B. `validate-shell.sh`)
2. In [../hooks.json](../hooks.json) registrieren

`hooks.json` existiert noch nicht — bei Bedarf anlegen. Cursor-Dokumentation: Session-, Tool- und Shell-Events (`preToolUse`, `beforeShellExecution`, …).

## Pfade

Projekt-Hooks laufen vom Repository-Root; in `hooks.json` Pfade wie `.cursor/hooks/mein-hook.sh` verwenden.
