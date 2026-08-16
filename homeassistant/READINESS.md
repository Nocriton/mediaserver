# Readiness und Ergebnis der ersten Implementierung

Stand: 13. August 2026

## Ergebnis

Der lesende Readiness-Snapshot wurde am 3. August 2026 frisch wiederholt und
für das Dashboard-Hybrid-Update am 13. August erneut abgeglichen. Der
Community-MCP funktioniert Ende zu Ende, ist im aktuellen Codex-Task als
Werkzeug geladen und liefert aktuelle Home-Assistant-Daten. `gpt-5.6-sol`,
`gpt-5.6-terra` und `gpt-5.6-luna` wurden jeweils mit
`multi_agent_version = "v1"` aufgelöst; Luna war mit Reasoning `max` tatsächlich
auswählbar. Danach wurden die Pakete A, B und C durch genau drei getrennte
Luna-Max-Subagents vorbereitet und mit serialisierten Schreibphasen umgesetzt.
Für das spätere Hybrid-Update wurden lesende Architektur- und
Kompatibilitätsprüfung, exklusiver Schreibzugriff und unabhängige Verifikation
erneut getrennt; es schrieb zu keinem Zeitpunkt mehr als ein Subagent.

Die Implementierung wurde in drei voneinander getrennte Pakete geschnitten:

| Paket | Status | Live-Scope |
|---|---|---|
| A – `Zuhause Beta` und Wohnzimmer-MVP | **Umgesetzt, live geprüft** | neues paralleles Storage-Dashboard; absichtlich stromloses Licht ist nicht integriert |
| B – Spülmaschinen-Fertigmeldung | **Umgesetzt, Live-Konfiguration geprüft** | produktiver Nous-Leistungsmesser; Blueprint als einzige aktive Fertiglogik; Pixel 9 und Pixel 8a |
| C – Florians Heizungs-Logfehler | **Umgesetzt, live geprüft** | ausschließlich die ungenutzte fehlerhafte MQTT-Number-Entity ist deaktiviert |

Das Hausmodell, Entity-ID-Umbenennungen, die `Hidden`-Migration und die Ablösung
alter Dashboards sind ausdrücklich nicht Bestandteil dieser ersten Pakete.

## Aktuell belegter Live-Zustand

Die folgenden Angaben wurden am 13. August 2026 erneut über den geladenen
Community-MCP gelesen. Wo eine Bestandszahl nur aus der Vollinventur vom
3. August stammt, ist das ausdrücklich gekennzeichnet:

- Home Assistant Core 2026.8.1, Home Assistant OS 18.2 und Supervisor 2026.07.5
  laufen; Supervisor meldet die Installation als gesund und unterstützt.
- Die Home-Assistant-Konfiguration ist gültig. Beim abschließenden Reread war
  genau ein aktiver Reparaturhinweis vorhanden: Die HACS-Integration
  `ha_washdata` verlangt nach ihrem Update einen Neustart. Diese Warnung gehört
  nicht zu Dashboard, Spülmaschine oder Heizung; sie wurde in diesem Auftrag
  weder behoben noch ignoriert.
- Die Vollinventur vom 3. August enthielt 1.124 Entities in 30 Domains, 58
  Konfigurationseinträge, 62 Automationen, 11 Bereiche und keine Etage.
- Von den 58 Konfigurationseinträgen sind 47 geladen. Die übrigen elf sind
  benutzerseitig deaktiviert oder stammen aus bewusst ignorierter Erkennung;
  es wurde kein unerwarteter Setup-Fehler gefunden.
- Alle vier installierten Add-ons laufen: Studio Code Server, Zigbee2MQTT,
  Mosquitto und Home-Assistant-Matter-Hub. Für keines ist ein Update offen.
- HACS 2.0.5 läuft. Als Lovelace-Erweiterungen sind fünf Pakete installiert,
  darunter Mushroom 5.2.2; für diese fünf ist kein Update offen. Ein eigenes
  Theme ist derzeit nicht installiert.
- Nach der Neuanlage enthält die Dashboard-API elf Storage-Dashboards und
  Dwains Dashboard im YAML-Modus. Die System-Health-Antwort zählt weiterhin
  einen Eintrag mehr als die Dashboard-API. Diese bekannte Zähldifferenz ist
  offen; die vollständige Konfiguration von `zuhause-beta` ist lesbar.
