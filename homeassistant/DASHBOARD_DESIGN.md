# Verbindliches Dashboard-Designsystem

Stand: 13. August 2026

Dieses Dokument ist die normative Vorgabe für neue und überarbeitete
Home-Assistant-Dashboards dieses Projekts. `EXPERIENCE.md` beschreibt das
gewünschte Erlebnis; diese Datei übersetzt es in eine von Menschen und
Subagents reproduzierbar umsetzbare Oberfläche.

Die Vorgabe gilt zunächst für die parallele neue Oberfläche. Bestehende
Dashboards bleiben bis zur dokumentierten Geräteabnahme und Freigabe als
Rückfallweg erhalten. Interne `.storage`-Dateien werden niemals direkt
bearbeitet.

## 1. Verbindliche Systementscheidung

| Ebene | Vorgabe | Begründete Ausnahme |
|---|---|---|
| Layout | native `sections`-Views | `panel` nur für Karte, Kamera oder eine einzelne Vollbildvisualisierung |
| Überschriften | native `heading`-Cards | keine |
| Bedienkarten | native `tile`-Cards | Mushroom nur für Navigation, Szenen und zusammengesetzten Status |
| Navigation | Subviews und `shortcut`-/Mushroom-Karten | ein separates Admin-Dashboard |
| Sichtbarkeit | native `visibility` oder `conditional` | Auto-Entities erst nach eigenem Readiness-Paket |
| Primäre Custom-Familie | Mushroom 5.2.2 | keine zweite allgemeine Kartenfamilie |
| Fachvisualisierung | höchstens eine Spezialkarte pro Funktionsansicht | aktuell bevorzugt Power Flow Card Plus für Energie |
| Styling | native Theme-Variablen und Section-Hintergründe | kein verteiltes CSS; Card Mod ist nicht Bestandteil der Basis |

Bubble Card, Button Card, Layout Card und ein eigenes Inline-CSS-Modul gehören
nicht zum Standard. Sie dürfen nur nach einem dokumentierten Gegenprototyp mit
messbarem Bediengewinn eingeführt werden. Helios, Energy Sankey und Weather
Chart bleiben verfügbare Fachmodule, werden aber nicht parallel auf dieselbe
Aufgabe angesetzt.

## 2. Oberflächen und Informationsarchitektur

### 2.1 Familienoberfläche `Zuhause`

Die Familienoberfläche ist mobile-first und enthält höchstens vier sichtbare
Haupt-Views:

1. `Zuhause` – Status, aktive Ausnahmen, häufige Aktionen und Raumnavigation;
2. `Klima` – verständliche Soll-/Ist-Werte und relevante Fensterzustände;
3. `Energie` – Energiefluss, Tageswerte und aktive große Verbraucher;
4. `Haushalt` – laufende oder fertige Haushaltsgeräte und verlässliche Termine.

Räume sind Subviews und belegen keine dauerhaften Tabs. Die erste Ausbaustufe
enthält nur Räume mit live bestätigten Entitäten. Ein Subview setzt immer
`subview: true` und einen expliziten `back_path` auf die aufrufende View.

### 2.2 Administration

Technik, Updates, Backups, Batterien, Offline-Geräte, Logs und Diagnose bleiben
in einem getrennten Dashboard mit `require_admin: true`. Familienkarten dürfen
keine Diagnose-Entities oder Wartungsaktionen enthalten.

### 2.3 Bestehende Spezialoberflächen

Karte und fachlich ergiebige Alt-Dashboards bleiben während der Migration
lesbare Quellen. Sie werden weder automatisch übernommen noch gelöscht. Erst
eine dokumentierte Nutzungsauswertung und die erfolgreiche Abnahme des
Nachfolgers erlauben das Ausblenden aus der Sidebar; Löschen ist ein eigener
Auftrag.

## 3. Visuelle Tokens

Die Oberfläche verwendet die Home-Assistant-Typografie und funktioniert im
System-Hell- und -Dunkelmodus. Farbe unterstützt den Zustand, ersetzt aber nie
Text oder Symbol.

| Token | Wert | Einsatz |
|---|---|---|
| `accent-warm` | `#A86F52` | Zuhause, Szenen, aktive Navigation |
| `surface-warm` | `#8F6B54` bei 8 % | ruhige Familienabschnitte |
| `surface-neutral` | `#64748B` bei 7 % | Status- und Übersichtsabschnitte |
| `state-ok` | Grün / `#4F7A65` | ausdrücklich guter Zustand |
| `state-info` | Blau / `#527A9A` | Information oder aktiver neutraler Vorgang |
| `state-warning` | Amber / `#A56F2B` | Aufmerksamkeit erforderlich |
| `state-critical` | Rot / `#B55454` | Fehler, Gefahr oder sofortige Handlung |
| `state-inactive` | Grau | aus, nicht aktiv oder bewusst nicht verfügbar |

