# Apps, Integrationen und Frontend-Erweiterungen

Stand: 17. Juli 2026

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
| Mushroom | konsistente Kartenfamilie | bevorzugter Kandidat für Prototyp | native Tile Cards |
| Browser Mod | Tablet, Pop-ups, Browser-Navigation | gezielt einsetzen | reguläre Subviews/Dialogs |
| Auto-Entities | dynamische Warn- und Diagnoselisten | besonders für Aufmerksamkeit/Admin | manuell gepflegte Karten |
| Card Mod | Theme- und Detailanpassungen | sparsam und zentral | Standard-Theme |
| Bubble Card | alternative Raum-/Pop-up-UX | begrenzter Gegenprototyp | Mushroom/native Karten |
| ApexCharts Card | anspruchsvolle PV-/Energiecharts | nur bei echtem Analysebedarf | native Statistik-/Energiekarten |
| Button Card | individuelle Sonderfälle | nicht als Basis | native Tile/Mushroom |

### Designentscheidung

Mushroom und Bubble Card werden nicht gleichzeitig flächendeckend verwendet. Ein kurzer Vergleich auf realem Smartphone und Wandtablet entscheidet über die primäre Kartenfamilie. Native Karten bleiben für Kernfunktionen erhalten.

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

| Komponente | Typ | Zweck | Quelle | Version | Updateweg | Kritikalität | Rückfalloption | Prüftermin |
|---|---|---|---|---|---|---|---|---|
| Beispiel: Mushroom | HACS Dashboard | konsistente Raumkarten | offizielles Repository | offen | HACS | mittel | native Tile Cards | nach HA-Update |

Vor größeren Home-Assistant-Updates werden insbesondere Frontend-Erweiterungen auf Kompatibilität geprüft. Nach dem Update folgen Konfigurationsprüfung, Browser-Reload und ein Kurztest auf allen Zielgeräten.

## 7. Referenzen

- Home Assistant Sections: <https://www.home-assistant.io/dashboards/sections/>
- Home Assistant Dashboard Views: <https://www.home-assistant.io/dashboards/views/>
- Home Assistant OS Apps und Backups: <https://www.home-assistant.io/common-tasks/os/>
- HACS Dashboard-Komponenten: <https://www.hacs.xyz/docs/use/repositories/type/dashboard/>
- Mushroom: <https://github.com/piitaya/lovelace-mushroom>
- Browser Mod: <https://github.com/thomasloven/hass-browser_mod>
- Auto-Entities: <https://github.com/thomasloven/lovelace-auto-entities>
- Bubble Card: <https://github.com/Clooos/Bubble-Card>
