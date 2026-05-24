# Phase 4 — Polish

**Status:** Entwurf  
**Dauer:** 3–5 Wochen  
**Voraussetzung:** [Phase 3 inhaltlich spielbar](phase-03-world-expansion.md)  
**Nächste Phase:** [Phase 5 — Steam & Release](phase-05-steam-release.md)

---

## Ziel

Vom **spielbaren MVP** zum **fertig wirkenden Indie-Titel**: Game Feel, VFX, Audio-Mix, Menüs, Balancing, Barrierefreiheit-Basics, Performance, Bugfixing.

---

## Schritte

### 4.1 Game Feel

- [ ] Coyote Time + Jump Buffer am Land
- [ ] Schwimm-Beschleunigung/Verzögerung feinjustieren
- [ ] Landung/Wasser-Eintritt: Partikel + kurzer Sound
- [ ] Hitstop oder kurze Pause bei Schaden (falls Gegner)

### 4.2 VFX & Partikel

- [ ] Blasen-Trails, Caustics, Staub in Höhlen
- [ ] O₂-Warnung: Rand-Vignette + Herzschlag-SFX
- [ ] Tod: Blasen aufsteigen, Screen Fade

### 4.3 Audio-Mix

- [ ] Master/Music/SFX-Bus mit Normalisierung
- [ ] Dynamik: Musik leiser bei O₂-Warnung
- [ ] Fehlende SFX aus Phase 2/3 nachziehen

### 4.4 UI / UX

- [ ] Hauptmenü: Neu starten, Fortsetzen, Optionen, Beenden
- [ ] Pause-Menü
- [ ] Optionen: Lautstärke, Vollbild, Auflösung
- [ ] Titel-Screen im painterly/Ori-Stil

### 4.5 Balancing

- [ ] Sauerstoff: Werte aus `oxygen.tres` über alle Zonen playtesten
- [ ] Luftblasen-Platzierung: keine unfair Dead Ends
- [ ] Schwierigkeitskurve dokumentieren

### 4.6 Barrierefreiheit (Basis)

- [ ] Remappable Keys
- [ ] Optional: reduzierte Bildschirm-Shake
- [ ] Untertitel für wichtige Audio-Hinweise (falls Story-SFX)

### 4.7 Performance & Stabilität

- [ ] Profiler-Lauf in tiefster Zone
- [ ] Memory Leaks prüfen (Szenenwechsel)
- [ ] Export-Build 30+ Min ohne Crash

### 4.8 QA & Bugfix

- [ ] Bug-Liste (GitHub Issues) priorisieren
- [ ] Alle P0/P1 schließen
- [ ] Bekannte P2 dokumentieren

### 4.9 Lokalisierung (optional)

- [ ] CSV/PO für DE + EN vorbereiten
- [ ] UI-Strings extrahieren

---

## Abnahmekriterien

- [ ] Menü-Flow komplett (Start → Spiel → Pause → Quit)
- [ ] Keine bekannten P0-Bugs
- [ ] 60 FPS auf Ziel-Hardware
- [ ] Externe Tester: „fühlt sich fertig an“ für einen EA-Slice

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Menüs | `res/scenes/ui/main_menu.tscn` etc. |
| Config | `res/config/oxygen.tres` (balanced) |
| Issue-Liste | GitHub / `docs/qa/known-issues.md` |

---

## Notizen