- Das vollständige, geschützte automatische Backup `8b6738b7` vom 13. August
  2026, 05:04 Uhr, ist vorhanden und enthält Home Assistant sowie Datenbank.
  Als Backup-Agent ist nur das
  lokale Home-Assistant-Ziel belegt. Ein externes Ziel und ein praktisch
  getesteter Restore bleiben offen.
- Die edit-spezifischen HA-MCP-Sicherungen sind aktiviert. Die vor den
  Schreibzugriffen erzeugten und per `view` gelesenen Sicherungen sind im
  Abschnitt „Umsetzung, Sicherungen und Rückwege“ dokumentiert.

## MCP- und Agentenbereitschaft

- Der direkte Community-MCP meldet `ha-mcp` 8.2.0 und stellt seine Werkzeuge
  erfolgreich bereit. Übersicht, Health Check, Bereiche, Geräte, Entities,
  Dashboard-Konfigurationen, Automationen, Integrationen, HACS und Backups
  wurden darüber aktuell gelesen.
- Der offizielle Home-Assistant-MCP-Endpunkt und die REST-API akzeptieren den
  außerhalb des Repositories gespeicherten Token. Geheime URLs und Tokens sind
  nicht Teil dieses Dokuments.
- Die lokale, von Git ignorierte Codex-Konfiguration enthält beide Connectoren
  getrennt und verlangt Bestätigung für Schreibzugriffe.
- Der Community-MCP ist im aktuellen Task mit seinen Home-Assistant-Werkzeugen
  registriert; lesende Such-, Registry-, Verlaufs-, Blueprint- und Trace-Abfragen
  waren erfolgreich. Der offizielle Connector ist für die geplanten Pakete kein
  notwendiger Ausführungspfad.
- Als Standard für Subagents ist lokal `gpt-5.6-luna` mit Reasoning `max`
  konfiguriert. Die aktuelle Subagent-Schnittstelle bot Luna mit Reasoning
  `max` tatsächlich an. Genau drei Luna-Max-Subagents wurden verwendet; Sol
  und Terra wurden nicht als Ersatz eingesetzt.
- Die optionale Community-MCP-Komponente `HA-MCP File & YAML Tools` ist nicht
  eingerichtet. Dadurch sind dateibasierte YAML-Suchen über diesen MCP nicht
  vollständig. Die 37 nicht über die Config-API lesbaren Automationen und fünf
  Skripte entsprechen dem bekannten Sungrow-YAML-Paket und liegen außerhalb
  des ersten Dashboard-Scopes. Für spätere YAML-Refactorings muss die
  Dateisicht ergänzt oder ein ausdrücklich gewählter lesender Ersatzweg
  verwendet werden.

## Paket A – paralleles Experience-MVP

### Belegte Ausgangslage

- Das bestehende Dashboard `dashboard-wohnzimmer` ist ein generiertes
  `original-states`-Strategy-Dashboard. Es wird weder übernommen noch in einen
  statischen Stand umgewandelt.
- Dem Wohnzimmer sind 113 Entities zugeordnet. Viele davon sind Diagnose-
  Entities von AWTRIX, UniFi, Zigbee2MQTT, Shelly und Sonos und gehören nicht
  in ein Familien-Dashboard.
- `climate.heizung_wohnzimmer` ist verfügbar. Es wird bereits von drei
  Routinen sowie den Dashboards Übersicht und Klima verwendet; seine Entity-ID
  wird nicht geändert.
- `media_player.wohnzimmer_2` ist verfügbar. Der LG-TV
  `media_player.lg_webos_tv_d140` war im Preflight `unavailable`, weil er laut
  Nutzer ausgeschaltet war; er wird bewusst als Status-/Detailkarte integriert.
  Der Sonos-Player besitzt keine gefundenen Verbraucher und wird nur als
  Dashboard-Ziel verwendet.
- Das eigentliche `light.licht_wohnzimmer` ist samt Zigbee2MQTT-Geschwistern
  nicht verfügbar. Die Philips-Hue-Farblampe ist bestätigt absichtlich
  stromlos und wird deshalb im ersten Stand nicht referenziert.
- Im Bereich Wohnzimmer ist kein Fenster- oder Türkontakt vorhanden. Der
  Aufmerksamkeitstest muss daher zunächst hausweit gedacht oder bis zu einem
  passenden Sensor zurückgestellt werden.

### Aktueller Hybridstand vom 13. August 2026

Das parallele Storage-Dashboard `zuhause-beta` ist in der Sidebar als
`Zuhause Beta` sichtbar. Der nach einem visuellen Vergleich umgesetzte Hybrid
verwendet ausschließlich native Home-Assistant-Karten; Mushroom bleibt geladen,
ist aber für diese Oberfläche nicht funktionskritisch:

1. Die mobile Sections-Startansicht beginnt ohne Werbeslogan mit zwei kompakten
   6-Spalten-Status-Tiles für Wohnzimmerklima und Spülmaschine.
2. Danach folgen eine vollbreite Klima-Tile, eine native Shortcut-Navigation
   ins Wohnzimmer und eine kompakte Musik-Tile.
3. Das Wohnzimmer ist eine echte Subview mit dem expliziten Rückweg
   `/zuhause-beta/home`; es ist kein permanenter Haupt-Tab mehr.
4. Sonos wird bei `idle`, `off` und `on` kompakt dargestellt. Bei `playing`,
   `paused` oder `buffering` wird stattdessen eine große Tile mit den offiziellen
   Wiedergabe- und Lautstärke-Features sichtbar.
5. Der laut Nutzer ausgeschaltete LG-TV bleibt technisch `unavailable`; seine
   Karte wird bei `unavailable` oder `unknown` ausgeblendet und der Zustand nicht
   als `off` umgedeutet.
6. `light.licht_wohnzimmer` ist weiterhin nullmal referenziert. Es werden keine
   Diagnose-Entities, Szenen oder unbestätigten Anwesenheitsaktionen gezeigt.

Die Lichtstimmung wird erst ergänzt und getestet, wenn die Wohnzimmerlampe
wieder mit Strom versorgt wird. Ein statischer Platzhalter zählt nicht als
erfüllte Bedienaufgabe und wird nicht eingebaut.

### Sicherung, Rückweg und Prüfung

- Die bestehenden Dashboards bleiben unverändert.
- Vor jedem Update wird die aktuelle Dashboard-Konfiguration frisch gelesen;
  Folgeschreibzugriffe verwenden den aktuellen Config-Hash.
- Der vorherige Dashboard-Stand mit Config-Hash `83cb004dee65d606` wurde direkt
  vor dem Update als `dashboard.zuhause-beta.20260813_081540.yaml` gesichert.
  Der unterstützte Rückweg ohne Neustart ist
  `ha_manage_backup(scope="edits", action="restore",
  backup_name="dashboard.zuhause-beta.20260813_081540.yaml")`. Zusätzlich ist
  das geschützte Vollbackup `8b6738b7` vom 13. August 2026 vorhanden; dessen
  Restore wäre nur der letzte systemweite Rückweg.
- Nach genau einem Dashboard-Schreibzugriff mit Optimistic Locking wurden
  vollständige Konfiguration, Backup und Diff erneut gelesen. Der aktuelle
  Config-Hash ist `734e0db14fc81c91`; `homeassistant.check_config` war
  erfolgreich. `dashboard-wohnzimmer` behielt den belegten Config-Hash
  `68506b6f30a0418a`.
- Startseite und Wohnzimmer wurden im angemeldeten Home-Assistant-Browser bei
  412 × 923 CSS-Pixeln für Pixel 9 und 412 × 915 CSS-Pixeln für Pixel 8a
  neu gerendert. Beide Ansichten nutzen die mobile Breite ohne horizontalen
  Überlauf. Die Startseite liegt vollständig in der ersten Bildschirmhöhe; in
  der Wohnzimmer-Subview sind Zurück-Pfad, Klima und der kompakte Sonos-Zustand
  sichtbar, während der aktuell `unavailable` gemeldete LG-TV erwartungsgemäß
  fehlt. Browserkonsole und Lovelace-Systemlog enthielten keine neuen Fehler.
- Die echte Companion-App, Hell-/Dunkelmodus, reale Touch-Gesten, der dynamische
  Sonos-Zweig während einer echten Wiedergabe und der TV-Zweig bei verfügbarer
  Entity bleiben offen. Dafür wurden keine Gerätezustände künstlich verändert.
- Stop-Bedingungen waren eine unerwartet nicht verfügbare referenzierte Entity,
  eine Warnung oder ein Fehler der Dashboard-API, eine unbeabsichtigte Änderung
  an bestehenden Dashboards oder eine nicht verständliche Kernaktion.

## Paket B – Spülmaschine

Der produktive Leistungssensor `sensor.spulmaschine_power` ist seit dem
2. August 2026 um 21:12 Uhr wieder verfügbar. Er gehört zu einem eigenen
Zigbee2MQTT-Gerät `Spülmaschine` von Nous, Modell `Smart plug (with power
monitoring)`, im Bereich Küche. Schalter, Leistung, Strom, Spannung und Energie
sind verfügbar; der Schalter ist eingeschaltet und die aktuelle Leistung beträgt
0 W. Das Gerät ist nicht der mobile Shelly-Messstecker `Energiemesser`.

