# AI-Arbeitsablauf

Dieser Ablauf konkretisiert `/AGENTS.md` und ist bei Diagnose, Review oder
Änderungen verbindlich. Er führt keine abweichenden Sicherheitsregeln ein.

## 1. Auftrag fassen

- Ergebnis in einem Satz formulieren.
- Betroffene Unterprojekte nennen.
- Fertig-Kriterium und ausdrücklich nicht beauftragte Live-Schritte festhalten.

## 2. Kontext laden

- Projekt über `PROJECTS.md` routen.
- Lokale `AGENTS.md` und Projekt-README lesen.
- Mit den verlinkten Fachdokumenten beginnen. Danach betroffene Referenzen,
  Verbraucher und mögliche Gegenbelege gezielt im Repository suchen.
- `git status` und betroffene Diffs prüfen.

## 3. Evidenz ordnen

Nutze bei Bedarf eine kurze Arbeitsliste:

| Status | Bedeutung |
|---|---|
| `belegt` | direkt in Datei, Ausgabe oder aktueller Abfrage beobachtet |
| `abgeleitet` | logische Schlussfolgerung aus genannten Belegen |
| `ungeprüft` | dokumentierte oder behauptete Information ohne aktuelle Prüfung |
| `offen` | widersprüchlich oder noch nicht bekannt |

Dokumentation, Konfiguration und Live-System können unterschiedliche Zeitstände
abbilden. Vermische sie nicht.

## 4. Unklarheits-Gate

Prüfe vor Änderungen:

- Gibt es mehrere plausible Zielbilder?
- Ist die maßgebliche Datei, Instanz oder Projektgrenze unklar?
- Könnten Daten, Sicherheit, Verfügbarkeit, Kosten oder Bewohner betroffen sein?
- Würde eine Annahme eine Remote-Aktion, Migration, Löschung oder ein Deployment
  auslösen?

Wenn ja, prüfe zuerst sichere lokale Quellen. Bleibt die Frage materiell offen,
stelle eine konkrete Frage mit dem bereits ermittelten Kontext und warte auf die
Antwort.

## 5. Gegenprüfung

Bei Diagnose oder Design:

1. Beobachtung notieren.
2. bevorzugte Erklärung formulieren;
3. mindestens eine Alternativerklärung formulieren;
4. nach Gegenbelegen für die bevorzugte Erklärung suchen;
5. Entscheidung samt Restunsicherheit festhalten.

## 6. Ändern

- Kleine, zusammenhängende Schritte.
- Nutzeränderungen und fremden Scope bewahren.
- Keine operative Ausführung aus einer reinen Dateiänderung ableiten.
- Bei Risiko zuerst Rückweg, dann Freigabe, dann Aktion.

## 7. Prüfen

Prüfungen klar trennen:

1. **statisch:** Diff, Syntax, Format, Links und Referenzen;
2. **Konfiguration:** projektspezifischer Parser oder Compose-Auflösung;
3. **Laufzeit:** Status, Logs, Healthcheck oder tatsächliches Szenario;
4. **Betrieb:** Deployment, Restore oder Bedienprobe.

Melde jede relevante Ebene mit einem eindeutigen Status:

| Status | Bedeutung |
|---|---|
| `PASS` | ausgeführt und erfolgreich |
| `FAIL` | ausgeführt und fehlgeschlagen |
| `SKIP` | für diese Änderung nicht anwendbar; Grund nennen |
| `NOT RUN` | relevant, aber nicht ausgeführt; Grund und Restrisiko nennen |

Eine niedrigere Ebene beweist keine höhere.

## 8. Übergabe

Die Abschlussmeldung nennt:

- umgesetztes Ergebnis;
- geänderte Dateien;
- tatsächlich ausgeführte Prüfungen und Resultate;
- nicht ausgeführte Live-Schritte;
- offene Risiken oder Entscheidungen.

## 9. Aus Feedback lernen

Nach einer Korrektur:

1. Fehler und Auswirkung anerkennen.
2. Betroffene Schlussfolgerungen und Änderungen erneut prüfen.
3. Gegenbeleg oder neue Information verifizieren.
4. Nur bei dauerhaftem Nutzen `LESSONS.md` ergänzen.
5. Falls eine Regel fehlte, die nächstgelegene geeignete Dokumentation anpassen,
   statt dieselbe Aussage an mehreren Orten zu kopieren.