Regeln:

- Eine View verwendet höchstens zwei Section-Hintergrundfarben.
- Section-Hintergründe bleiben zwischen 6 und 10 Prozent Deckkraft.
- Karten erhalten keine individuellen Hintergrundfarben, wenn der Zustand
  bereits über die native Kartenfarbe verständlich ist.
- Keine Emojis in Titeln, Namen oder Statuszeilen; Material-Design-Icons bilden
  die gemeinsame Bildsprache.
- Icons bleiben domänennah: Haus `mdi:home-heart`, Raum `mdi:sofa`/`mdi:bed`,
  Klima `mdi:thermostat`, Energie `mdi:home-lightning-bolt`, Haushalt
  `mdi:dishwasher`/`mdi:washing-machine`, Administration `mdi:cog-outline`.

## 4. Raster und Größen

Jede Section nutzt das native 12-Spalten-Raster. `layout_options`, Masonry und
verschachtelte Horizontal-/Vertical-Stacks werden in neuen Views nicht
verwendet.

| Element | `grid_options.columns` | `rows` | Regel |
|---|---:|---:|---|
| Title-/Subtitle-Heading | 12 | `auto` | immer erstes Element einer Section |
| kompakter Status oder Navigation | 6 | 1 | zwei Karten pro Telefonzeile |
| Tile ohne Feature | 6 | 1 | Name und Zustand müssen vollständig lesbar sein |
| Tile mit einem Feature | 12 | 2 | auf Telefon volle Breite |
| Medien-/Klima-Tile mit mehreren Features | 12 | 3 | nur in Raum- oder Funktionsview |
| Hinweis-/Markdown-Karte | 12 | `auto` | kurz, handlungsorientiert |
| Graph oder Energiefluss | `full` | 4 bis 6 | nie in eine halbe Telefonbreite quetschen |

`max_columns` ist für die Startansicht 3, für Raum- und Funktionsviews 3 und
für Administration 4. Auf Telefonen muss jede View ohne horizontales Scrollen
auf eine Section-Spalte kollabieren. `column_span` wird nur eingesetzt, wenn
die Karte sowohl im breiten Raster als auch nach dem Kollabieren verständlich
bleibt.

## 5. Kartenmuster

### 5.1 Überschrift

Jede Section beginnt mit genau einer Heading Card. Die Hauptzeile besteht aus
höchstens drei Wörtern. Eine Subtitle-Heading ist nur für eine konkrete
Einordnung oder Einschränkung erlaubt; ein Slogan wird nicht auf jeder View
wiederholt.

### 5.2 Status und Aufmerksamkeit

- Die Startansicht zeigt nur aktive Ausnahmen. Eine leere Warnsektion wird
  vollständig ausgeblendet.
- Ein Hinweis nennt Zustand und nächste sinnvolle Aktion, zum Beispiel
  `Küchenfenster offen · vor dem Verlassen schließen`.
- `unknown` und `unavailable` werden unterschieden. Eine erwartbar
  ausgeschaltete Komponente darf als inaktiv erscheinen; ein unerwarteter
  Ausfall gehört in Aufmerksamkeit oder Administration.
- Dauerhaft defekte oder unbestätigte Entitäten werden nicht eingebaut.

### 5.3 Steuerung

- Native Tiles sind der Standard für Licht, Schalter, Klima, Cover und Medien.
- Features stehen direkt auf der Karte, wenn sie die häufigste Aktion ohne
  Detaildialog ermöglichen.
- Mushroom Template Cards dienen ausschließlich einer klaren Navigation,
  Szenenaktion oder einem zusammengesetzten, textlich erklärten Status.
- Eine Fachkarte darf Daten erklären, aber keine parallele zweite
  Bedienlogik für dieselbe Entität erzeugen.

### 5.4 Aktionen und Gesten

| Element | Tippen | Langes Drücken |
|---|---|---|
| einfacher Schalter/Licht | sichere Standardaktion | `more-info` |
| Klima/Medien/Cover | `more-info` oder native Feature-Bedienung | `more-info` |
| Raum-/Funktionsnavigation | `navigate` | keine versteckte Aktion |
| Szene/Routine | `perform-action` | `more-info`, falls eine Entity existiert |
| kritische Aktion | Bestätigungsdialog vor `perform-action` | keine Umgehung |

