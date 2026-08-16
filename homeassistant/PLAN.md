# Ausbauplan

Stand: 13. August 2026

## Projektauftrag

Die bestehende Home-Assistant-Instanz wird nicht nur bereinigt, sondern zu einer hochwertigen Smart-Home-Plattform ausgebaut. Technische Stabilität, hervorragende Dashboards, sinnvolle Automatisierung, professioneller Betrieb und hoher WAF sind gleichwertige Arbeitsstränge.

Die Arbeit erfolgt in vertikalen Paketen: Ein Bereich wird nicht erst vollständig technisch saniert und Monate später sichtbar verbessert. Sobald das notwendige Fundament steht, werden reale Dashboard- und Alltagsszenarien umgesetzt, getestet und verfeinert.

## Zielmeilensteine

1. **Gesunde Basis:** bekannte Fehler behoben, externes Backup und Restore-Weg bestätigt.
2. **Experience MVP:** neue Startansicht, Raum-Subview, Mobil- und Wandtablet-Prototyp auf echten Geräten.
3. **Family Release:** alle Kernräume, Hausmodi und relevanten Hinweise in einer konsistenten Oberfläche.
4. **WAF Release:** wichtigste Alltagsszenarien automatisiert und im Pilotbetrieb akzeptiert.
5. **Premium Release:** Energie, Medien, Sprache und kontextabhängige Erlebnisse auf hohem Niveau.

## Startfreigabe für Live-Änderungen

Ein Arbeitspaket ist erst **Ready**, wenn alle folgenden Punkte für seinen
konkreten Scope erfüllt sind:

1. Der authentifizierte, lesende Zugriff auf die aktuelle Home-Assistant-
   Instanz funktioniert über HA-MCP oder einen ausdrücklich gewählten
   API-/Proxmox-Ersatzweg.
2. Der Live-Zustand wurde im aktuellen Task neu erhoben. Dokumentierte Audits
   und Handoffs allein gelten nicht als Laufzeitbeleg.
3. Jede betroffene Entity, Automation, Dashboard-Ansicht, Integration und
   Gerätezuordnung ist als produktiv, historisch, Vorschlag oder Waisenkandidat
   eingeordnet.
4. Vor Entity-ID- oder Bereichsänderungen sind alle bekannten Verbraucher
   erfasst. Platzhalter oder nur vermutete Entity-IDs sind kein zulässiger
   Implementierungsinput.
5. Für das Paket stehen Sicherung, Rückweg, Stop-Bedingungen und die kleinste
   aussagekräftige Prüfung fest. Vor größeren Live-Änderungen ist ein aktuelles
   vollständiges Backup zu verifizieren.
6. Scope, erwartetes Ergebnis und Abnahme sind so konkret, dass keine
   zusätzliche Produkt- oder Betriebsentscheidung während der Änderung geraten
   werden muss.

Repository-Artefakte unter `dashboards/` und `automations/` sind bis zum
Live-Abgleich nach OQ-005 Referenz- beziehungsweise Vorschlagsdateien. Sie werden
nicht gesammelt importiert und nicht als Beleg für produktive Entity-IDs
verwendet. Für jedes übernommene Artefakt wird außerdem festgelegt, ob die
führende Konfiguration künftig in der Home-Assistant-UI/API oder als
dateibasierte YAML gepflegt wird und wie der geprüfte Stand ins Repository
zurückfließt.

Der aktuelle Readiness-Snapshot und die paketweise Freigabe stehen in
[READINESS.md](READINESS.md). Die drei ersten Pakete wurden am 3. August 2026
nach erfolgreichem Preflight durch genau drei Luna-Max-Subagents umgesetzt;
Home-Assistant-Schreibphasen liefen paketweise serialisiert. Das parallele
Dashboard, die kanonische Spülmaschinen-Fertiglogik und die einzelne
deaktivierte Heizungs-Entity sind live geprüft. Offen bleiben die reale
Companion-App-Abnahme, ein vollständiger Spülgang nach der Änderung und die
längere Heizungs-Logbeobachtung.

## Arbeitsstrang A – Stabilität und Betrieb

