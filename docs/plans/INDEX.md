# Dive — Plan-Index

**Projekt:** 2D-Tauch-Platformer (Godot 4, PC/Steam, Ori-ähnlicher painterly-Stil)  
**Stand:** 2026-05-24  
**Übersicht:** [Tech-Stack & Grundkonzept](2026-05-24-dive-grundkonzept.md)

---

## Phasenübersicht

| Phase | Name | Ziel (Kurz) | Dauer (Richtwert) | Status |
|-------|------|-------------|-------------------|--------|
| [0](phases/phase-00-foundation.md) | Foundation | Repo, Godot-Projekt, Konventionen | 3–5 Tage | Umgesetzt |
| [1](phases/phase-01-prototype.md) | Prototype | Spielbarer Kernloop (Bewegung, Sauerstoff, Tiefe) | 2–3 Wochen | Umgesetzt |
| [2](phases/phase-02-vertical-slice.md) | Vertical Slice | Ein biomischer Abschnitt in Final-Ästhetik | 3–5 Wochen | Entwurf |
| [3](phases/phase-03-world-expansion.md) | World Expansion | Verbundene Welt, Zonen, Metroidvania-light | 6–10 Wochen | Entwurf |
| [4](phases/phase-04-polish.md) | Polish | Game Feel, Audio, Shader, Performance | 3–5 Wochen | Entwurf |
| [5](phases/phase-05-steam-release.md) | Steam & Release | GodotSteam, Builds, Store, Playtest | 2–4 Wochen | Entwurf |

**Gesamt (Richtwert):** ca. 4–7 Monate (abhängig von Teamgröße und Asset-Produktion)

---

## Abhängigkeiten

```mermaid
flowchart LR
  P0[Phase_0_Foundation]
  P1[Phase_1_Prototype]
  P2[Phase_2_Vertical_Slice]
  P3[Phase_3_World_Expansion]
  P4[Phase_4_Polish]
  P5[Phase_5_Steam_Release]
  P0 --> P1 --> P2 --> P3 --> P4 --> P5
```

- Jede Phase baut auf der **Abnahme** der vorherigen auf (siehe „Abnahmekriterien“ in den Phasenplänen).
- Phase 4 (Polish) kann **teilweise parallel** zu Phase 3 laufen (z. B. Shader an einer Zone testen), aber Release-Qualität erst nach Phase 3.

---

## Dokumente

| Dokument | Inhalt |
|----------|--------|
| [2026-05-24-dive-grundkonzept.md](2026-05-24-dive-grundkonzept.md) | Vision, Kernloop, Sauerstoff, Tech-Stack |
| [phases/phase-00-foundation.md](phases/phase-00-foundation.md) | Implementationsplan Phase 0 |
| [phases/phase-01-prototype.md](phases/phase-01-prototype.md) | Implementationsplan Phase 1 |
| [phases/phase-02-vertical-slice.md](phases/phase-02-vertical-slice.md) | Implementationsplan Phase 2 |
| [phases/phase-03-world-expansion.md](phases/phase-03-world-expansion.md) | Implementationsplan Phase 3 |
| [phases/phase-04-polish.md](phases/phase-04-polish.md) | Implementationsplan Phase 4 |
| [phases/phase-05-steam-release.md](phases/phase-05-steam-release.md) | Implementationsplan Phase 5 |

---

## Arbeitsweise

1. Aktuelle Phase in `phases/phase-XX-*.md` öffnen.
2. Schritte **der Reihe nach** abarbeiten; erledigte Checkboxen `[x]` setzen.
3. Bei Abweichungen: kurze Notiz im Phasenplan + ggf. Grundkonzept aktualisieren.
4. Phase abschließen → Status in dieser Tabelle auf `Genehmigt` / `Umgesetzt` setzen.

---

## Aktueller Fokus

**→ [Phase 2: Vertical Slice](phases/phase-02-vertical-slice.md)**