Für den Sensor wurden drei Verbraucher belegt:

1. `automation.spuhlmaschine_fertig`, eine Blueprint-Automation;
2. `automation.spulmaschine_ist_fertig`, eine zweite direkte Automation;
3. der Threshold-Helper `binary_sensor.waschmaschine_lauft` mit Obergrenze 5 W,
   dessen Name fälschlich `Waschmaschine läuft` lautet. Die echte Waschmaschine
   verwendet den getrennten Helper `binary_sensor.waschmaschine_lauft_2` im
   Keller.

Der Shelly Plug M Gen3 `Energiemesser` ist bestätigt ein mobiler, aktuell leerer
Messstecker. Er hängt nicht an der Spülmaschine und wird weder umbenannt noch
als deren Sensor verwendet.

Die direkte Automation ist nachweislich ungeeignet: Beim Übergang des neu
verbundenen Sensors von `unknown` auf 0 W löste sie nach zehn Minuten um 21:22
Uhr aus und versendete eine falsche Fertigmeldung, ohne dass zuvor ein Spülgang
erkannt worden war.

Die Blueprint-Automation verhielt sich bei demselben Wiederverbinden korrekt und
löste nicht aus. Ihre Primärdefinition wartet zuerst fünf Minuten auf mehr als
5 W und danach auf 25 Minuten unter 5 W. Sie wurde deshalb als kanonische
Meldelogik beibehalten. Die direkte Automation wird nicht parallel betrieben.
Der falsch benannte Helper wurde nach erneuter Verbrauchersuche in
`Spülmaschine läuft` umbenannt; die Blueprint-Automation bleibt direkt am
Leistungssensor.

Vor dem Schreiben wurden beide Automationen und der Helper frisch gelesen und
gesichert. Danach waren die direkte Automation `off` und die alte Helper-ID
nicht mehr vorhanden. Zum Readiness-Zeitpunkt am 2. August existierte noch kein
verwertbarer Zyklusverlauf; vor der Änderung am 3. August wurde ein echter
Spülgang aufgezeichnet. Weil daraus noch kein sicherer neuer Schwellenwert
abgeleitet werden kann, wurden die konfigurierten Schwellen nicht geraten oder
optimiert.

Die Fertigmeldung geht ausdrücklich an die Companion-App-Dienste
`notify.mobile_app_pixel_9` und `notify.mobile_app_pixel_8a`. Der nicht näher
aufgelöste Sammeldienst `notify.notify` wird in der kanonischen Spülmaschinen-
Automation nicht mehr verwendet. Es wird keine Startmeldung ergänzt.

Am 3. August wurde ein echter Spülgang vor der Änderung aufgezeichnet: Start
gegen 09:33 Uhr, Spitzenleistung rund 1.977 W und Start-Erkennung des Blueprints
um 09:40 Uhr. Die bestehende direkte Automation löste später beim Übergang
`unavailable → 0 W` erneut falsch aus. Danach wurde die Blueprint-Automation
minimal auf genau die beiden Pixel-Dienste umgestellt; `pre_actions` blieb
deaktiviert, `finishing_hysteresis: 25` und alle Leistungsschwellen blieben
unverändert. Die direkte Automation ist weiterhin vorhanden, aber reversibel
`off`. Der Helper heißt jetzt `binary_sensor.spulmaschine_lauft` mit Anzeigename
`Spülmaschine läuft`, Quelle `sensor.spulmaschine_power` und Obergrenze 5 W.
`binary_sensor.waschmaschine_lauft_2` und die echte Waschmaschinen-Automation
blieben unverändert. Ein vollständiger echter Spülgang nach der Änderung ist
noch nicht aufgezeichnet; erst dieser kann die einmalige Zustellung beider
Meldungen Ende zu Ende belegen.

## Paket C – Florians Heizung

Die betroffene Entity gehört zum Zigbee2MQTT-Gerät `Heizung Florian`, einem
SONOFF-Heizkörperthermostat. Die normale Climate-Entity ist verfügbar und
arbeitet. Vor der Deaktivierung blieb
`number.heizung_florian_timer_mode_target_temp` wegen des vom Gerät wiederholt
publizierten Werts 0 im Zustand `unknown`. Der erlaubte Bereich der MQTT-Number
ist 4 bis 35 °C; der historische Fehler bleibt im Log sichtbar.