Ziel: Ein belastbares System, das Änderungen und Updates sicher verkraftet.

- automatische Sicherung auf ein Ziel außerhalb der Home-Assistant-VM sicherstellen;
- Restore-Ablauf dokumentieren und praktisch testen;
- Reparaturhinweise, Protokollfehler, Offline-Geräte und Datenbankentwicklung überwachen;
- Updateprozess mit Backup, Release-Note-Prüfung und Geräte-Kurztest festlegen;
- Apps, Integrationen und HACS-Komponenten in einem Erweiterungsregister führen;
- Admin-Dashboard für Updates, Backups, Batterien, Offline-Geräte und Systemzustand ausbauen.

### Aktueller Status

- Der Sungrow-Startblocker ist durch das Wechselrichter-Firmwareupdate beseitigt.
- Home Assistant, Supervisor und HAOS waren beim Health Check aktuell, gesund und unterstützt.
- Recorder-Datenbank und Proxmox-Ressourcen zeigen derzeit keinen kritischen Engpass.
- Die unsichere direkte Spülmaschinen-Automation ist reversibel deaktiviert;
  das Blueprint ist die einzige aktive Fertiglogik. Die ungenutzte fehlerhafte
  MQTT-Number von Florians Heizung ist in der Entity Registry deaktiviert.
- Offen sind die Ende-zu-Ende-Abnahme beim nächsten echten Spülgang und die
  längere Logbeobachtung der Heizungs-Entity.
- Alte Registry-Waisen und die Package-Einbindung von Sungrow werden kontrolliert später bereinigt.

**Abnahme:** Externes, aktuelles Backup; getesteter Restore; keine ungeklärte kritische Warnung; Kernsystem nach Update funktionsfähig.

## Arbeitsstrang B – Hausmodell und Datenqualität

Ziel: Eine verständliche semantische Basis für Dashboard, Assist und Automationen.

- Etagen `UG`, `EG`, `1. OG` und `2. OG` anlegen;
- Raumentscheidungen aus `ROOMS.md` umsetzen;
- `Hidden` vom künstlichen Bereich zum Label migrieren;
- Geräte raumweise prüfen und Infrastruktur bewusst kennzeichnen;
- Namen vereinheitlichen, ohne Entity-IDs unnötig zu ändern;
- vor Entity-ID-Änderungen alle Verbraucher suchen und danach auf alte Referenzen prüfen;
- Labels wie `Infrastruktur`, `Diagnose`, `Batterie`, `Wartung` und `Dashboard ausblenden` bei echtem Nutzen einführen.

Das minimale Hausmodell wird früh umgesetzt, weil Sections, Area Cards, dynamische Listen, Sprachsteuerung und Bereichsaktionen davon unmittelbar profitieren. Die vollständige Registry-Bereinigung blockiert den Dashboard-Prototyp nicht.

**Abnahme:** Physische Räume und Etagen sind eindeutig; Kernbereiche für den Prototyp besitzen korrekte Geräte und verständliche Namen; keine gebrochene Referenz.

## Arbeitsstrang C – Dashboard Experience

Ziel: Ein außergewöhnlich gutes, schnelles und konsistentes Bedienerlebnis.

### C1 – Nutzung und Zielgeräte

- die zehn häufigsten Aktionen und fünf größten Ärgernisse der Bewohner erfassen;
- Zielgeräte, Auflösungen und Bedienorte dokumentieren;
- die elf vorhandenen Dashboards nach Nutzung, Redundanz und übertragbarem Inhalt bewerten;
- einen repräsentativen Raum und die PV-/Energieansicht als Prototypumfang auswählen.

Der MVP-Rahmen ist in `EXPERIENCE.md` bestätigt: Wohnzimmer als Pilotraum,
Google Pixel 9 und Pixel 8a als primäre Zielgeräte, vorerst kein Wandtablet und
eine warme, ruhige, hochwertige Designrichtung. Weil die bisherige Nutzung zu
gering für eine belastbare Rangliste ist, wird die Erhebung der häufigsten
Aktionen als Hypothesentest im Prototyp durchgeführt und blockiert nicht dessen
ersten nativen Entwurf. Primärer Nutzungskanal ist die Home-Assistant-
Companion-App; der Browser bleibt Rückfall- und Diagnoseweg.

