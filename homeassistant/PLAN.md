# Ausbauplan

Stand: 17. Juli 2026

## Projektauftrag

Die bestehende Home-Assistant-Instanz wird nicht nur bereinigt, sondern zu einer hochwertigen Smart-Home-Plattform ausgebaut. Technische Stabilität, hervorragende Dashboards, sinnvolle Automatisierung, professioneller Betrieb und hoher WAF sind gleichwertige Arbeitsstränge.

Die Arbeit erfolgt in vertikalen Paketen: Ein Bereich wird nicht erst vollständig technisch saniert und Monate später sichtbar verbessert. Sobald das notwendige Fundament steht, werden reale Dashboard- und Alltagsszenarien umgesetzt, getestet und verfeinert.

## Zielmeilensteine

1. **Gesunde Basis:** bekannte Fehler behoben, externes Backup und Restore-Weg bestätigt.
2. **Experience MVP:** neue Startansicht, Raum-Subview, Mobil- und Wandtablet-Prototyp auf echten Geräten.
3. **Family Release:** alle Kernräume, Hausmodi und relevanten Hinweise in einer konsistenten Oberfläche.
4. **WAF Release:** wichtigste Alltagsszenarien automatisiert und im Pilotbetrieb akzeptiert.
5. **Premium Release:** Energie, Medien, Sprache und kontextabhängige Erlebnisse auf hohem Niveau.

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
- Offen sind die defekten Spülmaschinen-Trigger und der ungültige MQTT-Sollwert von Florians Heizung.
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

### C2 – Designsystem und Prototyp

- Sections-basiertes Raster, Themes, Farben, Abstände, Icons und Gesten festlegen;
- neue Startansicht parallel zum Bestand aufbauen;
- native Tile Cards plus Mushroom auf Smartphone und Wandtablet testen;
- bei Bedarf einen begrenzten Bubble-Card-Gegenprototyp erstellen;
- eine primäre Kartenfamilie auswählen;
- Browser Mod beziehungsweise Kiosk-Strategie für das Wandtablet testen;
- dynamische Aufmerksamkeitshinweise mit Conditional Cards oder Auto-Entities umsetzen.

### C3 – Family Release

- Startansicht „Zuhause“;
- konsistente Raum-Subviews;
- separate Mobil- und Wandtablet-Ansichten;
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
- Frontend-Stack gemäß `EXTENSIONS.md` prototypisch bewerten;
- Mushroom versus Bubble Card auf realen Geräten entscheiden;
- Browser Mod, Auto-Entities und Card Mod nur für klar definierte Rollen einsetzen;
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

## Die nächsten drei Arbeitspakete

### 1. Health-Check-Restpunkte

- aktuelle Leistungs-Entity der Spülmaschine bestimmen und beide defekten Trigger korrigieren oder bestätigte Waisen stilllegen;
- Ursache des MQTT-Werts `0` für Florians Heizungs-Sollwert klären;
- externes Backupziel und Restore-Status verifizieren.

### 2. Minimales Hausmodell für die neue UX

- Etagen und beschlossene Raumumbenennungen umsetzen;
- `Klo` anlegen und `Hidden`-Migration vorbereiten;
- einen repräsentativen Raum vollständig für den Dashboard-Prototyp bereinigen.

### 3. Experience MVP starten

- Zielgeräte und häufigste Familienaktionen erfassen;
- neues paralleles Dashboard mit Sections anlegen;
- Startansicht, einen Raum, Aufmerksamkeitshinweise und PV-Kompaktstatus mit echten Entitäten prototypisieren;
- native Karten plus Mushroom testen und eine kleine Bubble-Card-Variante nur bei erkennbarem Mehrwert gegenüberstellen;
- WAF-Test mit einer nicht administrierenden Person durchführen.

Damit wird das gewünschte hohe Niveau früh sichtbar, während die technische Bereinigung in überprüfbaren Paketen weiterläuft.
