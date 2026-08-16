# Projektübergabe

Stand: 13. August 2026

Dieses Dokument ist der Einstiegspunkt, wenn das Projekt in einen neuen Codex-Task, auf einen anderen Rechner oder an eine andere Person übergeben wird. Historische Messwerte stehen in `AUDIT.md`; der aktuelle Arbeitsauftrag steht in `PLAN.md`.

## Projekt und Zugänge

| Zweck | Wert |
|---|---|
| Quelle | Dieses Monorepo, Unterprojekt `homeassistant/` |
| Home Assistant | `http://192.168.20.2:8123/` |
| Proxmox-Zugang | SSH-Alias `proxmox`, Hostname `server` |
| Home-Assistant-VM | QEMU-VM 100, Name `haos11.3` |

Home Assistant ist nicht direkt per SSH auf Port 22 oder 22222 erreichbar. Für Diagnosearbeiten führt der Weg über `ssh proxmox` und von dort über die VM beziehungsweise den QEMU Guest Agent. Zugangsdaten, Tokens und Secret-Werte gehören nicht in dieses Repository.

HA-MCP 7.13.0 war installiert und seine früheren Reparaturhinweise wurden behoben. Der Connector stand in einer späteren Codex-Sitzung nicht als Werkzeug zur Verfügung, obwohl die Home-Assistant-Konfigurationseinträge `ha_mcp_tools` und `mcp_server` vorhanden waren. Das ist bei einem neuen Task zuerst als Connector-/Sitzungsproblem zu prüfen und nicht automatisch als Ausfall von Home Assistant zu werten.

### MCP-Nachprüfung am 2. August 2026

- Der offizielle Home-Assistant-Endpunkt unter `/api/mcp` erreichte Home
  Assistant und erhielt ohne Token erwartungsgemäß HTTP 401. Mit dem am
  2. August bereitgestellten Long-Lived Access Token antworteten die REST-API
  und ein standardisierter MCP-Initialisierungshandshake jeweils mit HTTP 200;
  der MCP-Server meldete Version 1.26.0 und MCP `2025-06-18`.
- Zusätzlich wurden die beiden bereitgestellten Zugangswege des Community-
  Servers `ha-mcp` geprüft. Der direkte lokale Zugang auf Port 9584 absolvierte
  einen standardisierten MCP-Initialisierungshandshake erfolgreich mit HTTP 200,
  MCP-Version `2025-06-18` und Serverversion 8.0.0. Er kündigte Tools,
  Ressourcen und Prompts an.
- Der alternative Webhook-Zugang antwortete im lokalen Test mit HTTP 401. Für
  den lokalen Codex-Client wird deshalb der erfolgreiche direkte Zugang
  verwendet. Gemäß Serverdokumentation wird pro Client nur ein Zugangsweg
  konfiguriert.
- Beide Zugangswege enthalten geheime Pfadbestandteile. Sie werden weder in
  diesem Repository dokumentiert noch in versionierte Konfiguration übernommen.
- Der Long-Lived Access Token ist außerhalb des Repositories als Windows-
  Benutzervariable gespeichert. Die lokale, von Git ignorierte Codex-
  Projektkonfiguration referenziert nur deren Namen.
- Diese Konfiguration enthält getrennt den erfolgreich getesteten direkten
  Community-Zugang und den offiziellen Home-Assistant-MCP-Endpunkt. Beide
  fordern Bestätigung für schreibende Werkzeuge. In einem danach neu geladenen
  Task wurde der Community-MCP erfolgreich als Home-Assistant-Werkzeugsatz
  registriert und für aktuelle lesende Abfragen verwendet.
- Ein MCP-Handshake direkt gegen den Server ist damit **PASS**. Eine über den
  geladenen Community-MCP ausgeführte Tool-Liste und zahlreiche aktuelle
  Live-Abfragen sind ebenfalls **PASS**.
