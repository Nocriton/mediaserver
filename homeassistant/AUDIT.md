# Ausgangslage

Erfasst am 16. Juli 2026 über HA-MCP, ausschließlich lesend.

> Dieses Audit beschreibt das technische Fundament und offene Risiken. Es ist kein Zielbild und keine Beschränkung auf ein Aufräumprojekt. Produktziel, Dashboard-Qualität und WAF sind in `readme.md` und `EXPERIENCE.md` definiert.

## System

| Merkmal | Wert |
|---|---:|
| Home Assistant | 2026.7.2, Zustand `RUNNING` |
| HA-MCP-Server | 7.13.0 |
| Entitäten | 1.094 |
| Domains | 31 |
| Dienste | 294 |
| Geräte | 160 |
| Bereiche | 11 |
| Etagen | 0 |
| Geräte ohne Bereich | 77 |
| Automationen | 62 |
| davon nicht verfügbar | 34 |
| Dashboards | 11 |
| Integrationen | 58 |
| davon geladen | 46 |
| davon `setup_retry` | 2 |
| aktive Reparaturhinweise | 2 |

## Bestehende Bereiche

Bad, Büro, Esszimmer, Hidden, Keller, Kinderzimmer, Küche, Musikzimmer, Outdoor, Schlafzimmer und Wohnzimmer.

Alle Bereiche sind derzeit keiner Etage zugeordnet.

## Bestehende Dashboards

- Karte
- Wohnzimmer
- Schlafzimmer
- Draussen
- Administration
- PV
- Test
- Übersicht (`dashboard-ubersicht`)
- Klima
- Standard-Übersicht (`lovelace`)
- Dwains Dashboard (YAML-Modus)

## Erste Auffälligkeiten

- `Bewegung Keller` ist dem Büro zugeordnet.
- `Kellertreppe Oben` und `Kellertreppe Unten` haben keinen Bereich.
- `Florian Bett` hat keinen Bereich.
- `AP Wohnzimmer` und `Switch Wohnzimmer` haben keinen Bereich.
- Der Bereich `Hidden` enthält viele Entitäten und vermischt Standort mit Sichtbarkeit.
- Die HA-MCP-Custom-Component meldet `legacy_hacs_source` und `component_outdated`. Dadurch ist unter anderem die gemeinsame Helfer-Inventur noch nicht verfügbar.
- Viele der 77 bereichslosen Geräte sind virtuelle Komponenten oder Infrastruktur und benötigen bewusst keinen Raum.

## Integrationen

- 46 von 58 Konfigurationseinträgen sind geladen.
- Drei Einträge sind bewusst durch den Benutzer deaktiviert: SpeedTest, Tankerkönig `Obertal` und SMLIGHT `SLZB-06M`.
- Sieben weitere nicht geladene Einträge stammen aus ignorierter Geräteerkennung und sind nicht automatisch Fehler.
- `Weihnachtsbaum HS110(EU)` ist bewusst benutzerseitig deaktiviert, weil das Gerät nur zur Weihnachtszeit eingesteckt wird.
- Die Integration `Hobbyraum` über Android TV Remote wurde gelöscht und ist nicht mehr auffindbar.
- Mehrfach vorkommende Domains wie Shelly oder Mobile App sind erwartbar und werden nicht allein wegen ihrer Anzahl bereinigt.

## Nachprüfung HA-MCP und SSH

- HA-MCP-Server 7.13.0 ist aktuell.
- Die zuvor gemeldeten Reparaturhinweise `legacy_hacs_source` und `component_outdated` sind behoben; aktuell werden null Reparaturhinweise gemeldet.
- Unter den installierten Home-Assistant-Apps befindet sich keine Terminal-/SSH-App.
- Die üblichen SSH-Ports 22 und 22222 auf `192.168.20.2` sind nicht erreichbar. Eine SSH-Anmeldung ist daher derzeit nicht möglich.

## Startzeitdiagnose

