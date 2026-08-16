# Erlebnis-, Dashboard- und WAF-Konzept

Stand: 3. August 2026

## 1. Produktziel

Home Assistant soll sich wie ein gut gestaltetes Haushaltsprodukt anfühlen: schnell erfassbar, verlässlich, angenehm und im Alltag unauffällig hilfreich. Die Oberfläche zeigt nicht alles, was technisch messbar ist, sondern das, was gerade eine Entscheidung oder Handlung unterstützt.

Die Dashboards beantworten in wenigen Sekunden drei Fragen:

1. Ist zu Hause alles in Ordnung?
2. Was braucht gerade Aufmerksamkeit?
3. Welche typische Aktion möchte ich jetzt auslösen?

## 2. Vier klar getrennte Oberflächen

| Oberfläche | Zweck | Inhalt |
|---|---|---|
| Zuhause | gemeinsame Alltagssteuerung | Hausstatus, Hinweise, Szenen, Räume, aktive Vorgänge |
| Mobil | schnelle Bedienung unterwegs | Haus verlassen/ankommen, Warnungen, Zugang, wichtigste Räume |
| Wandtablet | gemeinsame, sofortige Bedienung | große Aktionen, Räume, Klima, Medien, kontextbezogene Pop-ups |
| Administration | Wartung und Diagnose | Updates, Reparaturen, Offline-Geräte, Batterien, Backups, Systemzustand |

Technische Diagnose wird nicht in das Familien-Dashboard gemischt. Smartphone und Wandtablet erhalten eigene, auf das Gerät zugeschnittene Ansichten; ein Desktop-Layout wird nicht nur verkleinert.

### Bestätigter MVP-Rahmen

Stand: 2. August 2026

- Der erste vollständig ausgearbeitete Pilotraum ist das Wohnzimmer.
- Primäre Zielgeräte sind ein Google Pixel 9 und ein Google Pixel 8a.
- Ein Wandtablet ist derzeit nicht vorhanden. Eine eigene Tablet-Ansicht und
  Kiosk-/Browser-Mod-Entscheidungen sind deshalb kein Bestandteil des ersten
  MVP, die Architektur soll eine spätere Ergänzung aber nicht verbauen.
- Die visuelle Richtung ist warm, ruhig und hochwertig. Zustandsklarheit,
  Lesbarkeit und Geschwindigkeit bleiben wichtiger als Dekoration.
- Die Smartphones werden primär über die Home-Assistant-Companion-App genutzt.
  Ein mobiler Browser bleibt nur Rückfall- und Diagnoseweg.

Da Home Assistant bisher zu wenig genutzt wird, lassen sich häufigste Aktionen
und Ärgernisse noch nicht belastbar aus Gewohnheiten ableiten. Der erste
Prototyp arbeitet deshalb mit fünf ausdrücklich vorläufigen Nutzungshypothesen:

1. im Wohnzimmer eine Lichtstimmung wählen;
2. offene Fenster beziehungsweise einen relevanten Ausnahmezustand erkennen;
3. die Raumtemperatur verstehen und ändern;
4. aktive Medien erkennen und pausieren;
5. eine eindeutige Aktion wie `Alles aus` oder `Gute Nacht` auslösen.

Diese Hypothesen werden nicht als bestätigte Anforderungen behandelt. Eine
kurze unmoderierte Bedienprobe auf beiden Pixel-Geräten entscheidet, welche
Aktionen tatsächlich auf die Startansicht gehören und welche Reibungspunkte
behoben werden müssen.

## 3. Dashboard-Architektur

### Technische Basis

- moderne Home-Assistant-Sections als responsives Raster;
- native Tile-, Heading-, Area-, Badge- und Conditional-Funktionen als stabiles Fundament;
- Subviews für Räume und Funktionen;
- Sichtbarkeitsregeln für kontextabhängige Inhalte;
- genau eine primäre Custom-Card-Familie im Familien-Dashboard;
- Custom CSS nur zentral und nachvollziehbar.

Für die neue Oberfläche sind native Karten plus Mushroom als einzige primäre
Custom-Kartenfamilie festgelegt. Spezialisierte Visualisierungen dürfen nur in
der zugehörigen Funktionsansicht eingesetzt werden. Bubble Card bleibt ein
möglicher Gegenprototyp, falls die reale Geräteabnahme einen konkreten,
anderweitig nicht lösbaren Bediennachteil zeigt. Die verbindlichen
Implementierungsregeln stehen in [DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md).

### Startansicht „Zuhause“

Die Reihenfolge orientiert sich an Relevanz statt Gerätedomänen:

1. **Hausstatus:** Anwesenheit, Hausmodus, Wetterlage und ein klarer Gesamtzustand.
2. **Aufmerksamkeit:** nur aktive Ausnahmen wie offene Fenster, Wasser/Rauch, niedrige Batterie, gestörtes Gerät oder ungewöhnlich lange laufender Verbraucher.
3. **Szenen:** Guten Morgen, Haus verlassen, Nach Hause, Abend, Alles aus und Gute Nacht.
4. **Räume:** kompakte Navigation mit Licht-, Temperatur- und Fensterstatus.
5. **Aktiver Kontext:** Medien, Spülmaschine, Wäsche, Saugroboter, PV/Laden oder Timer nur während sie relevant sind.

Ein Grundriss kann später als Zusatzansicht entstehen, wird aber nicht die einzige oder primäre Navigation.

### Raum-Subviews

Jeder häufig genutzte Raum folgt derselben Reihenfolge:

1. Licht und Raumszenen;
2. Klima, Luftqualität und Fenster;
3. Beschattung;
4. aktive Medien;
5. weitere Geräte;
6. Verlauf und Diagnose nur auf Abruf.

