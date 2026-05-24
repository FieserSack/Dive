# Phase 2 — Vertical Slice

**Status:** Entwurf  
**Dauer:** 3–5 Wochen  
**Voraussetzung:** [Phase 1 abgeschlossen](phase-01-prototype.md)  
**Nächste Phase:** [Phase 3 — World Expansion](phase-03-world-expansion.md)

---

## Ziel

**Ein** zusammenhängender Spielabschnitt (Oberfläche → erste Tiefenzone) in **finaler Ori-ähnlicher Ästhetik** (painterly, Licht, Parallax): Art, Animation, Sound, Checkpoint, spielbar 10–15 Minuten. Qualitätsmaßstab für den Rest des Spiels.

---

## Schritte

### 2.1 Art Direction (fixieren, Referenz Ori)

- [ ] Moodboard: Ori-Screenshots + eigene Unterwasser-Palette (Oberfläche vs. Tiefezone 1)
- [ ] Style Guide: weiche Kanten, keine harten Outlines; Lichtquellen pro Szene markieren
- [ ] Dokument: `docs/art/style-guide.md` (Pinsel, Glow-Farben, Parallax-Layer-Regeln)

### 2.2 Spieler-Sprite (painterly)

- [ ] Idle, Laufen, Schwimmen, Tod (Sprite-Sheet oder Spine)
- [ ] Blasen-Partikel am Mund bei O₂-Verbrauch
- [ ] `AnimationPlayer` oder `AnimatedSprite2D` States an Player-FSM koppeln

### 2.3 Hintergrund & Parallax (Zone 1)

- [ ] 4–6 Parallax-Layer zeichnen/exportieren (Krita/Photoshop)
- [ ] `Parallax2D`-Szenen: scroll_offset / motion_scale pro Layer
- [ ] Animierte Props: min. 3 Loops (z. B. Fisch, Alge, Oberflächen-Licht)
- [ ] Vordergrund-Deko mit leichter Kollision wo sinnvoll

### 2.4 Level-Design: Slice-Map

- [ ] Eine `.tscn` `res/scenes/world/vertical_slice_zone1.tscn`
- [ ] Oberfläche: Einstieg, Tutorial ohne Text (Wege, Licht)
- [ ] Erster Abstieg: Engstelle → Höhle → Luftblase → Checkpoint
- [ ] Horizontale Abzweigung (kurz) als Teaser für Phase 3
- [ ] TileMap-Kollision final für diesen Abschnitt

### 2.5 Checkpoint & Respawn

- [ ] Checkpoint-`Area2D`: speichert Position + O₂ optional 50 %
- [ ] Bei Tod: Respawn am letzten Checkpoint (nicht nur Start)
- [ ] Visuelles Feedback (Flagge, leuchtende Blase)

### 2.6 Audio (Slice-Scope)

- [ ] Musik: 2 Stems oder Tracks (Oberfläche / Unterwasser)
- [ ] Crossfade oder Layer nach Tiefe
- [ ] SFX: Schwimmen, Blasen, O₂-Warnung, Checkpoint, Tod
- [ ] `AudioStreamPlayer` + Bus-Lautstärke (Music/SFX)

### 2.7 Shader, Licht & Atmosphäre (Ori-Kern)

- [ ] `Light2D` in Szene: Oberflächen-Sonnenstrahl, biolumineszente Punkte in Tiefe
- [ ] `WorldEnvironment` Glow aktivieren und abstimmen
- [ ] `depth_color.gdshader` verfeinern (Sättigung, Vignette, Farbverlauf)
- [ ] Caustics-Animation oben (leichtes Shader-Offset oder animierte Overlay-Textur)
- [ ] O₂ < 25 %: Post-Process oder Screen-Overlay

### 2.8 UI & Feel

- [ ] HUD dezent, painterly (kein harter Comic-Rahmen; lesbar auf hellem/dunklem Grund)
- [ ] Screen-Shake bei tieferem Druck (ab Tiefe-Schwelle)
- [ ] Kurze Kamera-Zoom beim Checkpoint

### 2.9 Playtest & Iteration

- [ ] 3–5 externe Tester (oder selbst nach 24 h Pause)
- [ ] Feedback-Liste; Top-3 Fixes umsetzen
- [ ] Slice als `main.tscn` oder eigenes Menü „Spielen“ startbar

---

## Abnahmekriterien

- [ ] 10–15 Min spielbarer Flow ohne Placeholder-Grafik im Slice
- [ ] Ori-ähnlicher Stil konsistent (weiche Grafik, Licht, Parallax, Partikel)
- [ ] Checkpoint + Respawn zuverlässig
- [ ] Audio unterstützt Stimmung Oberfläche vs. Tiefe
- [ ] Slice dient als Referenz für Phase 3

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Style Guide | `docs/art/style-guide.md` (optional) |
| Slice-Level | `res/scenes/world/vertical_slice_zone1.tscn` |
| Painterly-Assets | `res/assets/sprites/` (LFS) |
| Audio | `res/assets/audio/` |

---

## Notizen