- Home Assistant OS, Supervisor und Host werden als gesund und unterstützt gemeldet.
- Die Konfigurationsprüfung ist gültig und enthält keine Fehler.
- Die Recorder-Datenbank verwendet SQLite und ist ungefähr 1,06 GB groß. Das ist ein möglicher Optimierungspunkt, aber nicht der im Startlog sichtbare Hauptblocker.
- Der Core-Start wartet ungefähr sechs Minuten und fährt anschließend trotz ausstehender Aufgaben fort.
- Das Startlog nennt zahlreiche ausstehende `ModbusBaseEntity`-Tasks als direkten Blocker.
- Gleichzeitig meldet die Sungrow-Modbus-Anbindung wiederholt `No response received after 3 retries`, unter anderem für Gerät 1 und Adresse 13279.
- Erste Arbeitshypothese: Anzahl, Taktung oder Erreichbarkeit der Sungrow-Modbus-Sensoren verlängert die Startphase. Vor Änderungen müssen Modbus-Konfiguration, Scan-Intervalle und tatsächlich benötigte Register inventarisiert werden.

## Proxmox-Gegenprüfung

- SSH zum Alias `proxmox` funktioniert; der Hostname ist `server`.
- Home Assistant läuft als QEMU-VM 100 `haos11.3` mit 2 vCPUs, 6 GB RAM und 64 GB virtueller SSD auf dem ZFS-Pool `ssd_mirror`.
- Der ZFS-Pool ist nur zu rund 15 % belegt; es gibt keinen Hinweis auf Platzmangel.
- In der gemessenen Stunde lag die VM-CPU im Mittel bei etwa 15 %, mit einer kurzen Spitze von etwa 67 %.
- Die VM nutzte etwa 5,4 bis 5,8 GB RAM. Der Wert ist hoch, der gemessene Memory-Pressure blieb jedoch sehr gering.
- I/O-Pressure war praktisch null; die SSD beziehungsweise der Proxmox-Storage ist damit kein plausibler Hauptgrund für die lange Startphase.
- Schlussfolgerung: Eine Ressourcenvergrößerung ist derzeit nicht die vorrangige Maßnahme. Zuerst wird die blockierende Sungrow-Modbus-Konfiguration untersucht.

## Sungrow-Modbus-Inventur

Erfasst am 16. Juli 2026, rein lesend. Referenz ist das Repository
`mkaiser/Sungrow-SHx-Inverter-Modbus-Home-Assistant` auf dem stabilen Branch `main`.

### Einbindung und Dateistand

- Sungrow ist keine UI-Integration beziehungsweise Custom Component, sondern ein Home-Assistant-Package aus YAML.
- `configuration.yaml` bindet den gesamten Ordner mit `homeassistant.packages: !include_dir_named integrations` ein.
- Aktiv ist `/config/integrations/modbus_sungrow.yaml`, Release `2026-06-19`, SHA-256 `4c1580bb02cd2e6213ea5f600b0b593231841e4991b066ba08476554f50ea0b6`.
- Die aktive Datei entspricht dem aktuellen stabilen Stand des Repositorys vom 19. Juni 2026.
- Daneben liegt `/config/integrations/modbus_sungrow.yaml.bak`, 125.918 Bytes, Stand 10. Mai 2025. Die Endung `.yaml.bak` verhindert derzeit eine zweite YAML-Einbindung.
- Die aktuelle Installationsanleitung empfiehlt eine explizite Package-Einbindung statt des früheren `!include_dir_named`. Die lokale Konfiguration verwendet noch die alte Variante.
- Alle fünf erforderlichen Secret-Schlüssel werden von der aktiven Datei referenziert. Secret-Werte wurden nicht ausgelesen.

### Aktive Konfiguration