### C2 – Designsystem abgeschlossen, Umsetzung ausstehend

Das normative Ergebnis steht in
[DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md). Festgelegt sind Sections-Raster,
visuelle Tokens, Kartenrollen, Gesten, responsive Wireframes,
Informationsarchitektur, Migrationsmatrix, Qualitätsbudget und die disjunkten
Subagent-Pakete `D00` bis `D11`.

- Native Sections, Heading und Tile Cards bilden die Basis.
- Mushroom ist die einzige primäre Custom-Kartenfamilie.
- Power Flow Card Plus ist nur als Energie-Fachvisualisierung vorgesehen.
- Bubble Card, Card Mod, Auto-Entities und Browser Mod gehören nicht zur
  MVP-Basis; ein Wandtablet ist derzeit kein Zielgerät.
- Pixel 9, Pixel 8a, Desktop sowie Hell- und Dunkelmodus besitzen getrennte
  Abnahmekriterien.
- Dieser Designauftrag hat keine Dashboard-YAML und kein Live-Dashboard
  implementiert oder verändert.

### C3 – Family Release

- Startansicht „Zuhause“;
- konsistente Raum-Subviews;
- responsive Mobil- und Desktop-Ansichten; eine eigene Tablet-Ansicht erst bei
  vorhandenem Zielgerät;
- Klima-, Energie/PV-, Sicherheits-, Medien- und Haushaltsansichten nach tatsächlichem Bedarf;
- getrennte Administration;
- dokumentierte Custom-Abhängigkeiten und native Rückfallkarten;
- eine Woche Pilotbetrieb vor Ablösung bestehender Dashboards.

**Abnahme:** Die acht Aufgaben aus `EXPERIENCE.md` gelingen ohne Einweisung; Kernaktionen benötigen höchstens zwei Interaktionen; keine defekte Entity; Zielwert höchstens zwei Sekunden bis zur Bedienbarkeit im lokalen WLAN.

## Arbeitsstrang D – WAF-Automationen

Ziel: Home Assistant nimmt spürbar Arbeit ab und bleibt trotzdem vorhersehbar.

Priorisierte Kandidaten:

1. Haus verlassen und Nach Hause;
2. Guten Morgen und Gute Nacht;
3. adaptive Beleuchtung und Abendszenen;
4. Fenster in Verbindung mit Heizung/Klima;
5. Fertigmeldungen für Spülmaschine und weitere Haushaltsgeräte;
6. angenehme Beschattung nach Sonne, Temperatur und Anwesenheit;
7. relevante Sicherheits- und Störungsmeldungen;
8. PV-, Speicher-, Lade- und Verbrauchsoptimierung.

Bestehende 62 Automationen werden nach Zweck und Kritikalität gruppiert. Die nicht verfügbaren Automationen werden erklärt, migriert oder bewusst stillgelegt; nichts wird pauschal aktiviert oder gelöscht. Neue eingreifende Logik beginnt möglichst im Beobachtungs- oder Benachrichtigungsmodus.

Jede Automation erhält:

- einen verständlichen Zweck und eine kurze Beschreibung;
- passenden Modus (`single`, `restart`, `queued` oder `parallel`);
- manuelle Übersteuerung und sinnvolles Rückfallverhalten;
- Cooldown beziehungsweise Schutz gegen Wiederholungen;
- einen erfolgreichen Test und, bei kritischen Abläufen, geprüfte Traces.

**Abnahme:** Zwei Wochen Pilotbetrieb ohne wiederkehrende unerwünschte Eingriffe oder Benachrichtigungsflut; manuelle Bedienung bleibt wirksam.

## Arbeitsstrang E – Kuratierte Erweiterungen

Ziel: Apps und Extensions schaffen sichtbaren Mehrwert bei beherrschbarer Komplexität.

- vorhandene Apps und HACS-Komponenten inventarisieren;
- den festgelegten Frontend-Stack gemäß `DASHBOARD_DESIGN.md` paketweise
  umsetzen und abnehmen;
