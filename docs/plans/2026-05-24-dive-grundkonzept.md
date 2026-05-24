# Dive — Grundkonzept & Tech-Stack

**Status:** Genehmigt  
**Datum:** 2026-05-24  
**Plattform:** PC (Windows), Steam  
**Grafik:** Ori-ähnlich — handgemalt/painterly, atmosphärisch, bunt, lebendige Parallax-Welt

---

## Ziel

Single-Player-2D-Platformer: Vom **Oberflächen-Start** taucht der Spieler immer **tiefer** in eine Unterwasserwelt. Scrollen **vertikal und horizontal**. Eine Ressource: **Sauerstoff**.

---

## Kernloop

1. An der Oberfläche starten (Sauerstoff voll).
2. Erkunden (horizontal + vertikal nach unten).
3. Sauerstoff sinkt — tiefer = höherer Verbrauch.
4. Luftblasen, Oberfläche und seltene Pflanzen füllen auf.
5. Bei 0 % Sauerstoff: Tod → Checkpoint oder Oberfläche.

---

## Tech-Stack

| Bereich | Wahl |
|---------|------|
| Engine | Godot 4.x |
| Sprache | GDScript |
| Versionierung | Git + Git LFS (Assets) |
| Grafik | Hand-painted PNG/WebP, Parallax2D, Light2D, GPUParticles2D, Glow/Bloom; optional Spine 2D |
| Level | TileMapLayer (Kollision) + mehrstufige Parallax-Hintergründe (kein Monolith-Bild) |
| Beleuchtung | `Light2D` + `CanvasModulate` + `WorldEnvironment` (Glow, Color Grading) |
| Audio | Godot Audio (FMOD optional später) |
| Steam | GodotSteam (ab Phase 5) |
| Zeichen-Tools | Krita / Photoshop (weiche Pinsel, Ebenen pro Parallax-Layer) |

---

## Sauerstoff-Regeln

| Regel | Details |
|-------|---------|
| Anzeige | HUD-Balken + Blasen-Partikel |
| Verbrauch | `basis * (1 + tiefe * faktor)` unter Wasser |
| Auffüllen | Oberfläche, Luftblasen-Kammern, Sauerstoff-Pflanzen |
| Warnung | < 25 %: Pulsieren, gedämpfte Musik |
| Tod | 0 % → Animation → Respawn |

**Tiefe:** `depth = max(0, wasserlinie_y - player.global_position.y)`

---

## Visueller Stil (Referenz: *Ori and the Blind Forest*)

**Zielbild:** Weiche, handgemalte 2D-Grafik mit starker Tiefe — leuchtende Oberfläche, mystische dunkle Tiefen, viel Bewegung in der Umgebung. Kein harter Comic-Outline-Stil.

| Ori-Merkmal | Umsetzung in Godot 4 |
|-------------|----------------------|
| Mehrstufige Parallax-Tiefe | `Parallax2D` (4–8 Layer, unterschiedliche `scroll_scale`) |
| Atmosphärisches Licht | `Light2D` (Point/Freeform), `CanvasModulate`, optional animierte Lichtkegel |
| Leuchten / Bloom | `WorldEnvironment` → Glow (HDR oder fake Glow per Shader) |
| Partikel (Blätter, Funken, Blasen) | `GPUParticles2D` / `CPUParticles2D` |
| Tiefen-Stimmung | `depth_color.gdshader` + Musik-Stems nach Tiefe |
| Flüssige Charakteranimation | Spine 2D oder hochframerate Sprite-Sheets + `AnimationPlayer` |
| Große zusammenhängende Welt | Große Szenen + Zone-Gates (siehe Phase 3) |

**Tech-Stack bleibt gültig** — Ori wurde in Unity gebaut; Godot 4 bietet für 2D-Atmosphäre vergleichbare Bausteine. Der Unterschied liegt vor allem im **Art-Budget und Shader-Feinschliff**, nicht in der Engine.

**Realistische Erwartung:** Ori-Niveau in *Qualität* erfordert langfristige Asset-Produktion und dedizierte Shader/Lighting-Arbeit (Phase 2 + 4). Für den Prototype (Phase 1) reichen Platzhalter; der Ori-Look entsteht ab dem Vertical Slice.

### Unterwasser-spezifisch (Dive vs. Ori-Wald)

- Oben: god-rays, helle Caustics, warme Farben (Oberfläche)
- Mitte: Türkis, schwebende Partikel, biolumineszente Akzente
- Unten: gedämpft, violett/blau, starke Vignette, weniger Sättigung

---

## Architektur (Godot)

```
res://
  scenes/player/     scenes/world/     scenes/ui/
  scripts/autoload/  scripts/player/
  assets/sprites/    assets/audio/     assets/shaders/
  config/
```

**Autoloads:** `OxygenManager`, `DepthTracker`, `GameState`

---

## Phasen-Roadmap

Siehe [INDEX.md](INDEX.md) für alle Implementationspläne.

---

## Offene Punkte (später klären)

- Exakte Sauerstoff-Balance (Playtesting Phase 1–2)
- Anzahl Tiefenzonen und Biome-Namen
- Checkpoint-Regeln (nur Luftblasen vs. feste Stationen)