- Verbindung: Modbus TCP, Hub `SungrowSHx`, `delay: 15`, `timeout: 30` und konfigurierbare Nachrichtenpause.
- Scan-Takte: 5 Sekunden (Echtzeit), 10 Sekunden (schnell), 60 Sekunden (mittel) und 600 Sekunden (langsam).
- Gerätebild: Wechselrichter `SH10RT-V112` mit SBR-Batterie; der Wechselrichter meldet den Zustand `Running`.
- Im Entity-Register existieren 209 Sungrow-bezogene Einträge:
  - 100 direkte Modbus-Entitäten
  - 49 Template-Entitäten
  - 1 Filter-Entität
  - 37 Automationen
  - 5 Skripte
  - 9 `input_number`
  - 8 `input_select`
- Die direkten Modbus-Entitäten sind als YAML-Entitäten ohne `device_id` und ohne Bereich registriert. Das ist für diese Paketstruktur erwartbar und kein Raumzuordnungsfehler.

### Zustand der Entitäten

- 75 der 209 Sungrow-bezogenen Registereinträge sind nicht verfügbar:
  - 34 Automationen
  - 15 Template-Entitäten
  - 9 `input_number`
  - 8 `input_select`
  - 5 Skripte
  - 4 direkte Modbus-Sensoren
- Die 34 alten, nicht verfügbaren Automationen stehen drei verfügbaren Automationen aus dem aktuellen Package gegenüber.
- Alle neun alten `input_number`, alle acht `input_select` und alle fünf alten Skripte sind nicht verfügbar. Das aktuelle v2-Package ersetzt diese fehleranfälligen Hilfskonstrukte weitgehend durch Template-Entitäten und direkte Aktionen.
- Damit ist die v2-Migration funktional erfolgt, die verwaisten Registry-Einträge der Version vor 2026 wurden aber noch nicht bereinigt.

Direkte Modbus-Sensoren mit Zustand `unavailable`:

- `sensor.battery_firmware_version` (`sg_battery_firmware_version`, Adresse 13279)
- `sensor.communication_module_firmware_version` (`sg_communication_module_firmware_version`)
- `sensor.inverter_firmware_version` (`sg_inverter_firmware_version`)
- `sensor.export_power_limit` (`sg_export_power_limit`)

Direkte Modbus-Sensoren mit Zustand `unknown`:

- `sensor.mppt3_voltage`
- `sensor.mppt3_current`
- `sensor.mppt4_voltage`
- `sensor.mppt4_current`

Für den SH10RT sind MPPT 3 und 4 voraussichtlich nicht vorhanden. Vor einer Deaktivierung wird dies noch gegen die konkrete Hardwareausführung bestätigt.

### Bezug zur langen Startzeit

- Der Startblocker ist reproduzierbar mit der Sungrow-Konfiguration verknüpft.
- Adresse 13279 gehört zum Sensor `Battery Firmware Version`, liest 15 Input-Register und wird alle 600 Sekunden abgefragt.
- Genau diese Adresse meldet beim Start mehrfach `No response received after 3 retries`.
- Auch die beiden unmittelbar davor liegenden Firmware-Blöcke sind nicht verfügbar. Laut Projekt-FAQ hängen verfügbare Firmware-Register vom Wechselrichtermodell und vom Verbindungsweg ab.
- Trotz nur vier nicht verfügbarer direkter Modbus-Sensoren wartet Home Assistant beim Start auf zahlreiche `ModbusBaseEntity`-Initialisierungen. Die Kommunikationsart und das Nachrichtenintervall sind deshalb ebenso wichtig wie die einzelnen problematischen Register.
- Das Projekt empfiehlt die interne kabelgebundene LAN-Schnittstelle; WiNet-S gilt dort als häufige Fehlerquelle. Der tatsächliche Verbindungsweg dieser Installation muss vor der Optimierung noch festgestellt werden.

### Abweichungen zur aktuellen Referenz