- Die lokale Konfiguration nennt Luna Max als Subagent-Standard. Am 3. August
  bot die Subagent-Schnittstelle `gpt-5.6-luna` mit Reasoning `max` tatsächlich
  an. Genau drei getrennte Luna-Max-Subagents setzten die drei ersten Pakete
  mit serialisierten Home-Assistant-Schreibphasen um; Sol und Terra wurden
  nicht als Ersatz eingesetzt.
- Beim erneuten Preflight und Hybrid-Update am 13. August war der Community-MCP
  in Version 8.2.0 geladen. Die zusätzlichen lesenden Prüfrollen, der exklusive
  Dashboard-Schreiber und die unabhängige Verifikation blieben voneinander
  getrennt; es gab weiterhin nie zwei gleichzeitige Home-Assistant-Schreiber.

Der vollständige Live-Snapshot, die neu gefundenen Verbraucher und die
bestätigten Nutzerentscheidungen stehen in [READINESS.md](READINESS.md).

## Letzter bestätigter Zustand

- Home Assistant Core 2026.8.1, Supervisor 2026.07.5 und HAOS 18.2 waren beim
  erneuten Health Check am 13. August 2026 gesund und unterstützt.
- Die Home-Assistant-Konfigurationsprüfung war erfolgreich. Beim abschließenden
  Reread war ein paketfremder Reparaturhinweis aktiv: `ha_washdata` verlangt
  nach einem HACS-Update einen Neustart. Der ältere SQLite-`quick_check` war
  erfolgreich.
- Die VM besitzt 2 vCPUs, 6 GB RAM und eine 64-GB-SSD. Host, ZFS, I/O und Speicher zeigten keinen Engpass.
- Studio Code, Zigbee2MQTT, Mosquitto und Home-Assistant-Matter-Hub laufen als Home-Assistant-Apps beziehungsweise Add-ons. Matterbridge war aktuell, aber gestoppt; der Zweck neben Matter Hub ist noch ungeklärt.
- Das vollständige, geschützte automatische HA-Backup `8b6738b7` vom 13. August
  2026, 05:04 Uhr, ist vorhanden und enthält Home Assistant sowie Datenbank.
  Belegt ist nur das
  lokale Backup-Ziel; ein externes Ziel und ein praktisch getesteter Restore
  sind weiterhin offen.

## Sungrow-Ergebnis

Das aktive Package `/config/integrations/modbus_sungrow.yaml` entspricht dem stabilen Release vom 19. Juni 2026. Die vorherige Datei wurde gesichert; es gab keine lokalen Abweichungen vom vorherigen offiziellen Stand.

Das Firmwareupdate des Wechselrichters hat den sechsminütigen Startblocker behoben. Nach einem kontrollierten Core-Neustart war die Weboberfläche nach 47 Sekunden erreichbar, und im Beobachtungsfenster trat kein Pymodbus- oder Bootstrap-Timeout mehr auf. Bestätigte Firmwarewerte:

- Wechselrichter: `SAPPHIRE-H_B001.V000.P023`
- Kommunikationsmodul: `WINET-SV200.001.00.P044`
- Batterie: `SBRBCU-S_22011.01.30`

Nach einem Neustart des Wechselrichters kann die bereits laufende Modbus-TCP-Sitzung in Home Assistant getrennt bleiben. Beim letzten Firmwareupdate stellte ein kontrollierter Core-Neustart die Verbindung wieder her.

## Beschlossene Hausstruktur

Die verbindlichen Raum- und Etagenentscheidungen stehen in `ROOMS.md`. Besonders wichtig:

- `Kinderzimmer` wird `Florian Kinderzimmer`.
- `Musikzimmer` wird `Manuel Kinderzimmer`.
- Der frühere Dachboden gehört zum Schlafzimmer im 2. OG.
- `Outdoor` wird `Garten` im EG.
- `Klo` wird im 1. OG angelegt.
- `Hidden` wird ein Label statt eines Raums; der bestehende Bereich wird erst nach der Gerätemigration entfernt.
- `Hobbyraum` wurde gelöscht.
- Der Weihnachtsbaum bleibt als saisonales, benutzerseitig deaktiviertes Gerät erhalten.

