# AI-Navigation

Diese Struktur gibt schnellen und gründlichen Modellen denselben kurzen,
widerspruchsarmen Einstieg. Sie ersetzt keine Fachdokumentation.

## Verbindlicher Leseweg

1. `/AGENTS.md` – gemeinsamer Arbeitsvertrag.
2. `PROJECTS.md` – Projektgrenze und richtiger Einstieg.
3. `<projekt>/AGENTS.md` – ausschließlich lokale Zusatzregeln.
4. `<projekt>/README.md` und nur die für die Aufgabe verlinkten Dokumente.
5. `OPEN_QUESTIONS.md`, wenn ein bekannter Widerspruch die Aufgabe berührt.

`WORKFLOW.md` ist bei Diagnose, Review und Änderungen der verbindliche Ablauf.
`CURRENT.md` erklärt, wie ein neuer Task an den aktuellen Repository-Stand
anknüpft. `CHECKS.md` trennt statische, Konfigurations- und Live-Prüfungen.
`LESSONS.md` bewahrt bestätigtes Feedback. `decisions/` enthält ausschließlich
bestätigte, projektübergreifende Entscheidungen.

Für einen neuen, mehrdeutigen oder projektübergreifenden Auftrag kann
`templates/TASK.md` als kurzes Briefing verwendet werden. Es wird kopiert oder
im Prompt beantwortet, nicht als dauerhaft aktueller Status missverstanden.

## Rollen und Autorität

| Information | Maßgebliche Quelle |
|---|---|
| AI-Arbeitsregeln | `/AGENTS.md` plus nächstgelegene lokale `AGENTS.md` |
| aktueller Repository-Handoff | `CURRENT.md` |
| Projektgrenzen und Einstieg | `PROJECTS.md` |
| Zweck und Bedienung eines Projekts | dessen `README.md` und verlinkte Fachdokumente |
| aktuell deklarierter Repository-Zustand | die tatsächlich betroffene versionierte Konfigurationsdatei |
| neues Ziel | aktueller Nutzerauftrag plus bestätigte Entscheidungen |
| aktueller Laufzeitzustand | neue, konkrete Messung oder Abfrage am Zielsystem |
| bestätigte projektübergreifende Entscheidung | `decisions/` |
| bestätigte projektlokale Entscheidung | zuständige Projekt-README oder eindeutig benanntes Fachdokument |
| bekannte, noch ungeklärte Widersprüche | `OPEN_QUESTIONS.md` |
| aus Feedback gelernte Leitplanke | `LESSONS.md` |
| Prüfarten und lokaler Standardcheck | `CHECKS.md` und `../scripts/check-repo.ps1` |

Bei Konflikten wird nicht die bequemste Quelle gewählt. Der Konflikt wird
sichtbar gemacht und bei materieller Auswirkung vor einer Änderung geklärt.

## Pflegeprinzipien

- Keine IPs, Versionen, Messwerte oder Containerzustände in AI-Regeln duplizieren.
- Lokale `AGENTS.md` enthalten nur das Delta zum Root-Arbeitsvertrag.
- Datierte Audits und Handoffs sind Momentaufnahmen, keine Live-Garantie.
- Pläne beschreiben Absicht, nicht Ist-Zustand.
- Eine neue projektübergreifende Entscheidung erhält einen Eintrag in
  `decisions/`. Projektlokale Entscheidungen werden einmalig in der zuständigen
  Projektdokumentation festgehalten.
- Eine bestätigte Korrektur wird nur dann in `LESSONS.md` aufgenommen, wenn sie
  zukünftige Aufgaben besser oder sicherer macht.
- Veraltetes wird korrigiert oder klar als historisch markiert, nicht still
  nebeneinander weitergeführt.

## Neue Unterprojekte

Für ein neues fachlich eigenständiges Verzeichnis:

1. `PROJECTS.md` ergänzen.
2. Eine Projekt-README nach `templates/SUBPROJECT.md` anlegen.
3. Eine lokale `AGENTS.md` nur anlegen, wenn zusätzliche Regeln oder Risiken
   bestehen.
4. Schnittstellen zu anderen Projekten explizit dokumentieren.
5. Keine Secrets oder Laufzeitdaten als Beispiel committen.
