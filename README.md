# Dive

2D-Tauch-Platformer (Godot 4, GDScript). Vom Oberflächen-Start tauchst du tiefer — Sauerstoff ist die zentrale Ressource.

## Voraussetzungen

- [Godot 4.3+](https://godotengine.org/download)
- Git + [Git LFS](https://git-lfs.com/) (für Assets)

## Projekt starten

1. Repository klonen, dann `git lfs install` und `git lfs pull`
2. **CLI (Godot 4.6.3):** `run-game.bat` (Doppelklick oder CMD) — funktioniert ohne PowerShell-Policy
3. **Editor:** `run-game.bat -Editor` oder Godot → `project.godot` → **F5**

## Steuerung (Prototype)

| Aktion | Taste |
|--------|--------|
| Links / Rechts | A / D oder Pfeiltasten |
| Springen (Land) | Leertaste oder W |
| Schwimmen hoch / runter | W / S (unter Wasser) |

## Export (Windows)

1. Editor → **Editor → Verwalten von Exportvorlagen** → Templates installieren
2. **Projekt → Exportieren** → Preset **Windows Desktop** → Export nach `export/Dive.exe`

## Dokumentation

- [Plan-Index](docs/plans/INDEX.md)
- [Grundkonzept](docs/plans/2026-05-24-dive-grundkonzept.md)