## Bestätigter Experience-MVP-Rahmen

Die maßgebliche Beschreibung steht in `EXPERIENCE.md`. Bestätigt sind das
Wohnzimmer als Pilotraum, Google Pixel 9 und Pixel 8a als primäre Zielgeräte,
vorerst kein Wandtablet sowie eine warme, ruhige und hochwertige
Designrichtung. Häufigste Aktionen und Ärgernisse sind wegen der bisher geringen
Nutzung noch nicht belastbar bekannt und werden anhand der dort dokumentierten
Nutzungshypothesen im ersten Prototyp erhoben. Primärer Nutzungskanal ist die
Home-Assistant-Companion-App; ein mobiler Browser bleibt Rückfall- und
Diagnoseweg.

## Dashboard-Designstand

Das verbindliche Zielbild steht in
[DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md). Es vereinheitlicht die zwölf
belegten Bestandsoberflächen zu einer Familienoberfläche `Zuhause` und einem
geschützten Administrations-Dashboard. Enthalten sind Design-Tokens,
12-Spalten-Raster, Karten- und Gestenregeln, mobile und breite Wireframes,
Migrationsmatrix, QA-Matrix sowie die getrennten Umsetzungspakete `D00` bis
`D11` mit Stop-Bedingungen.

Der Designauftrag vom 3. August 2026 war ausschließlich lesend gegenüber Home
Assistant. Ein separater Implementierungsauftrag vom 13. August 2026 hat daraus
die Familien-Shell, die Startansicht und den Wohnzimmer-MVP als nativen Hybrid
in `Zuhause Beta` umgesetzt. Das ist ein belastbarer Pilot, aber noch nicht die
vollständige Zielumsetzung `D00` bis `D11`. Weitere Pakete beginnen weiterhin
mit einem frischen Dashboard-Hash und dürfen die hier festgehaltenen
Laufzeitwerte nicht als dauerhaft aktuell voraussetzen.

## Umgesetzte erste Pakete und offene Verifikation

1. Das parallele Storage-Dashboard `Zuhause Beta` ist unter `zuhause-beta`
   vorhanden. Die Startseite verwendet native Sections, zwei kompakte
   Status-Tiles, eine Klima-Tile und eine Shortcut-Navigation. Das Wohnzimmer
   ist eine Subview mit explizitem Rückweg; Sonos wechselt zustandsabhängig
   zwischen kompakter und großer Tile. Das absichtlich stromlose
   Wohnzimmerlicht ist nicht referenziert. Der laut Nutzer ausgeschaltete
   LG-TV bleibt technisch `unavailable` und wird in diesem Zustand ausgeblendet.
   Der aktuelle Config-Hash ist `734e0db14fc81c91`. Browser-Tests bei
   412 × 923 und 412 × 915 CSS-Pixeln belegen die mobile Darstellung ohne
   horizontalen Überlauf und ohne neue Konsolenfehler. Die echte
   Companion-App-Abnahme auf Pixel 9 und Pixel 8a einschließlich
   Hell-/Dunkelmodus und realer Touch-Gesten ist offen.
2. `automation.spuhlmaschine_fertig` ist die einzige aktive kanonische
   Spülmaschinen-Fertiglogik und sendet genau an
   `notify.mobile_app_pixel_9` und `notify.mobile_app_pixel_8a`. Die unsichere
   direkte Automation ist vorhanden, aber reversibel `off`. Der Helper heißt
   jetzt `binary_sensor.spulmaschine_lauft`, verwendet weiterhin
   `sensor.spulmaschine_power` und 5 W; `_2` gehört unverändert zur echten
   Waschmaschine. Ein echter Spülgang vor der Änderung wurde aufgezeichnet;
   der vollständige erste Zyklus samt beiden Zustellungen nach der Änderung
   bleibt offen. Schwellen wurden nicht verändert.
