# Phase 5 — Steam & Release

**Status:** Entwurf  
**Dauer:** 2–4 Wochen  
**Voraussetzung:** [Phase 4 abgeschlossen](phase-04-polish.md)  
**Nächste Phase:** — (Live-Betrieb / Updates)

---

## Ziel

**Windows-Build** auf Steam veröffentlichungsreif: GodotSteam, Achievements, Depot-Upload, Store Page, Playtest, Launch (oder Early Access).

---

## Schritte

### 5.1 Steamworks-Vorbereitung

- [ ] Steamworks-Account, App anlegen (App-ID)
- [ ] Steamworks SDK / GodotSteam-Version festlegen (kompatibel mit Godot 4.x)
- [ ] `steam_appid.txt` nur für lokale Tests (nicht committen wenn sensibel)

### 5.2 GodotSteam-Integration

- [ ] GDExtension einbinden, Build testen
- [ ] Steam-Init beim Start (`Steam.steamInit()` o. ä.)
- [ ] Fallback wenn Steam nicht läuft (Dev-Modus ohne Crash)

### 5.3 Achievements & Stats

- [ ] Liste definieren (z. B. „100 m Tiefe“, „Erstes Wrack“, „Vollständiger Run“)
- [ ] Im Spiel auslösen und in Steam setzen
- [ ] Optional: Leaderboard vorbereiten (Tiefster Run — später)

### 5.4 Build-Pipeline

- [ ] Export-Preset Windows x86_64 finalisieren
- [ ] CI (GitHub Actions): Tag → Build → Artefakt
- [ ] Depot-Struktur: Spiel + ggf. separater Depot-Branch für Playtest

### 5.5 Steam Upload

- [ ] SteamPipe / `steamcmd` Upload testen
- [ ] Default Branch: `playtest` für Closed Beta
- [ ] 5–10 Tester einladen, Feedback sammeln

### 5.6 Store Page

- [ ] Capsule Art (460×215, 116×65, Header)
- [ ] Trailer (30–60 s Gameplay aus Slice)
- [ ] Beschreibung DE/EN, Tags (Platformer, Underwater, …)
- [ ] Systemanforderungen

### 5.7 Rechtliches & Compliance

- [ ] Impressum / Datenschutz falls nötig
- [ ] Content Survey ausfüllen
- [ ] Build ohne Debug-Overlays

### 5.8 Launch / Early Access

- [ ] Release-Datum festlegen
- [ ] Day-1 Patch Branch vorbereiten
- [ ] Post-Launch: Hotfix-Prozess dokumentieren

### 5.9 Nach Launch (laufend)

- [ ] Crash-Reports / Feedback kanalisieren
- [ ] Roadmap für Content-Updates (neue Zonen) in [INDEX](../INDEX.md) Phase 3+ erweitern

---

## Abnahmekriterien

- [ ] Spiel startet über Steam Client mit Overlay
- [ ] Achievements freischaltbar
- [ ] Playtest-Branch stabil
- [ ] Store Page „Coming Soon“ oder live
- [ ] Windows-Build auf Referenz-Maschine ohne Godot installiert spielbar

---

## Deliverables

| Artefakt | Pfad |
|----------|------|
| Export | `export/windows/` (gitignored) |
| CI | `.github/workflows/build.yml` |
| Steam-Doku | `docs/release/steam.md` |

---

## Notizen