Die meistgenutzte Aktion darf direkt auf der Raumkarte liegen. Details öffnen sich über eine konsistente Geste oder einen klaren Detailknopf.

### Funktionsansichten

- **Klima:** Soll/Ist, Fensterstatus, Luftfeuchte und nur entscheidungsrelevante Trends.
- **Energie/PV:** aktuelle Energieflüsse, Tages- und Monatswerte, große Verbraucher und verständliche Optimierungshinweise.
- **Sicherheit:** Türen/Fenster, Rauch/Wasser, gegebenenfalls Schloss, Alarm und Kameras.
- **Medien:** aktive Wiedergabe, Favoriten, Raumwahl und Lautstärke.
- **Haushalt:** Spülmaschine, Wäsche, Kalender, Müll und weitere verlässliche Alltagssignale.

## 4. Designsystem

Die normative Vorgabe für Raster, Kartenrollen, Farben, Größen, Gesten,
Subagent-Pakete und Abnahme steht in
[DASHBOARD_DESIGN.md](DASHBOARD_DESIGN.md). Für das Produkterlebnis gelten
zusätzlich diese Grundsätze:

- ein helles und ein dunkles Theme mit identischer Zustandslogik;
- eine primäre Akzentfarbe sowie feste Farben für Erfolg, Warnung und Fehler;
- einheitliche Abstände, Radien, Kartenhöhen und Icon-Zuordnung;
- kurze deutsche Bezeichnungen ohne technische Entity-Namen;
- Zustand immer durch Text/Symbol und nicht nur durch Farbe;
- Animation nur als dezente Rückmeldung, nicht als Selbstzweck;
- Tippen führt die sichere Standardaktion aus, langes Drücken öffnet Details;
- kritische oder schwer rückgängig zu machende Aktionen werden bestätigt.

## 5. WAF als messbare Anforderung

WAF bedeutet in diesem Projekt:

- Alltagsaktionen gelingen ohne Einweisung;
- häufige Aufgaben benötigen höchstens zwei Interaktionen;
- Automationen sind vorhersehbar und respektieren manuelle Änderungen;
- physische Schalter bleiben sinnvoll nutzbar;
- Benachrichtigungen sind selten, relevant und direkt handlungsfähig;
- niemand muss Administrationswissen besitzen, um Licht, Klima oder Szenen zu bedienen;
- neue Komfortfunktionen sparen mehr Aufwand, als sie durch Pflege erzeugen.

### Abnahmeszenarien

Eine nicht administrierende Person erledigt ohne Hilfe:

1. im Wohnzimmer eine gewünschte Lichtstimmung aktivieren;
2. beim Verlassen alle relevanten Verbraucher ausschalten;
3. erkennen, welches Fenster noch offen ist;
4. die gewünschte Raumtemperatur ändern;
5. aktive Medien pausieren;
6. den Zustand der Spülmaschine verstehen;
7. die Gute-Nacht-Szene auslösen;
8. erkennen, ob PV, Speicher und größere Verbraucher plausibel arbeiten.

Ziel: acht von acht Aufgaben beim ersten Versuch, überwiegend mit einer und nie mit mehr als zwei Interaktionen.

## 6. Automationsprinzipien

- Szenen und Hausmodi stehen vor Gerätemikromanagement.
- Neue eingreifende Automationen laufen zunächst beobachtend oder nur meldend.
- Jede Automation besitzt eine klare manuelle Übersteuerung.
- Meldungen enthalten Ursache und sinnvolle Aktion statt nur einen Messwert.
- Cooldowns und Zeitfenster verhindern Wiederholungen und Flattern.
- Familienrelevante Automationen erhalten eine kurze, verständliche Beschreibung.

Besonders WAF-starke Kandidaten sind adaptive Beleuchtung, Haus-verlassen/Nach-Hause, Morgen/Nacht, Fenster-Heizungs-Logik, Fertigmeldungen für Haushaltsgeräte, angenehme Beschattung sowie kontextbezogene Energiehinweise.

## 7. Umgang mit den bestehenden Dashboards

Die elf Bestandsdashboards und das parallele `Zuhause Beta` werden nicht
pauschal gelöscht. Sie werden nach Nutzung, Zielgruppe, Redundanz, defekten
Referenzen und übertragbarem Inhalt bewertet.

- `Administration` bleibt als technische Ausgangsbasis.
- `PV` und `Klima` liefern fachliche Inhalte für neue Funktionsansichten.
- `Wohnzimmer`, `Schlafzimmer` und `Draussen` liefern raumspezifische Anwendungsfälle.
- `Test` dient nur befristet als Experimentierfläche.
- `Dwains Dashboard`, `Karte`, die beiden Übersichten und weitere Parallelstrukturen werden erst nach erfolgreicher Abnahme archiviert oder entfernt.

Der neue Prototyp entsteht parallel. So wird das Qualitätsziel früh sichtbar, ohne die bestehende Bedienung zu gefährden.

## 8. Performance- und Qualitätsbudget

- Zielwert im lokalen WLAN: höchstens zwei Sekunden bis zur nutzbaren Startansicht.
- Keine defekte oder dauerhaft nicht verfügbare Entity im Familien-Dashboard.
- Keine dauerhaften Fehler in Browserkonsole oder Home-Assistant-Protokoll durch Dashboard-Komponenten.
- Maximal eine primäre Custom-Card-Familie.
- Jede Custom-Komponente besitzt Registereintrag, Updateweg und Rückfalloption.
- Änderungen werden zuerst auf Pixel 9 und Pixel 8a geprüft; eine spätere
  Wandtablet-Ansicht erhält eine eigene Abnahme.
- Nach Home-Assistant- und HACS-Updates erfolgt ein Kurztest der Kernaktionen.