- Mushroom nur in seiner definierten Rolle und Power Flow Card Plus nur in der
  Energieansicht einsetzen;
- Browser Mod erst bei einem realen Wandtablet und Auto-Entities oder Card Mod
  nur über ein gesondertes Readiness-Paket bewerten;
- Matter Hub und gestoppte Matterbridge auf Überschneidung prüfen;
- Advanced SSH & Web Terminal für Wartung bewerten;
- optionale Kandidaten wie Music Assistant, adaptive Beleuchtung oder ApexCharts nur anhand realer Szenarien einführen;
- jede produktive Erweiterung mit Updateweg und Rückfalloption dokumentieren.

**Abnahme:** Keine unklare doppelte Funktion; keine ungepflegte kritische Abhängigkeit; Kernfunktionen bleiben mit nativen Mitteln erreichbar.

## Arbeitsstrang F – Premium-Ausbau

Ziel: Nach stabiler Family Release gezielt Funktionen mit besonderem Erlebniswert ergänzen.

- hochwertige Multiroom-Mediensteuerung;
- Assist/Sprachsteuerung für wenige, gut benannte Kernaktionen;
- kontextabhängige Tablet-Pop-ups und Navigation;
- weitergehende PV-, Speicher- und Verbrauchsoptimierung;
- persönliche, aber wartbare Ansichten;
- zusätzliche Komfortszenen für Gäste, Film, Urlaub und Jahreszeiten.

Premium-Funktionen werden einzeln auf Nutzen, Zuverlässigkeit und Akzeptanz geprüft. Showeffekte ohne dauerhaften Alltagswert werden nicht produktiv übernommen.

## Konsolidierung und Pflege

- alte Parallelstrukturen erst nach ausdrücklicher Abnahme archivieren oder entfernen;
- Abschlussinventur und Referenzsuche durchführen;
- Sicherung nach jedem größeren Release erstellen;
- monatliche Reparatur-, Backup- und Unavailable-Prüfung festlegen;
- Dashboard- und Automationsreview halbjährlich durchführen;
- HACS-/Custom-Komponenten vor größeren Core-Updates prüfen.

## Nächste Implementierungsfolge

### 0. Readiness-Snapshot – ausschließlich lesend

- authentifizierten HA-MCP-Zugriff mit einer Tool- und Live-Context-Abfrage
  nachweisen;
- Systemzustand, Reparaturhinweise, Backups, Apps/Integrationen,
  HACS-/Frontend-Komponenten, Etagen, Bereiche, Geräte, Entitäten,
  Automationen und Dashboards aktuell inventarisieren;
- für Spülmaschine und Florians Heizungs-Sollwert die betroffenen Entities,
  Quellen und Verbraucher vollständig erfassen, ohne sie zu ändern;
- die vorhandenen Repository-YAMLs gegen den Live-Bestand als produktiv,
  historisch oder Vorschlag klassifizieren;
- die vorläufigen Nutzungshypothesen aus `EXPERIENCE.md` für den Test in der
  Companion-App auf beiden Pixel-Geräten vorbereiten;
- aktuellen Backupstatus, externes Ziel und Restore-Nachweis erfassen.

**Abnahme:** Authentifizierte Live-Abfrage erfolgreich; OQ-005 ist für den Scope
des ersten Implementierungspakets geklärt; keine ungeprüfte Entity-ID im Paket;
Sicherung, Rückweg und Prüfplan sind dokumentiert; benötigte
Produktentscheidungen liegen vor.

