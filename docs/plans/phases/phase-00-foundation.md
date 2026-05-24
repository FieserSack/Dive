# Phase 0 — Foundation

**Status:** Umgesetzt  
**Dauer:** 3–5 Tage  
**Voraussetzung:** Keine  
**Nächste Phase:** [Phase 1 — Prototype](phase-01-prototype.md)

---

## Ziel

Technische Basis im Repository: Godot-4-Projekt, Ordnerstruktur, Git/Git LFS, Cursor-Konventionen. Noch **kein** spielbarer Gameplay-Loop — nur lauffähiges leeres Projekt.

---

## Schritte

### 0.1 Repository & Tools

- [x] Godot 4.3+ (oder aktuelle stabile 4.x) lokal installieren
- [x] Git LFS installieren und im Repo aktivieren (`git lfs install`)
- [x] `.gitattributes` für `*.png`, `*.wav`, `*.ogg`, `*.import` anlegen
- [x] `.gitignore` für Godot (`.godot/`, `export/`, `*.tmp`)

### 0.2 Godot-Projekt anlegen

- [x] `project.godot` erstellen (Name: **Dive**, Renderer: **Forward+** oder **Compatibility** für 2D testen)
- [x] Ordnerstruktur anlegen (`scenes/`, `scripts/`, `assets/`, `config/` unter Projektroot, Godot-Pfade `res://…`)
- [x] Leere Hauptszene `scenes/main.tscn` als Main Scene setzen
- [x] Projekt einmal öffnen und schließen → `.godot/` generieren lassen

### 0.3 Autoload-Skelette (leer)

- [x] `scripts/autoload/game_state.gd` — Platzhalter-Singleton
- [x] `scripts/autoload/oxygen_manager.gd` — Platzhalter (Logik Phase 1)
- [x] `scripts/autoload/depth_tracker.gd` — Platzhalter
- [x] In Project Settings → Autoload registrieren

### 0.4 Cursor / Dokumentation

- [x] `.cursor/rules/godot-gdscript.mdc` — GDScript-Konventionen (Naming, Signals, keine Magic Numbers in Scenes)
- [x] [AGENTS.md](../../../AGENTS.md) um Verweis auf [INDEX.md](../INDEX.md) ergänzen
- [x] [Grundkonzept](../2026-05-24-dive-grundkonzept.md) gelesen und abgestimmt

### 0.5 Erster Export-Test

- [x] Windows Desktop Export Preset anlegen
- [ ] Export-Templates installieren
- [ ] Leeren Build exportieren und starten (Fenster öffnet sich)

---

## Abnahmekriterien

- [x] Projekt startet in Godot ohne Fehler
- [ ] Windows-Build läuft (leere Szene reicht)
- [x] Git-Repo committet ohne große Binärdateien (LFS aktiv)
- [x] Alle Pfade aus Grundkonzept existieren

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Godot-Projekt | `project.godot` |
| Ordnerstruktur | `scenes/**`, `scripts/**`, `assets/**` |
| Git LFS | `.gitattributes` |
| Cursor Rule | `.cursor/rules/godot-gdscript.mdc` |

---

## Notizen

- Export-Templates und Windows-Build erfordern lokal installiertes Godot (siehe [README.md](../../../README.md))
