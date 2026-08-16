# Apps, Integrationen und Frontend-Erweiterungen

Stand: 3. August 2026

## 1. Leitlinie

Erweiterungen sollen Home Assistant aufwerten, nicht unbeherrschbar machen. Jede neue Komponente benötigt einen klaren Nutzen, einen Updateweg, eine dokumentierte Abhängigkeit und eine Rückfalloption.

Home Assistant bezeichnet Add-ons inzwischen als **Apps**. HACS-Komponenten sind davon zu unterscheiden: Sie sind Community-Erweiterungen für Integrationen, Dashboards, Themes oder weitere Kategorien und werden nicht durch Home Assistant Core gewartet.

## 2. Vorhandene Betriebsbasis

Laut Audit laufen aktuell:

- Studio Code;
- Zigbee2MQTT;
- Mosquitto;
- Home-Assistant-Matter-Hub.

Matterbridge ist aktuell, aber gestoppt. Vor Aktivierung oder Entfernung wird geklärt, ob es noch einen eigenen Zweck neben dem Matter Hub erfüllt. Eine Terminal-/SSH-App ist derzeit nicht installiert.

### Empfohlene Prüfung

- automatisierte Home-Assistant-Backups auf ein Speicherziel außerhalb der VM sicherstellen;
- Advanced SSH & Web Terminal für kontrollierte Wartung prüfen;
- Samba nur bei tatsächlichem Bedarf an Dateifreigaben einsetzen;
- Zigbee2MQTT und Mosquitto als vorhandenen gemeinsamen Stack dokumentieren;
- Matter Hub und Matterbridge auf Überschneidung, Verbraucher und Rückfallweg prüfen;
- zusätzliche Datenbanken oder Automations-Runtimes erst bei einem belegten Anwendungsfall einführen.

## 3. Kuratierter Frontend-Stack

| Komponente | Rolle | Empfehlung | Rückfalloption |
|---|---|---|---|
| Native Sections/Tile Cards | responsives Fundament | verbindlicher Standard | nicht erforderlich |
| HACS | Verwaltung von Community-Komponenten | erforderlich, sobald Custom UI eingesetzt wird | native Oberfläche |
| Mushroom | konsistente Kartenfamilie | einzige primäre Custom-Familie | native Tile Cards |
| Power Flow Card Plus | aktueller Energiefluss | einzige vorgesehene Energie-Fachkarte | native Energie-/Statistikkarten |
| Browser Mod | Tablet, Pop-ups, Browser-Navigation | nicht im MVP; erst bei realem Wandtablet bewerten | reguläre Subviews/Dialogs |
| Auto-Entities | dynamische Warn- und Diagnoselisten | nicht im MVP; eigenes Readiness-Paket | manuell gepflegte Conditional Cards |
| Card Mod | Theme- und Detailanpassungen | nicht im MVP; eigenes Readiness-Paket | Standard-Theme |
| Bubble Card | alternative Raum-/Pop-up-UX | keine Zielrolle; nur belegter Gegenprototyp | Mushroom/native Karten |
| ApexCharts Card | anspruchsvolle PV-/Energiecharts | nur bei echtem Analysebedarf | native Statistik-/Energiekarten |
| Button Card | individuelle Sonderfälle | nicht als Basis | native Tile/Mushroom |

### Designentscheidung

Native Sections, Headings und Tiles bilden die Bedienbasis. Mushroom ist die
einzige primäre Custom-Kartenfamilie und wird auf Navigation, Szenen und
zusammengesetzten Status begrenzt. Power Flow Card Plus ist als spezialisierte
Energievisualisierung zulässig und bildet keine zweite allgemeine
Bedienfamilie. Bubble Card wird nicht parallel eingeführt; ein Gegenprototyp
ist erst bei einem konkreten Nachteil in der realen Pixel-Abnahme gerechtfertigt.
Die vollständige Vorgabe steht in
[DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md).

## 4. Erweiterungen mit möglichem hohem WAF

Die folgenden Kandidaten werden nur eingeführt, wenn Gerätebestand und Alltagsszenarien passen:

- adaptive Beleuchtung für Helligkeit und Farbtemperatur über den Tagesverlauf;
- Browser Mod beziehungsweise eine geeignete Kiosk-Lösung für ein Wandtablet;
- Fully Kiosk Browser Integration, falls ein kompatibles Android-Wandtablet eingesetzt wird;
- Music Assistant für ein konsistentes Multiroom-Erlebnis;
- Alarmo oder eine native Alarmarchitektur, falls eine Alarmfunktion gewünscht ist;
- Kalender-/Abfallintegration für zuverlässige Haushaltstermine;
- Auto-Entities für Batterien, Offline-Geräte und offene Zustände;
- ApexCharts Card für zusätzliche PV-/Speicheranalyse, wenn das native Energy Dashboard nicht genügt.

Eine Erweiterung wird nicht allein wegen guter Screenshots eingeführt. Entscheidend sind Bediengewinn, Aktualität, Aktivität des Projekts, Updateverträglichkeit und ein vertretbarer Rückbau.

## 5. Was bewusst nicht zur Basis gehört

- mehrere konkurrierende Kartenfamilien auf derselben Familienoberfläche;
- ein aufwendiger Grundriss als einzige Bedienmöglichkeit;
- CSS-Kopien in vielen Einzelkarten;
- Node-RED, AppDaemon, InfluxDB oder Grafana ohne konkreten Mehrwert;
- Custom Repositories ohne aktiven Wartungsweg;
- sicherheitskritische Funktionen, die ausschließlich von Custom Pop-ups oder einem Wandtablet abhängen;
- zusätzliche Zigbee- oder Matter-Stacks ohne geklärte Abgrenzung zum vorhandenen System.

## 6. Erweiterungsregister

Für jede produktive Erweiterung wird folgender Eintrag gepflegt:

| Komponente | Typ | Zweck | Quelle | Version am 3. August 2026 | Updateweg | Kritikalität | Rückfalloption | Prüftermin |
|---|---|---|---|---|---|---|---|---|
| Mushroom | HACS Dashboard | Navigation und zusammengesetzter Familienstatus | `piitaya/lovelace-mushroom` | 5.2.2 | HACS | mittel | native Tiles und Shortcuts | nach HA-/HACS-Update |
| Power Flow Card Plus | HACS Dashboard | verständlicher aktueller Energiefluss | `flixlix/power-flow-card-plus` | 0.3.7 | HACS | niedrig | native Energie-/Statistikkarten | nach HA-/HACS-Update |
| Energy Sankey Card | HACS Dashboard | optionale Energieflussanalyse | `davet2001/energy-sankey` | 1.0.4 | HACS | niedrig | Power Flow oder native Karten | vor produktiver Nutzung |
| Helios | HACS Dashboard | optionale 2,5-D-Energieansicht | `ReikanYsora/Helios` | 2026.8.2 | HACS | niedrig | Power Flow oder native Karten | vor produktiver Nutzung |
| Weather Chart Card | HACS Dashboard | optionale Wetteranalyse | `mlamberts78/weather-chart-card` | 2.4.11 | HACS | niedrig | native Wetterfeatures | vor produktiver Nutzung |

Die fünf Komponenten waren bei der Live-Abfrage am 3. August 2026 installiert
und ohne angebotenes Update. Das ist eine datierte Momentaufnahme, keine
Garantie für einen späteren Laufzeitzustand. Card Mod, Auto-Entities und Bubble
Card sind derzeit nicht als Dashboard-Resource registriert.

Vor größeren Home-Assistant-Updates werden insbesondere Frontend-Erweiterungen auf Kompatibilität geprüft. Nach dem Update folgen Konfigurationsprüfung, Browser-Reload und ein Kurztest auf allen Zielgeräten.

## 7. Referenzen

- Home Assistant Sections: <https://www.home-assistant.io/dashboards/sections/>
- Home Assistant Dashboard Views: <https://www.home-assistant.io/dashboards/views/>
- Home Assistant OS Apps und Backups: <https://www.home-assistant.io/common-tasks/os/>
- HACS Dashboard-Komponenten: <https://www.hacs.xyz/docs/use/repositories/type/dashboard/>
- Mushroom: <https://github.com/piitaya/lovelace-mushroom>
- Power Flow Card Plus: <https://github.com/flixlix/power-flow-card-plus>
- Browser Mod: <https://github.com/thomasloven/hass-browser_mod>
- Auto-Entities: <https://github.com/thomasloven/lovelace-auto-entities>
- Bubble Card: <https://github.com/Clooos/Bubble-Card>
