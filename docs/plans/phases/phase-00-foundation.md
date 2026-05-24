# Phase 0 — Foundation

**Status:** Entwurf  
**Dauer:** 3–5 Tage  
**Voraussetzung:** Keine  
**Nächste Phase:** [Phase 1 — Prototype](phase-01-prototype.md)

---

## Ziel

Technische Basis im Repository: Godot-4-Projekt, Ordnerstruktur, Git/Git LFS, Cursor-Konventionen. Noch **kein** spielbarer Gameplay-Loop — nur lauffähiges leeres Projekt.

---

## Schritte

### 0.1 Repository & Tools

- [ ] Godot 4.3+ (oder aktuelle stabile 4.x) lokal installieren
- [ ] Git LFS installieren und im Repo aktivieren (`git lfs install`)
- [ ] `.gitattributes` für `*.png`, `*.wav`, `*.ogg`, `*.import` anlegen
- [ ] `.gitignore` für Godot (`.godot/`, `export/`, `*.tmp`)

### 0.2 Godot-Projekt anlegen

- [ ] `project.godot` erstellen (Name: **Dive**, Renderer: **Forward+** oder **Compatibility** für 2D testen)
- [ ] Ordnerstruktur anlegen:
  ```
  res/scenes/player/
  res/scenes/world/
  res/scenes/ui/
  res/scripts/autoload/
  res/scripts/player/
  res/assets/sprites/
  res/assets/audio/
  res/assets/shaders/
  res/assets/fonts/
  ```
- [ ] Leere Hauptszene `res/scenes/main.tscn` als Main Scene setzen
- [ ] Projekt einmal öffnen und schließen → `.godot/` generieren lassen

### 0.3 Autoload-Skelette (leer)

- [ ] `res/scripts/autoload/game_state.gd` — Platzhalter-Singleton
- [ ] `res/scripts/autoload/oxygen_manager.gd` — Platzhalter (Logik Phase 1)
- [ ] `res/scripts/autoload/depth_tracker.gd` — Platzhalter
- [ ] In Project Settings → Autoload registrieren

### 0.4 Cursor / Dokumentation

- [ ] `.cursor/rules/godot-gdscript.mdc` — GDScript-Konventionen (Naming, Signals, keine Magic Numbers in Scenes)
- [ ] [AGENTS.md](../../../AGENTS.md) um Verweis auf [INDEX.md](../INDEX.md) ergänzen
- [ ] [Grundkonzept](../2026-05-24-dive-grundkonzept.md) gelesen und abgestimmt

### 0.5 Erster Export-Test

- [ ] Windows Desktop Export Preset anlegen
- [ ] Export-Templates installieren
- [ ] Leeren Build exportieren und starten (Fenster öffnet sich)

---

## Abnahmekriterien

- [ ] Projekt startet in Godot ohne Fehler
- [ ] Windows-Build läuft (leere Szene reicht)
- [ ] Git-Repo committet ohne große Binärdateien (LFS aktiv)
- [ ] Alle Pfade aus Grundkonzept existieren

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Godot-Projekt | `project.godot` |
| Ordnerstruktur | `res/**` |
| Git LFS | `.gitattributes` |
| Cursor Rule | `.cursor/rules/godot-gdscript.mdc` |

---

## Notizen

<!-- Freier Bereich während der Umsetzung -->