**Status nach erneuter Prüfung am 13. August 2026:** Die technische
Live-Inventur und der wiederholte Preflight sind abgeschlossen.
Belegt sind ein gesunder Core 2026.8.1, gültige Konfiguration, das vollständige
lokale Backup `8b6738b7` von heute sowie der im Task geladene Community-MCP
8.2.0. Ein paketfremder Reparaturhinweis verlangt nach einem HACS-Update von
`ha_washdata` einen Neustart; er wird in diesem Paket nicht verändert.
Dashboard und Florians Heizung waren fachlich
Ready. Für die Spülmaschine war ein produktiver Nous-Leistungssensor belegt;
die direkte alte Automation hatte beim Wiederverbinden nachweislich falsch
ausgelöst. Die zustandsbehaftete Blueprint-Automation ist nun die einzige
aktive kanonische Logik; die Fertigmeldung geht ausdrücklich an Pixel 9 und
Pixel 8a. Damit sind alle drei Pakete umgesetzt. Luna Max war mit Reasoning
`max` tatsächlich
auswählbar; genau drei entsprechende Subagents wurden eingesetzt. Details,
Sicherungen, Rückwege und offene Prüfungen stehen in
[READINESS.md](READINESS.md).

### 1. Health-Check-Restpunkte – erster Scope umgesetzt

- direkte unsichere Spülmaschinen-Automation ist stillgelegt, Blueprint ist die
  einzige aktive Fertiglogik und der Threshold-Helper ist bereinigt;
- ungenutzte fehlerhafte MQTT-Number von Florians Heizung ist reversibel
  deaktiviert; Climate-Entity und Sollwert blieben unverändert;
- externes Backupziel und Restore-Status verifizieren.

Vor dem Eingriff werden die beiden Automationen und alle weiteren Verbraucher
exportiert beziehungsweise lesend erfasst. Nach der Änderung folgen mindestens
Home-Assistant-Konfigurationsprüfung, Referenzsuche, Logprüfung und ein
kontrollierter Funktions- oder Trace-Test. Das gewünschte Verhalten für den
Heizungswert ist bestätigt: Die optionale Timer-Funktion wird nicht genutzt.
Freigegeben und umgesetzt wurde nur das Deaktivieren dieser einzelnen Entity,
nicht eine Änderung an Quelle, Grenzwert, Climate-Entity oder Solltemperatur.

### 2. Minimales Hausmodell für die neue UX

- Etagen und beschlossene Raumumbenennungen umsetzen;
- `Klo` anlegen und `Hidden`-Migration vorbereiten;
- einen repräsentativen Raum vollständig für den Dashboard-Prototyp bereinigen.

Dieses Paket ändert keine Entity-ID beiläufig. Vor der `Hidden`-Migration wird
die vollständige aktuelle Geräte- und Bereichszuordnung gesichert; der Bereich
wird erst entfernt, wenn jedes produktive Gerät einen bestätigten physischen
Raum oder eine bewusst dokumentierte Infrastrukturzuordnung besitzt.

### 3. Experience MVP – nativer Hybridstand umgesetzt

- Zielgeräte und häufigste Familienaktionen erfassen;
- neues paralleles Dashboard mit Sections anlegen;
- Startansicht, einen Raum, Aufmerksamkeitshinweise und PV-Kompaktstatus mit echten Entitäten prototypisieren;
- native Karten plus Mushroom testen und eine kleine Bubble-Card-Variante nur bei erkennbarem Mehrwert gegenüberstellen;
- WAF-Test mit einer nicht administrierenden Person durchführen.

`Zuhause Beta` verwendet native Sections, Tiles, Shortcut-Navigation und
zustandsabhängige Visibility. Die Startansicht zeigt Klima und Spülmaschine
kompakt, danach Klima-Steuerung, Wohnzimmer-Ziel und Sonos. Das Wohnzimmer ist
eine Subview; inaktive Medien bleiben kompakt, aktive Sonos-Wiedergabe wird
prominent und der aktuell `unavailable` gemeldete LG-TV ausgeblendet. Der Stand
mit Config-Hash `734e0db14fc81c91` wurde im Browser auf den
Viewport-Abmessungen von Pixel 9 und Pixel 8a ohne horizontalen Überlauf
geprüft. Die reale Companion-App-Abnahme sowie Hell-/Dunkelmodus bleiben offen.
Mushroom ist installiert, für diesen Stand aber bewusst nicht funktionskritisch;
eine Bubble-Card-Variante wird nur bei später belegtem Mehrwert ergänzt.

Damit wird das gewünschte hohe Niveau früh sichtbar, während die technische Bereinigung in überprüfbaren Paketen weiterläuft.