Doppeltippen wird nicht verwendet. Navigation und sicherheitsrelevante Aktionen
dürfen nie dieselbe Geste teilen.

## 6. Inhaltsmuster je View

### Startansicht

1. kompakter Hausstatus mit Wetter und Anwesenheit, soweit live bestätigt;
2. ausschließlich aktive Aufmerksamkeitshinweise;
3. höchstens vier häufige Szenen oder Routinen;
4. Raumnavigation in einem 2er-Raster;
5. aktive Medien, Geräte oder Energieereignisse nur bei Relevanz.

Die Startansicht enthält höchstens 16 Karten einschließlich Headings und keine
Historiengraphen. Die erste Bildschirmhöhe soll Status, Aufmerksamkeit und
mindestens zwei Kernaktionen enthalten.

### Raum-Subview

1. Licht und Raumszenen;
2. Klima und Fenster;
3. Beschattung;
4. aktive Medien;
5. weitere häufig bediente Geräte;
6. Verlauf nur in einem nachgeordneten Detail-Subview.

Fehlt eine Kategorie im realen Raum, entfällt der Abschnitt vollständig. Es
gibt keine Platzhalterkarten.

### Energie

1. aktueller Energiefluss;
2. drei bis vier entscheidungsrelevante Tages-KPIs;
3. Speicher und Laden;
4. aktive große Verbraucher;
5. historische Analyse in Subviews.

Technische Wechselrichterwerte, Phasen und Register gehören in einen
Diagnose-Subview oder in Administration.

### Administration

1. Reparaturen und nicht verfügbare Kernkomponenten;
2. Backups und Updates;
3. Batterien und Wartung;
4. Systemzustand und Logs;
5. Integrationsdetails.

Warnungen werden nach Handlungsbedarf sortiert, nicht nach Domain.

## 7. Benennung und Sprache

- Sichtbare Texte sind kurz, deutsch und frei von Entity-IDs.
- Gerätenamen enthalten den Raum nur, wenn er zur Unterscheidung nötig ist.
- Einheiten stehen im Zustand, nicht im Kartennamen.
- `An`, `Aus`, `Offen`, `Geschlossen`, `Läuft`, `Fertig`, `Nicht verfügbar`
  und `Prüfen` werden konsistent verwendet.
- Technische Abkürzungen erscheinen nur in Fachviews und werden beim ersten
  Auftreten verständlich benannt.

## 8. Agentenvertrag für ein Umsetzungspaket

Jeder Subagent erhält genau eine View oder ein Dashboard und einen disjunkten
Datei-/Schreibbereich. Ein Paket ist erst schreibbereit, wenn der Agent folgende
Punkte belegt hat:

1. aktuelle Dashboard-Konfiguration und `config_hash` frisch gelesen;
2. jede neue Entity live gesucht, Zustand und Zweck geprüft;
3. vorhandene Verbraucher und die fachlich maßgebliche Altkarte erfasst;
4. installierte Custom-Komponente und Resource geprüft;
5. Ziel-View, Rückweg und Stop-Bedingungen benannt;
6. keine offene Produktentscheidung im zugewiesenen Paket.

Implementierungsregeln:

- Nur Home-Assistant-API/MCP verwenden, nie `.storage` direkt.
- Bestehende Dashboards nicht löschen oder stillschweigend übernehmen.
- Neue Ansichten zuerst parallel erstellen; Live-Schreibphasen mehrerer Agents
  werden serialisiert.
- Für Updates Optimistic Locking mit dem frisch gelesenen `config_hash`
  verwenden.
- Entity-IDs niemals raten und keine nicht verfügbare Entität durch einen
  statischen Platzhalter kaschieren.
- Ein Agent darf die verbindlichen Tokens, Gesten und Kartenrollen nicht lokal
  neu definieren.

Pflichtübergabe eines Subagents:

| Feld | Inhalt |
|---|---|
| Scope | Dashboard, View und ausdrücklich nicht geänderte Bereiche |
| Belege | gelesener Hash, verwendete Entity-IDs und Komponenten |
| Änderung | Views, Sections und besondere Interaktionen |
| Prüfung | API-Reread, Entity-Prüfung, Rendergrößen und Ergebnis |
| Rückweg | konkrete Wiederherstellung oder isoliertes Entfernen |
| Offen | Geräteabnahme, unbestätigte Zustände und verbleibende Risiken |