Für diese Number wurden keine Verbraucher in Storage-Dashboards, Szenen oder
Helpern gefunden. Die per Config-API lesbaren Automationen enthalten ebenfalls
keinen Treffer. Der Nutzer hat bestätigt, dass die Timer-Funktion nicht
verwendet wird. Freigegeben war deshalb ausschließlich, die einzelne optionale
Timer-Mode-Entity benutzerseitig zu deaktivieren. Weder Thermostat noch
Climate-Entity oder deren Solltemperatur wurden verändert.

Die Registry-Definition wurde gesichert und nur diese eine Entity
benutzerseitig deaktiviert (`disabled_by: user`). `climate.heizung_florian`
blieb verfügbar, im Modus `heat` und mit unverändertem Sollwert 18 °C. Der
historische MQTT-Fehler bleibt mit 31 Vorkommen im Log sichtbar; im kurzen
Nachbeobachtungsfenster trat nach der Deaktivierung kein neuer entsprechender
Fehler auf. Die Langzeitbeobachtung über weitere MQTT-Zyklen bleibt offen.

## Umsetzung, Sicherungen und Rückwege

- Dashboard: interne ID `zuhause_beta`, URL `zuhause-beta`, Config-Hash
  `83cb004dee65d606`. Rückweg ist ausschließlich
  `ha_config_delete_dashboard(url_path="zuhause-beta")`.
- Blueprint-Sicherung:
  `automation.automation.spuhlmaschine_fertig.20260803_180034.yaml`.
  Rückweg ist die Wiederherstellung dieser MCP-Edit-Sicherung.
- Direkte-Automation-Sicherung:
  `automation.automation.spulmaschine_ist_fertig.20260803_180044.yaml`.
  Der Betriebszustand lässt sich mit `automation.turn_on` zurücksetzen.
- Helper-Sicherung:
  `entity.binary_sensor.waschmaschine_lauft.20260803_180058.yaml`. Der manuelle
  Rückweg benennt `binary_sensor.spulmaschine_lauft` wieder in
  `binary_sensor.waschmaschine_lauft` um und entfernt den Custom-Namen.
- Heizungs-Entity-Sicherung:
  `entity.number.heizung_florian_timer_mode_target_temp.20260803_175304.yaml`.
  Der Rückweg setzt ausschließlich diese Registry-Entity wieder auf
  `enabled=true`; ein Reload oder Neustart wurde nicht ausgeführt.
- Die abschließende Backup-Liste enthält zusätzlich die automatisch vor den
  jeweiligen MCP-Schreibzugriffen angelegten Sicherungen
  `automation.automation.spuhlmaschine_fertig.20260803_180140.yaml`,
  `entity.binary_sensor.waschmaschine_lauft.20260803_180403.yaml` und
  `entity.number.heizung_florian_timer_mode_target_temp.20260803_175317.yaml`.
  Insgesamt sind damit sieben Edit-Sicherungen vorhanden; die vier oben als
  Rückwege benannten Sicherungen wurden ausdrücklich per `view` gelesen.
- Es gab keine Löschung, keinen Neustart, keinen manuellen Reload, keine
  Testbenachrichtigung und keinen absichtlichen Automationstrigger.

## Bestätigte Nutzerentscheidungen

1. `Energiemesser` ist ein mobiler Messstecker, aktuell ohne angeschlossenes
   Gerät, und nicht der Leistungssensor der Spülmaschine.
2. `Timer mode target temp` wird nicht genutzt. Genau die fehlerhafte optionale
   Number-Entity darf deaktiviert werden.
3. `Licht Wohnzimmer` ist absichtlich ohne Strom und bleibt aus dem ersten
   Dashboard-Stand heraus.
4. Ein eigener Nous-Leistungsmesser ist nun produktiv an der Spülmaschine
   angeschlossen; `Energiemesser` bleibt ein getrenntes mobiles Gerät.
5. Die Spülmaschinen-Fertigmeldung soll ausdrücklich an Pixel 9 und Pixel 8a
   gehen; eine Startmeldung ist nicht Bestandteil des Pakets.

Alle drei ersten Pakete sind umgesetzt und vom Planungsagenten live
zusammengeführt. Offen bleiben die echte Companion-App-Abnahme, ein vollständiger
Spülgang nach der Änderung, die längere Heizungs-Logbeobachtung, die bekannte
MCP-Prüflücke für 37 YAML-Automationen und fünf YAML-Skripte sowie externes
Backupziel und praktisch getesteter Restore.
