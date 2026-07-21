# Erlebnis-, Dashboard- und WAF-Konzept

Stand: 17. Juli 2026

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

## 3. Dashboard-Architektur

### Technische Basis

- moderne Home-Assistant-Sections als responsives Raster;
- native Tile-, Heading-, Area-, Badge- und Conditional-Funktionen als stabiles Fundament;
- Subviews für Räume und Funktionen;
- Sichtbarkeitsregeln für kontextabhängige Inhalte;
- genau eine primäre Custom-Card-Familie im Familien-Dashboard;
- Custom CSS nur zentral und nachvollziehbar.

Für den ersten Prototyp werden native Karten plus Mushroom bevorzugt. Bubble Card ist eine alternative Pilotvariante, nicht eine zweite flächendeckende Kartenwelt. Die Auswahl fällt nach einem Test auf den realen Zielgeräten.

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

Vor dem flächigen Ausbau werden feste Regeln beschlossen:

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

## 7. Umgang mit den elf bestehenden Dashboards

Die bestehenden Dashboards werden nicht pauschal gelöscht. Sie werden nach Nutzung, Zielgruppe, Redundanz, defekten Referenzen und übertragbarem Inhalt bewertet.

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
- Änderungen werden zuerst in einer Testansicht auf Smartphone und Wandtablet geprüft.
- Nach Home-Assistant- und HACS-Updates erfolgt ein Kurztest der Kernaktionen.