Stop-Bedingungen sind ein geänderter Config-Hash, eine fehlende Resource, eine
unerwartet nicht verfügbare Kern-Entity, eine API-/Frontend-Warnung, horizontaler
Überlauf, eine unklare kritische Aktion oder eine Abweichung von diesem Vertrag.

## 9. Abnahme und Qualitätsbudget

| Prüfung | Mindestumfang | Status vor Freigabe |
|---|---|---|
| statisch | YAML/JSON, vollständige Pfade, erlaubte Kartentypen | `PASS` |
| API | Speichern, frisches Reread, erwarteter Config-Hash | `PASS` |
| Referenzen | jede verwendete Entity existiert; bewusste Ausnahmen dokumentiert | `PASS` |
| Pixel 9 | 412 × 923 CSS-Pixel, keine horizontale Überläufe | `PASS` |
| Pixel 8a | 412 × 915 CSS-Pixel, keine horizontale Überläufe | `PASS` |
| Desktop | mindestens 1280 Pixel Breite, sinnvolle Reflow-Reihenfolge | `PASS` |
| Darstellung | Hell- und Dunkelmodus | `PASS` vor Family Release |
| Bedienung | echte Companion-App, Touch-Ziele und Zurück-Navigation | `PASS` vor Family Release |
| Alltag | acht Szenarien aus `EXPERIENCE.md` | `PASS` vor Ablösung des Bestands |

Ein Browser-Render belegt nicht die Companion-App. Ein Syntaxcheck belegt weder
korrekte Zustände noch verständliche Bedienung. Nicht ausgeführte Ebenen werden
als `NOT RUN` mit Restrisiko übergeben.

Aktueller Pilotstand vom 13. August 2026: statische Prüfung, API-Reread,
Referenzen sowie Browser-Render bei 412 × 923 und 412 × 915 CSS-Pixeln sind für
den Hybrid in `zuhause-beta` `PASS`. Desktop-Reflow, Hell-/Dunkelmodus, echte
Companion-App-Touchbedienung, Sonos während Wiedergabe und der verfügbare
LG-TV-Zweig sind `NOT RUN`.

## 10. Zielarchitektur und Wireframes

Die zwölf heutigen Oberflächen werden nicht als zwölf neu gestaltete
Dashboards fortgeführt. Das Ziel sind zwei klar getrennte Produkte:

```text
Zuhause (Familie)
├── Zuhause                 sichtbarer Haupt-View
├── Klima                   sichtbarer Haupt-View
├── Energie                 sichtbarer Haupt-View
├── Haushalt                sichtbarer Haupt-View
├── Raum: Wohnzimmer        Subview
├── Raum: Schlafzimmer      Subview
├── Raum: Garten            Subview
├── Energie: Analyse        Subview
└── Karte                   erst nach bestätigter Marker-Policy

Administration (geschützt)
├── Status
├── Wartung
├── Energie: Diagnose
├── Energie: EMS-Steuerung
└── Technische Links
```

Das Familien-Dashboard enthält keine Rohregister, Updates, Netzwerk-Schalter,
Firmwarestände oder gefährliche EMS-Bedienung. Das Admin-Dashboard wird bei
einer späteren Implementierung mit `require_admin: true` registriert.

### 10.1 Mobile Startansicht

```text
┌──────────────────────────────────┐
│ Zuhause                 Status   │  Heading + höchstens 3 Badges
├──────────────────────────────────┤
│ Aktive Aufmerksamkeit            │  nur sichtbar, wenn etwas zu tun ist
├────────────────┬─────────────────┤
│ Wohnzimmer     │ Schlafzimmer    │  Mushroom-Navigation, 6 Spalten
├────────────────┼─────────────────┤
│ Garten         │ weitere Räume   │  nur bestätigte Räume
├──────────────────────────────────┤
│ Aktiver Kontext                  │  Klima, Gerät, Medien oder Energie
├────────────────┬─────────────────┤
│ Klima          │ Haushalt        │  Funktionsnavigation
├────────────────┼─────────────────┤
│ Energie        │ Karte optional  │
└────────────────┴─────────────────┘
```

Auf der ersten Bildschirmhöhe stehen Gesamtzustand, aktive Aufmerksamkeit und
mindestens zwei sinnvolle Ziele. Ein Werbeslogan, leere Warnbereiche und
permanent inaktive Gerätekarten entfallen.