- Lokaler Release `2026-03-09`, aktueller stabiler Release `2026-06-19`.
- In der aktuellen Referenz sind zusätzlich unter anderem Grenzwert-Sensoren für das Exportlimit enthalten; lokal ist noch der ältere Schalter `sg_load_adjustment_mode_switch` registriert.
- Die Referenz und ihr Migrationsleitfaden verlangen nach dem Austausch der YAML-Datei ausdrücklich die Bereinigung verwaister beziehungsweise nicht verfügbarer Entitäten.
- Ein blindes Überschreiben ist nicht vorgesehen: zuerst Sicherung, lokales Diff, Verbindungsweg und Secret-Parameter prüfen; danach Konfigurationsprüfung und kontrollierter Neustart.

### Empfohlene Reihenfolge

1. Vollständige HA-Sicherung erstellen.
2. Feststellen, ob Modbus über internen LAN-Port, WiNet-S-LAN oder WiNet-S-WLAN läuft; aktuellen Wert von `sungrow_modbus_wait_milliseconds` nur lokal prüfen, nicht dokumentieren.
3. Aktive YAML gegen Release `2026-06-19` diffen und lokale Anpassungen identifizieren.
4. Nicht unterstützte Firmware- und gegebenenfalls MPPT-Register modellbezogen aus der aktiven Abfrage nehmen.
5. Package-Einbindung auf die explizite, aktuelle Form migrieren.
6. Nach gültiger Konfigurationsprüfung kontrolliert neu starten und Startdauer/Modbus-Fehler messen.
7. Erst danach die 71 klar verwaisten Altobjekte und weitere bestätigte Waisen aus dem Entity-Register entfernen.

### Upgrade am 17. Juli 2026

- Vor der Änderung wurde das vollständige, komprimierte HA-Backup `Pre-Sungrow-Upgrade-2026-07-16` erstellt und als Backup-Slug `7972b74c` verifiziert.
- Das Backup enthält die Home-Assistant-Datenbank und ist 496.752.640 Bytes groß.
- Die vorher aktive YAML war exakt identisch mit dem offiziellen Repository-Stand vom 18. März 2026. Es gab keine lokalen Anpassungen.
- Die vorherige Datei wurde zusätzlich als `/config/integrations/modbus_sungrow.pre-upgrade-2026-07-16.yaml.bak` gesichert.
- Die aktive Datei wurde auf den stabilen Release vom 19. Juni 2026 aktualisiert.
- Die bestehende Package-Einbindung wurde bei diesem isolierten Versionsupgrade bewusst nicht gleichzeitig verändert.
- `ha core check` wurde mit Exitcode 0 abgeschlossen.
- Home Assistant Core wurde kontrolliert neu gestartet und befindet sich anschließend im Zustand `RUNNING`; Reparaturhinweise: 0.
- Die Weboberfläche antwortete ungefähr 32 Sekunden nach dem eigentlichen Core-Start beziehungsweise 70 Sekunden nach Auslösen des Neustarts wieder mit HTTP 200.
- Die neuen Sensoren `sensor.export_power_limit_min` und `sensor.export_power_limit_max` wurden erfolgreich angelegt und lieferten 0 W beziehungsweise 12.800 W. `number.export_power_limit` verwendet den neuen Maximalwert und stand bei 12.800 W.
- Das Upgrade beseitigt die lange interne Startphase nicht: Der Bootstrap lief um 00:00:55 an und meldete um 00:06:50 erneut einen Timeout, also nach knapp sechs Minuten.
- Adresse 13249 schlug um 00:03:42 fehl, Adresse 13264 um 00:05:42. Die drei Firmware-Sensoren für Wechselrichter, Kommunikationsmodul und Batterie bleiben `unavailable`.
- Schlussfolgerung: Das Versionsupgrade ist erfolgreich abgeschlossen. Der nächste technische Schritt ist die gezielte Behandlung der für diese Hardware beziehungsweise Verbindung nicht lesbaren Firmware-Register; ein Rollback ist nicht erforderlich.

### Firmwareupdate und Health Check am 17. Juli 2026

