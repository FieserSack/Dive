# Phase 3 — World Expansion

**Status:** Entwurf  
**Dauer:** 6–10 Wochen  
**Voraussetzung:** [Phase 2 abgeschlossen](phase-02-vertical-slice.md)  
**Nächste Phase:** [Phase 4 — Polish](phase-04-polish.md)

---

## Ziel

Aus dem Vertical Slice eine **verbundene Unterwasserwelt** (Metroidvania-light): mehrere Tiefenzonen, horizontales Erkunden, Strömungen, weitere Luftquellen, Backtracking mit neuen Wegen.

---

## Schritte

### 3.1 Weltkarte & Zonen-Design

- [ ] Grobe Weltkarte (Papier/Miro): Zonen 1–4 + Verbindungen
- [ ] Pro Zone: Tiefe-Bereich, Biom, Farbpalette, Gefahren
- [ ] `docs/design/world-map.md` dokumentieren

### 3.2 Szenen-Architektur

- [ ] Entscheidung: eine große World-Szene vs. Subscenes pro Zone mit `SceneTree.change_scene_to_packed` an Toren
- [ ] `WorldGate` Node: lädt nächste Zone, behält `GameState` (O₂, Checkpoints)
- [ ] Persistente Checkpoints in `GameState`

### 3.3 Zone 2 — Mitteltiefe

- [ ] Level blocken → Art Pass → Kollision final
- [ ] Neue Mechanik: **Strömung** (`Area2D` + Konstante auf `velocity`)
- [ ] Mindestens 1 „Sauerstoff-Pflanze“ (selten, voll refill)

### 3.4 Zone 3 — Tiefe

- [ ] Höherer `depth_factor` spürbar
- [ ] Dunklere Parallax + stärkerer Shader
- [ ] Optional: einfache Gegner oder Umgebungsgefahr (Quallen, Stacheln)

### 3.5 Zone 4 — Tiefster Bereich (MVP-Ende)

- [ ] Boss-Raum oder Ziel-Objekt (z. B. Wrack, Artefakt)
- [ ] Belohnung: dauerhaft größeres O₂-Tank-Upgrade? (Design-Entscheidung)
- [ ] Rückweg zur Oberfläche als Spannungsbogen testen

### 3.6 Backtracking & Locks

- [ ] 1–2 Wege zunächst versperrt (enge Ritze / starker Strom)
- [ ] Freischaltung nach Upgrade oder Schalter in anderer Zone
- [ ] Minimap optional (später Polish) — hier nur Platzhalter-Idee notieren

### 3.7 Weitere Interaktionen

- [ ] Zerbrechliche Wände / Schalter (einfach)
- [ ] Sammelobjekt ohne Ressource (Lore, Steam-Achievement-Vorbereitung)

### 3.8 Performance

- [ ] Große Level: Sichtbarkeit per Layer oder `VisibleOnScreenNotifier2D`
- [ ] Asset-Größen prüfen (Texture-Atlas wo sinnvoll)
- [ ] Ziel: stabile 60 FPS auf Referenz-PC

### 3.9 Playtest Durchlauf

- [ ] Vollständiger Run Oberfläche → tiefstes Ziel → zurück (45–90 Min Ziel)
- [ ] Softlocks und O₂-Dead-Ends dokumentieren und fixen

---

## Abnahmekriterien

- [ ] Mindestens 3 spielbare Zonen (+ Slice-Zone) verbunden
- [ ] Strömung und mindestens ein Backtracking-Moment
- [ ] Checkpoints persistent über Zonenwechsel
- [ ] Kein Softlock im Hauptpfad
- [ ] Spielbare Gesamtdauer MVP: ~45 Min

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Weltkarte | `docs/design/world-map.md` |
| Zonen | `res/scenes/world/zone_*.tscn` |
| WorldGate | `res/scenes/world/world_gate.tscn` |

---

## Notizen