### 10.2 Raum-Subview

```text
┌──────────────────────────────────┐
│ ‹ Raumname              Status   │
├──────────────────────────────────┤
│ Licht / häufigste Raumaktion     │  entfällt ohne bestätigte Bedienbarkeit
├──────────────────────────────────┤
│ Klima und Fenster                │  volle Breite mit nativen Features
├──────────────────────────────────┤
│ Beschattung                      │  nur eindeutig zugeordnete Cover
├──────────────────────────────────┤
│ Aktive Medien                    │  nur verfügbar oder aktuell aktiv
└──────────────────────────────────┘
```

### 10.3 Energie

```text
┌──────────────────────────────────┐
│ Energie                  Status  │
├──────────────────────────────────┤
│ Aktueller Energiefluss            │  Power Flow Card Plus oder native Fallbacks
├────────────────┬─────────────────┤
│ Solar jetzt    │ Hausverbrauch   │
├────────────────┼─────────────────┤
│ Batterie       │ Netz            │
├──────────────────────────────────┤
│ Heute: Erzeugung · Bezug · Export│
├──────────────────────────────────┤
│ Aktive große Verbraucher         │
├──────────────────────────────────┤
│ Analyse öffnen                   │
└──────────────────────────────────┘
```

Phasen, MPPT, Firmware und EMS-Steuerung erscheinen nicht in diesem View.

### 10.4 Breites Layout

Ab etwa drei verfügbaren Section-Spalten bleibt die semantische Reihenfolge
erhalten:

| links | Mitte | rechts |
|---|---|---|
| Status und Aufmerksamkeit | Räume und Kernbedienung | aktiver Kontext und Funktionsziele |

Die Desktop-Anordnung ist keine zweite Informationsarchitektur. Beim
Kollabieren auf eine Telefonspalte bleibt genau diese Reihenfolge erhalten.

## 11. Migrationsmatrix des belegten Bestands

| Bestand | Belegter Charakter | Ziel im neuen Design | Spätere Behandlung |
|---|---|---|---|
| `zuhause-beta` | native Hybrid-Shell mit Startansicht und Wohnzimmer-Subview | Ausgangspunkt für die Familien-Shell | parallel weiterentwickeln; vor Geräteabnahme nicht ersetzen |
| `dashboard-wohnzimmer` | `original-states`, 112 Bereichs-Entities | kuratierter Wohnzimmer-Subview | nach Geräteabnahme aus Sidebar nehmen |
| `dashboard-schlafzimmer` | `original-states`, 69 Bereichs-Entities | kuratierter Schlafzimmer-Subview | fehlende Heizung nicht erfinden |
| `dashboard-draussen` | `original-states`, Outdoor plus Keller und historisches `roof` | Garten, Energie und Haushalt sauber trennen | nach getrennten Abnahmen aus Sidebar nehmen |
| `dashboard-klima` | Sections, aber Legacy-Karten und fehlende Entities | Familien-View `Klima` | Raum- und Technikwerte vorher trennen |
| `dashboard-pv` | drei dichte Legacy-Views mit 135 eindeutigen Entities | Energie, Analyse sowie Admin-Diagnose/EMS | kritische Steuerung nur geschützt übernehmen |
| `dashboard-ubersicht` | Familie, Updates, Technik und Energie gemischt | nur belegte Inhalte in passende Zielviews übernehmen | danach archivieren |
| `lovelace` / Default | automatische `original-states`-Übersicht | technischer Rückfallweg | nicht zur Designbasis machen |
| `dashboard-administration` | ungeschützte Markdown-Linkliste | geschütztes Admin-Dashboard | Links vor Übernahme einzeln prüfen |
| `dashboard-test` | automatische `areas`-Strategie | zeitlich begrenzte Experimentierfläche | nach Designpilot aus Sidebar nehmen |
| `map` | automatische Kartenstrategie | explizite Karte mit Allowlist | Marker-Policy zuerst entscheiden |
| `dwains-dashboard` | zweite automatische Custom-UI-Welt | keine Zielrolle | nach Family-Release archivieren |

`archivieren`, `aus Sidebar nehmen` und `löschen` sind drei verschiedene
Betriebsaktionen. Diese Matrix erteilt keinen Auftrag dafür.

## 12. Spätere Subagent-Pakete

Die Pakete sind bewusst so geschnitten, dass Schreibbereiche und fachliche
Entscheidungen nicht überlappen. Von `D00` bis `D02` ist ein abgegrenzter
Pilotumfang umgesetzt; die übrigen Pakete beschreiben spätere Umsetzungen.