- Nach dem Firmwareupdate des Sungrow-Wechselrichters war dessen Modbus-Port wieder erreichbar. Die bereits laufende Home-Assistant-Verbindung blieb nach dem Geräte-Neustart jedoch zunächst in einem getrennten Zustand; ein kontrollierter Core-Neustart stellte die Sitzung wieder her.
- Die Konfigurationsprüfung vor dem Neustart wurde mit Exitcode 0 abgeschlossen.
- Die Weboberfläche antwortete 47 Sekunden nach Auslösen des Neustarts wieder mit HTTP 200.
- Alle drei zuvor blockierenden Firmwareblöcke wurden beim Start erfolgreich gelesen:
  - Wechselrichter: `SAPPHIRE-H_B001.V000.P023`
  - Kommunikationsmodul: `WINET-SV200.001.00.P044`
  - Batterie: `SBRBCU-S_22011.01.30`
- Im Beobachtungsfenster bis mehr als acht Minuten nach dem Start traten weder der frühere sechsminütige `Setup timed out` noch neue Pymodbus-Fehler auf. Der Firmwarestand war damit die Ursache des nachgewiesenen Sungrow-Startblockers.
- Home Assistant Core 2026.7.2, Supervisor 2026.07.3 und HAOS 18.1 sind aktuell, gesund und unterstützt. Die Supervisor-Auflösung meldet keine Issues, Suggestions, Unhealthy- oder Unsupported-Einträge.
- Die VM läuft mit 2 vCPUs und 6 GB RAM. Core nutzte bei der Messung rund 6,8 % CPU und 686 MB beziehungsweise 16,5 % seines Container-Speicherlimits. CPU-, I/O- und Memory-Pressure zeigten keinen Ressourcenengpass.
- Auf dem HAOS-Datenträger sind 39,9 von 62,3 GB frei. Die ZFS-Pools des Proxmox-Hosts sind gesund.
- Die SQLite-Recorder-Datenbank ist rund 1,0 GB groß; `PRAGMA quick_check` meldete `ok`.
- Studio Code, Zigbee2MQTT, Mosquitto und Home-Assistant-Matter-Hub laufen und sind aktuell. Matterbridge ist aktuell, aber gestoppt; ob das beabsichtigt ist, muss noch geklärt werden.
- Es bestehen vier bewusst benutzerseitig deaktivierte Konfigurationseinträge. Der Entity-Registry enthält außerdem viele integrationsseitig deaktivierte beziehungsweise verwaiste Altobjekte; deren Bereinigung bleibt Bestandteil der späteren Inventur.
- Der Startlog zeigt zwei konkrete technische Altlasten:
  - Die Automationen `Spühlmaschine fertig` und `🍽️ Spülmaschine ist fertig!` verwenden die nicht mehr vorhandene Entity `sensor.spulmaschine_power`; ihre Numeric-State-Trigger wurden nicht initialisiert.
  - `number.heizung_florian_timer_mode_target_temp` erhält über MQTT wiederholt den ungültigen Wert `0`, obwohl der erlaubte Bereich bei 4 bis 35 °C liegt.
- Die Warnungen zu mehreren Custom Integrations sind die üblichen Hinweise für nicht durch Home Assistant Core getestete Komponenten. Zusätzlich kündigt die Kernintegration IPP eine Inkompatibilität ihres `sw_version`-Werts ab Home Assistant 2026.12 an; dies sollte bei einem künftigen Core-Update erneut geprüft werden.
- Der HA-MCP-Connector stand in dieser Codex-Sitzung nicht als Werkzeug zur Verfügung. Die Home-Assistant-Konfigurationseinträge `ha_mcp_tools` und `mcp_server` sind vorhanden; der fehlende Connector ist daher getrennt vom erfolgreichen HA-Systemcheck zu untersuchen.

Diese Liste ist eine Ausgangslage, keine Lösch- oder Änderungsfreigabe.
