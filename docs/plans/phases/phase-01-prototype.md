# Phase 1 — Prototype

**Status:** Umgesetzt  
**Dauer:** 2–3 Wochen  
**Voraussetzung:** [Phase 0 abgeschlossen](phase-00-foundation.md)  
**Nächste Phase:** [Phase 2 — Vertical Slice](phase-02-vertical-slice.md)

---

## Ziel

**Spielbarer Kernloop** mit Placeholder-Grafik: Schwimmen/Laufen, Kamera, Sauerstoff mit Tiefen-Verbrauch, einfaches HUD, Blockout-Level mit Wasserlinie. Finale Ori-ähnliche Assets noch **nicht** — nur Blockout/Placeholder.

---

## Schritte

### 1.1 Spieler-Bewegung

- [x] `CharacterBody2D` Szene `res/scenes/player/player.tscn`
- [x] Input Map: links/rechts, springen, hoch/runter (Schwimmen)
- [x] Zustände: `Surface` (Land), `Underwater` (Schwimmen, reduzierte Gravity)
- [x] Placeholder-Sprite (farbiges Rechteck oder kostenloses Temp-Sprite)
- [x] Kollision mit `TileMapLayer` testen

### 1.2 Kamera & Weltgrenzen

- [x] `Camera2D` am Spieler, weiches Follow (`position_smoothing`)
- [x] `world/` Szene mit großem Blockout (TileMap: Plattformen, Höhlen)
- [x] `Camera2D` Limits an World Bounds koppeln
- [x] Vertikaler Bereich: min. 3–4 Bildschirmhöhen (Oberfläche → tiefer)

### 1.3 Wasserlinie & Tiefe

- [x] `DepthTracker`: Wasserlinie-Y als Export/Marker in Level
- [x] `depth = max(0, wasserlinie_y - player.global_y)` berechnen
- [x] Signal `depth_changed(depth)` für UI und OxygenManager
- [x] Debug-Label optional: aktuelle Tiefe anzeigen

### 1.4 Sauerstoff-System

- [x] `OxygenManager`: max O₂, aktueller Wert, drain/refill
- [x] Drain nur unter Wasser; an Oberfläche (über Wasserlinie) volle Regeneration
- [x] Formel: `drain_rate = basis_rate * (1.0 + depth * depth_factor)`
- [x] Signal `oxygen_changed(current, max)`
- [x] Bei 0: Signal `oxygen_depleted` → einfacher Respawn an Startposition

### 1.5 HUD

- [x] `res/scenes/ui/hud.tscn` — Sauerstoffbalken (ProgressBar oder TextureProgressBar)
- [x] An `oxygen_changed` anbinden
- [x] Unter 25 %: Modulate rot / leichtes Pulsieren (AnimationPlayer oder Tween)

### 1.6 Interaktion: Luft & Oberfläche

- [x] `Area2D` „Luftblase“: bei Betreten `oxygen_manager.refill(amount)`
- [x] Oberfläche: automatisches volles Auffüllen wenn Spieler-Kopf über Wasserlinie
- [x] Placeholder-Grafik für Luftblase (Kreis + Label)

### 1.7 Parallax- & Tiefen-Test (grob)

- [x] Eine Testszene mit 2–3 `Parallax2D`-Layern (farbige Platzhalter-Bilder)
- [x] Einfacher `depth_color.gdshader` auf CanvasLayer oder Hintergrund (Farbshift nach Tiefe)
- [x] Shader-Parameter an `depth_changed` koppeln

### 1.8 Playtest & Balance (erste Runde)

- [x] 5–10 Minuten Spielsession möglich (ohne Softlock)
- [x] Sauerstoff fühlt sich spannend an (nicht zu schnell/langsam — Notizen festhalten)
- [x] Konstanten in `res://config/oxygen.tres` oder Resource auslagern

---

## Abnahmekriterien

- [x] Spieler kann von Oberfläche abtauchen und wieder hoch
- [x] Sauerstoff sinkt tiefer schneller; Oberfläche und Luftblase füllen auf
- [x] Tod bei 0 % mit Respawn funktioniert
- [x] Kamera folgt vertikal und horizontal
- [x] Parallax + Shader reagieren sichtbar auf Tiefe

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Spieler | `scenes/player/player.tscn` |
| Blockout-Level | `scenes/world/prototype_level.tscn` |
| Autoloads (funktional) | `scripts/autoload/oxygen_manager.gd`, `depth_tracker.gd` |
| HUD | `scenes/ui/hud.tscn` |
| Shader-Test | `assets/shaders/depth_color.gdshader` |

---

## Notizen

- Balance-Werte in `res/config/oxygen.tres` (`base_drain_rate=7.5`, `depth_factor=0.018`)
- Godot lokal öffnen und F5 zum Testen; Export-Preset unter `export_presets.cfg`
