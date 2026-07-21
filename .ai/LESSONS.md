# Bestätigte Learnings

Hier steht wiederverwendbares, repo-spezifisches Feedback. Das ist die
versionierte Lernschleife für spätere Tasks; es ist weder ein Chatprotokoll noch
eine Behauptung, dass sich Modellgewichte während einer Unterhaltung ändern.

## Kriterien

Ein Eintrag braucht:

- bestätigtes Feedback oder einen belegten Fehler;
- einen nachvollziehbaren Beleg und, soweit feststellbar, eine belegte Ursache;
- eine über den Einzelfall hinaus nützliche Leitplanke;
- keine Secrets, personenbezogenen Rohdaten oder flüchtigen Messwerte;
- einen klaren Ort, an dem die Leitplanke künftig angewendet wird.

## Learnings

| Datum | Kontext | Bestätigung oder Beleg | Belegte Ursache | Dauerhafte Leitplanke | Umgesetzt in | Wirksamkeitsprüfung |
|---|---|---|---|---|---|---|
| 2026-07-20 | Repository-Struktur | direkte Nutzerkorrektur: fachliche Ordner sind Unterprojekte, nicht nur Docker-Stacks | der bisherige Root-Einstieg und die alte Copilot-Datei rahmten das Repository primär als Stack-Sammlung | Aufgaben nach Verantwortung routen; Compose nie automatisch mit der Projektgrenze gleichsetzen | [Entscheidung 0001](decisions/0001-subprojects.md), `PROJECTS.md` und lokale `AGENTS.md` | Dokumentstruktur und Casing statisch geprüft; Bewährung in späteren Fachaufgaben noch offen |
| 2026-07-20 | AI-Arbeitsweise | direkte Nutzeranforderung: nicht still annehmen, ehrlich bleiben und Confirmation Bias vermeiden | es gab keine versionierte, automatisch geladene Repository-Regel für Evidenz, Rückfragen und Feedback | nach lokaler Prüfung materielle Alternativen erfragen; Beobachtung, Ableitung und Gegenbeleg trennen | `/AGENTS.md` und `WORKFLOW.md` | unabhängiges Regelreview durchgeführt; Bewährung in späteren Tasks noch offen |

## Vorlage für neue Einträge

| Datum | Kontext | Bestätigung oder Beleg | Belegte Ursache | Dauerhafte Leitplanke | Umgesetzt in | Wirksamkeitsprüfung |
|---|---|---|---|---|---|---|
| JJJJ-MM-TT | Projekt oder Aufgabe | Wodurch ist die Korrektur bestätigt? | Warum entstand der Fehler? | Welche konkrete Regel verhindert die Wiederholung? | Link auf Regel, Entscheidung oder Code | Woran zeigt sich später, dass sie wirkt? |
