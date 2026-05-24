# Phase 1 — Prototype

**Status:** Entwurf  
**Dauer:** 2–3 Wochen  
**Voraussetzung:** [Phase 0 abgeschlossen](phase-00-foundation.md)  
**Nächste Phase:** [Phase 2 — Vertical Slice](phase-02-vertical-slice.md)

---

## Ziel

**Spielbarer Kernloop** mit Placeholder-Grafik: Schwimmen/Laufen, Kamera, Sauerstoff mit Tiefen-Verbrauch, einfaches HUD, Blockout-Level mit Wasserlinie. Finale Ori-ähnliche Assets noch **nicht** — nur Blockout/Placeholder.

---

## Schritte

### 1.1 Spieler-Bewegung

- [ ] `CharacterBody2D` Szene `res/scenes/player/player.tscn`
- [ ] Input Map: links/rechts, springen, hoch/runter (Schwimmen)
- [ ] Zustände: `Surface` (Land), `Underwater` (Schwimmen, reduzierte Gravity)
- [ ] Placeholder-Sprite (farbiges Rechteck oder kostenloses Temp-Sprite)
- [ ] Kollision mit `TileMapLayer` testen

### 1.2 Kamera & Weltgrenzen

- [ ] `Camera2D` am Spieler, weiches Follow (`position_smoothing`)
- [ ] `world/` Szene mit großem Blockout (TileMap: Plattformen, Höhlen)
- [ ] `Camera2D` Limits an World Bounds koppeln
- [ ] Vertikaler Bereich: min. 3–4 Bildschirmhöhen (Oberfläche → tiefer)

### 1.3 Wasserlinie & Tiefe

- [ ] `DepthTracker`: Wasserlinie-Y als Export/Marker in Level
- [ ] `depth = max(0, wasserlinie_y - player.global_y)` berechnen
- [ ] Signal `depth_changed(depth)` für UI und OxygenManager
- [ ] Debug-Label optional: aktuelle Tiefe anzeigen

### 1.4 Sauerstoff-System

- [ ] `OxygenManager`: max O₂, aktueller Wert, drain/refill
- [ ] Drain nur unter Wasser; an Oberfläche (über Wasserlinie) volle Regeneration
- [ ] Formel: `drain_rate = basis_rate * (1.0 + depth * depth_factor)`
- [ ] Signal `oxygen_changed(current, max)`
- [ ] Bei 0: Signal `oxygen_depleted` → einfacher Respawn an Startposition

### 1.5 HUD

- [ ] `res/scenes/ui/hud.tscn` — Sauerstoffbalken (ProgressBar oder TextureProgressBar)
- [ ] An `oxygen_changed` anbinden
- [ ] Unter 25 %: Modulate rot / leichtes Pulsieren (AnimationPlayer oder Tween)

### 1.6 Interaktion: Luft & Oberfläche

- [ ] `Area2D` „Luftblase“: bei Betreten `oxygen_manager.refill(amount)`
- [ ] Oberfläche: automatisches volles Auffüllen wenn Spieler-Kopf über Wasserlinie
- [ ] Placeholder-Grafik für Luftblase (Kreis + Label)

### 1.7 Parallax- & Tiefen-Test (grob)

- [ ] Eine Testszene mit 2–3 `Parallax2D`-Layern (farbige Platzhalter-Bilder)
- [ ] Einfacher `depth_color.gdshader` auf CanvasLayer oder Hintergrund (Farbshift nach Tiefe)
- [ ] Shader-Parameter an `depth_changed` koppeln

### 1.8 Playtest & Balance (erste Runde)

- [ ] 5–10 Minuten Spielsession möglich (ohne Softlock)
- [ ] Sauerstoff fühlt sich spannend an (nicht zu schnell/langsam — Notizen festhalten)
- [ ] Konstanten in `res://config/oxygen.tres` oder Resource auslagern

---

## Abnahmekriterien

- [ ] Spieler kann von Oberfläche abtauchen und wieder hoch
- [ ] Sauerstoff sinkt tiefer schneller; Oberfläche und Luftblase füllen auf
- [ ] Tod bei 0 % mit Respawn funktioniert
- [ ] Kamera folgt vertikal und horizontal
- [ ] Parallax + Shader reagieren sichtbar auf Tiefe

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Spieler | `res/scenes/player/player.tscn` |
| Blockout-Level | `res/scenes/world/prototype_level.tscn` |
| Autoloads (funktional) | `oxygen_manager.gd`, `depth_tracker.gd` |
| HUD | `res/scenes/ui/hud.tscn` |
| Shader-Test | `res/assets/shaders/depth_color.gdshader` |

---

## Notizen

<!-- Balance-Werte, Bugs, Ideen -->
