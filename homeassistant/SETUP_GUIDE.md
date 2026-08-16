# Smart Home Improvements — Setup Guide

> **Historischer Hinweis (3. August 2026):** Dieses Dokument beschreibt einen
> früheren Importvorschlag und ist kein aktueller Ausführungsauftrag. Die darin
> genannten Dashboard- und Automations-YAMLs enthalten ungeprüfte oder
> historische Entity-IDs und dürfen nicht unverändert eingespielt werden. Für
> Dashboards gelten [DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md) und der frische
> Live-Abgleich; der aktuelle Betriebsstand steht in
> [READINESS.md](READINESS.md). Im Designauftrag wurde keiner der folgenden
> Schritte ausgeführt.

## Was wurde erstellt

### Dashboards
| Datei | Inhalt |
|---|---|
| `dashboards/familie-dashboard.yaml` | Haupt-Dashboard für alle |

### Automationen (neue + überarbeitete)
| Datei | Automationen |
|---|---|
| `automations/velux-klima.yaml` | VELUX CO₂-Lüftung, Regen-Schutz, Sonnenauf/-untergang |
| `automations/hausgeraete-benachrichtigungen.yaml` | Waschmaschine/Trockner/Spülmaschine fertig |
| `automations/energie-solar.yaml` | Solar-Tipps, Batterie-Management |
| `automations/garten-outdoor.yaml` | Frostschutz Pumpe, Mähroboter, Außenlicht |
| `automations/routinen.yaml` | Morgen/Abend-Routinen, Gute Nacht, Kinder-Schlaf |

---

## Setup-Schritte (Priorität 1-3)

### Schritt 1: Familie Dashboard hinzufügen ⭐⭐⭐
Das wichtigste zuerst — die neue übersichtliche Oberfläche für Kerstin.

1. HA → **Einstellungen** → **Dashboards** → **+ Dashboard hinzufügen**
2. Name: `Familie`, Icon: `mdi:home-heart`, URL: `familie`
3. Dashboard öffnen → **3-Punkte-Menü** → **Dashboard bearbeiten**
4. **3-Punkte-Menü** → **Rohe Konfiguration bearbeiten**
5. Inhalt aus `dashboards/familie-dashboard.yaml` einfügen
6. **Speichern**

**Wichtig:** Prüfe nach dem Speichern ob alle Entity-IDs korrekt sind.  
Bei Fehlern: HA Developer Tools → States → Entity-Namen nachschlagen.

### Schritt 2: Automationen importieren ⭐⭐⭐
**Option A — Über die UI (empfohlen):**
1. HA → **Einstellungen** → **Automationen & Szenen**
2. **+ Automation erstellen** → **Als YAML bearbeiten**
3. Jeden Automations-Block einzeln einfügen

**Option B — Datei-basiert:**
In `/config/configuration.yaml` eintragen:
```yaml
automation: !include_dir_merge_list automations/
```
Dann die YAML-Dateien nach `/config/automations/` kopieren.

### Schritt 3: Entity-IDs anpassen ⭐⭐
Folgende IDs **müssen** geprüft/angepasst werden:

#### Energiemessung (Waschmaschine etc.)
Falls deine Shelly-Plugs Leistungsmessung haben:
```
sensor.waschmaschine_power    → Developer Tools → States → "waschmaschine" suchen
sensor.trockner_power         → idem
sensor.spulmaschine_power     → idem
```

#### EVCC (Solar/Batterie)
```
sensor.evcc_pv_power          → Developer Tools → States → "evcc" suchen
sensor.evcc_battery_soc       → idem
sensor.evcc_grid_power        → idem
```

#### Weather Entity
```
weather.forecast_home         → möglicherweise weather.home oder anderer Name
```

---

## Empfohlene Verbesserungen (optional)

### 📱 HA Companion App auf Handys
- Ermöglicht **Push-Benachrichtigungen** (Wäsche fertig, Frost-Warnung)
- Ermöglicht **Personen-Tracking** (Heizung auto eco wenn alle weg)
- App: "Home Assistant" im App Store / Play Store

### 🔧 HACS installieren (Community Store)
Ermöglicht zusätzliche Karten und Integrationen:
- **Mushroom Cards** — modernere, schönere UI-Karten
- **Mini Graph Card** — schöne Temperatur-Historien
- **Lovelace Swipe Navigation** — Wischwechsel zwischen Views (mobile!)

### 📊 Energie-Integration
Falls nicht aktiv: HA → **Einstellungen** → **Energie**
- Solaranlage als Produktionsquelle hinzufügen  
- Großgeräte als Verbraucher hinzufügen

### 🌡️ Sensoren reparieren
Aktuell `unavailable` — Batterie/Konnektivität prüfen:
- `Indoor Temperatur/CO₂/Luftfeuchtigkeit` (Kinderzimmer)
- `shellyht-799C45` (Schlafzimmer Shelly HT)
- `shellyflood-F2AACD` (Küche Flood-Sensor)  
- `Indoor Outdoor Temperatur/Luftfeuchtigkeit` (Outdoor)
- `Florian Bett` Licht
- `computer` (Wohnzimmer)

---

## Verbesserungsvorschläge für Kerstin

### Was sie am meisten erleichtern würde:
1. **Wäsche-Benachrichtigung** auf ihr Handy → Sie weiß sofort wann umhängen
2. **Familie Dashboard als Standard** → Alles auf einen Blick
3. **"Alles aus" Button** → Ein Tap und alle Lichter aus
4. **Einkaufsliste** im Dashboard → Direkt mit Siri/Google hinzufügen

### Dashboard-Tipps für Mobile:
- Als Webapp auf Homescreen hinzufügen (Safari/Chrome → Teilen → Zum Homescreen)
- Familie Dashboard als Standard-Dashboard setzen:
  HA → Profil → Standard-Dashboard → `familie` auswählen
