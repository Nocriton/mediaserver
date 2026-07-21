# Projektübergabe

Stand: 20. Juli 2026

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

## Letzter bestätigter Zustand

- Home Assistant Core 2026.7.2, Supervisor 2026.07.3 und HAOS 18.1 waren beim Health Check am 17. Juli 2026 aktuell, gesund und unterstützt.
- Konfigurationsprüfung und SQLite-`quick_check` waren erfolgreich; Supervisor meldete keine offenen Issues.
- Die VM besitzt 2 vCPUs, 6 GB RAM und eine 64-GB-SSD. Host, ZFS, I/O und Speicher zeigten keinen Engpass.
- Studio Code, Zigbee2MQTT, Mosquitto und Home-Assistant-Matter-Hub laufen als Home-Assistant-Apps beziehungsweise Add-ons. Matterbridge war aktuell, aber gestoppt; der Zweck neben Matter Hub ist noch ungeklärt.
- Das vollständige HA-Backup `Pre-Sungrow-Upgrade-2026-07-16`, Slug `7972b74c`, wurde vor dem Sungrow-Upgrade verifiziert. Ein externes Backupziel und ein praktisch getesteter Restore sind weiterhin offen.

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

## Bekannte offene Fehler

1. Die Automationen `Spühlmaschine fertig` und `🍽️ Spülmaschine ist fertig!` referenzieren die nicht mehr vorhandene Entity `sensor.spulmaschine_power`. Die aktuelle Leistungs-Entity muss ermittelt und beide Verbraucher müssen korrigiert oder als bestätigte Waisen stillgelegt werden.
2. `number.heizung_florian_timer_mode_target_temp` erhält über MQTT wiederholt den ungültigen Wert `0`; erlaubt sind 4 bis 35 °C. Quelle und gewünschtes Verhalten müssen vor einer Änderung geklärt werden.
3. Matterbridge ist gestoppt; Überschneidung und Verbraucher gegenüber Home-Assistant-Matter-Hub prüfen.
4. Die IPP-Integration meldet eine kommende Inkompatibilität ihres `sw_version`-Werts mit Home Assistant 2026.12. Vor diesem Core-Stand erneut prüfen.
5. Alte Sungrow-Registry-Waisen sowie die ältere `!include_dir_named`-Package-Einbindung sind noch nicht bereinigt. Nichts ohne Verbraucherprüfung löschen.

## Nächster sinnvoller Einstieg

1. Live-Zustand und Backups erneut prüfen, weil Messwerte in der Dokumentation Momentaufnahmen sind.
2. Die beiden konkreten Health-Check-Fehler bei Spülmaschine und Florians Heizung bearbeiten.
3. Etagen, Bereiche und das Label `Hidden` gemäß `ROOMS.md` umsetzen.
4. Einen repräsentativen Raum vollständig bereinigen und damit das parallele Experience-MVP aus `EXPERIENCE.md` beginnen.

## Arbeits- und Sicherheitsregeln

- Vor größeren Änderungen ein vollständiges HA-Backup erstellen und verifizieren.
- Änderungen in kleinen Paketen durchführen und danach Logs, Referenzen und Bedienung prüfen.
- Vor Entity-ID-Änderungen alle Verbraucher suchen; danach darf die alte ID keine Referenz mehr besitzen.
- Home-Assistant-APIs beziehungsweise unterstützte Werkzeuge verwenden; `.storage` niemals direkt bearbeiten.
- Keine Secrets, Tokens, Zertifikate, Datenbanken, Backups oder Laufzeitdaten committen.
- Vorhandene Dashboards und Automationen erst nach erfolgreichem Paralleltest und ausdrücklicher Abnahme entfernen.

## Was bewusst nicht im Repository liegt

Dieses Repository enthält Planung, Entscheidungen und Prüfergebnisse, aber keine vollständige Kopie der Home-Assistant-Instanz. Nicht enthalten sind insbesondere Credentials, `secrets.yaml`, `.storage`, Recorder-Datenbank, Backups und ein jederzeit aktueller Entity-/Geräteexport. Nach einem Umzug muss der tatsächliche Live-Zustand deshalb erneut über HA-MCP, Home-Assistant-APIs oder den Proxmox-Zugangsweg geprüft werden.