3. `number.heizung_florian_timer_mode_target_temp` ist ausschließlich in der
   Entity Registry benutzerseitig deaktiviert. `climate.heizung_florian` blieb
   bei Sollwert 18 °C unverändert. Nach der Deaktivierung trat im kurzen
   Prüfzeitraum kein neuer entsprechender MQTT-Fehler auf; die längere
   Beobachtung über weitere MQTT-Zyklen ist offen.
4. Vor den Änderungen wurden diese MCP-Edit-Sicherungen erzeugt und gelesen:
   `automation.automation.spuhlmaschine_fertig.20260803_180034.yaml`,
   `automation.automation.spulmaschine_ist_fertig.20260803_180044.yaml`,
   `entity.binary_sensor.waschmaschine_lauft.20260803_180058.yaml` und
   `entity.number.heizung_florian_timer_mode_target_temp.20260803_175304.yaml`.
   Drei zusätzliche, automatisch unmittelbar vor den MCP-Schreibzugriffen
   erzeugte Edit-Sicherungen sind ebenfalls in der Backup-Liste vorhanden.
   Vor dem Hybrid-Update wurde zusätzlich
   `dashboard.zuhause-beta.20260813_081540.yaml` erstellt und erfolgreich
   gelesen. Der direkte Dashboard-Rückweg ist dessen Restore über
   `ha_manage_backup(scope="edits", action="restore", ...)`; direkte
   Automation und Heizungs-Entity lassen sich mit `turn_on` beziehungsweise
   `enabled=true` reaktivieren; der Helper lässt sich auf seine alte ID
   zurückbenennen.
5. Matterbridge ist gestoppt; Überschneidung und Verbraucher gegenüber Home-Assistant-Matter-Hub prüfen.
6. Die IPP-Integration meldet eine kommende Inkompatibilität ihres `sw_version`-Werts mit Home Assistant 2026.12. Vor diesem Core-Stand erneut prüfen.
7. Alte Sungrow-Registry-Waisen sowie die ältere `!include_dir_named`-Package-Einbindung sind noch nicht bereinigt. Nichts ohne Verbraucherprüfung löschen.

## Nächster sinnvoller Einstieg

1. `Zuhause Beta` in der Companion-App auf Pixel 9 und Pixel 8a real abnehmen;
   Textumbruch, Touch-Ziele, Hell-/Dunkelmodus und Navigation prüfen.
2. Den nächsten echten Spülgang auf vollständige Start-/Fertigsequenz und genau
   eine Fertigmeldung pro Pixel beobachten. Schwellen erst mit aufgezeichnetem
   Zyklusbefund ändern.
3. Den Heizungs-Log über weitere MQTT-Zyklen beobachten; weder Climate-Entity
   noch Sollwert ändern.
4. Danach Etagen, Bereiche und das Label `Hidden` gemäß `ROOMS.md` umsetzen.

## Arbeits- und Sicherheitsregeln

- Vor größeren Änderungen ein vollständiges HA-Backup erstellen und verifizieren.
- Änderungen in kleinen Paketen durchführen und danach Logs, Referenzen und Bedienung prüfen.
- Vor Entity-ID-Änderungen alle Verbraucher suchen; danach darf die alte ID keine Referenz mehr besitzen.
- Home-Assistant-APIs beziehungsweise unterstützte Werkzeuge verwenden; `.storage` niemals direkt bearbeiten.
- Keine Secrets, Tokens, Zertifikate, Datenbanken, Backups oder Laufzeitdaten committen.
- Vorhandene Dashboards und Automationen erst nach erfolgreichem Paralleltest und ausdrücklicher Abnahme entfernen.

## Was bewusst nicht im Repository liegt

Dieses Repository enthält Planung, Entscheidungen und Prüfergebnisse, aber keine vollständige Kopie der Home-Assistant-Instanz. Nicht enthalten sind insbesondere Credentials, `secrets.yaml`, `.storage`, Recorder-Datenbank, Backups und ein jederzeit aktueller Entity-/Geräteexport. Nach einem Umzug muss der tatsächliche Live-Zustand deshalb erneut über HA-MCP, Home-Assistant-APIs oder den Proxmox-Zugangsweg geprüft werden.