| Paket | Verantwortung | Eingaben | Fertig-Kriterium | Aktuelles Gate |
|---|---|---|---|---|
| D00 | Familien-Shell, View-Pfade und Navigation | dieses Design, aktueller Beta-Hash | leere, navigierbare Zielstruktur ohne Geräteaktionen | Pilot mit Startansicht und Wohnzimmer-Subview umgesetzt; weitere Hauptviews fehlen |
| D01 | Startansicht `Zuhause` | Wetter, bestätigte Status- und Aufmerksamkeits-Entities | erste Bildschirmhöhe erfüllt Wireframe | Pilot mit Klima, Spülmaschine, Raumziel und Sonos umgesetzt; Wetter, Präsenz und Routinen bleiben unbestätigt |
| D02 | Wohnzimmer | Klima, Sonos, geprüfte Beleuchtung und Medien | häufigste Raumaktionen ohne Diagnose | Klima und Sonos umgesetzt; Licht bleibt stromlos ausgeschlossen, Sonos-Playing und verfügbarer TV sind nicht live getestet |
| D03 | Schlafzimmer | VELUX-Cover, Temperatur, Feuchte, CO₂ | eindeutige Beschattung und Luftqualität | keine Schlafzimmer-Climate-Entity; Cover-Zuordnung nur nummerierbar |
| D04 | Garten | Wetter, Gartenpumpe, Mähroboter, Außenlicht | Garten ohne PV/Keller/Diagnose | Schalterwirkung von Pumpe und Mäher fachlich offen |
| D05 | Klima | sieben vorhandene `climate.heizung_*`, echte Raumsensoren | Tiles, klare Raumnamen, sinnvoller Verlauf | fehlende Schlafzimmer-Heizung; Live-Bereichsmigration für Manuel/Florian offen |
| D06 | Energie | PV, Haus, Netz, Batterie, Tageswerte | Energie-Wireframe plus native Fallbacks | mehrere Meter-/MPPT-Werte nicht verfügbar; `total_consumed_energy` fehlt |
| D07 | Haushalt | Spülmaschine, Waschmaschine, Trockner, Einkaufsliste | Zustand `Läuft/Fertig/Aus` verständlich | echte Gerätezustände und Benachrichtigungen separat abnehmen |
| D08 | Administration | Updates, Backups, Reparaturen, Techniklinks | `require_admin`, klare Wartungspriorität | Link-Erreichbarkeit und Backup-Semantik prüfen |
| D09 | Energie-Diagnose und EMS | PV-Diagnose, Danger Mode, kritische Aktionen | getrennte Diagnose und bestätigte Controls | Ursachen der Ausfälle offen; jede Aktion braucht Bestätigung/Rückweg |
| D10 | Karte | Personen, Zonen, Standort-Entities | keine Doppelmarker, definierter Datenschutzumfang | Person versus Pixel-Tracker und Kerstin-Status entscheiden |
| D11 | Geräte- und Sidebar-Abnahme | alle neuen Views | Pixel 9/8a, Hell/Dunkel, Alltagsszenarien | erst nach D00–D10; Entfernung bleibt eigener Auftrag |

### 12.1 Paketgrenzen, die kein Agent überschreiten darf

- D01 darf keine Routine oder Szene neu definieren.
- D02 bis D04 dürfen keine Entity umbenennen oder Bereiche migrieren.
- D05 darf fehlende Raumzuordnungen nicht anhand alter Kartentitel erraten.
- D06 darf `sensor.total_consumed_energy_2` nicht ohne Semantikvergleich als
  Ersatz einsetzen.
- D08 darf technische URLs nicht als erreichbar oder aktuell behandeln, nur
  weil sie im alten Markdown stehen.
- D09 darf keine EMS-Aktion testen oder auslösen, solange dafür kein eigener
  operativer Auftrag, Backup und Rückweg vorliegen.
- D10 darf keine Standortdaten über Home Assistant hinaus übertragen.
- D11 darf bestehende Dashboards nicht löschen.

### 12.2 Reihenfolge

```text
D00 → D01 → D02/D03/D04 → D05/D06/D07 → D08/D09/D10 → D11
```

D02 bis D04 sowie D05 bis D07 dürfen nur bei disjunkten Dateien parallel
entworfen werden. Schreibzugriffe auf Home Assistant werden auch dann
serialisiert.
