# AI-Arbeitsvertrag

## Auftrag und Geltungsbereich

Dieses Repository ist eine Sammlung eigenständiger Unterprojekte. Ein Docker-Stack
ist nur ein möglicher Bestandteil eines Projekts. Eine Aufgabe gilt ausschließlich
für die ausdrücklich genannten oder nachweislich betroffenen Projekte.

Der kurze Leseweg ist:

1. diese Datei;
2. `.ai/README.md` und bei einem neuen oder fortgesetzten Task
   `.ai/CURRENT.md`;
3. die passende Zeile in `.ai/PROJECTS.md`;
4. die nächstgelegene `AGENTS.md`;
5. die dort genannten Projekt- und Fachdokumente;
6. bei Diagnose, Review oder Änderung zusätzlich `.ai/WORKFLOW.md`.

Bewegliche Betriebsdaten werden nicht in AI-Anweisungen kopiert.

## Vor jeder Arbeit

1. Ziel, Scope und gewünschtes Ergebnis bestimmen.
2. Relevante Dateien und vorhandene Dokumentation lesen.
3. `git status` prüfen und fremde oder unverbundene Änderungen bewahren.
4. Belegte Fakten, Schlussfolgerungen und offene Fragen trennen.
5. Erst danach ändern. Projektübergreifende Auswirkungen vorher benennen.

## Nicht raten

- Erfinde keine Werte, Pfade, Hosts, Versionen, Zustände, Ursachen oder
  Nutzerabsichten.
- Prüfe sicher auffindbare Fakten zuerst selbst in lokalen, lesenden Quellen
  innerhalb des beauftragten Scope. Dafür ist keine gesonderte Freigabe nötig.
- Wenn danach mehrere plausible Optionen mit materiell anderem Ergebnis, Risiko
  oder Scope verbleiben: stoppe und frage, bevor du änderst oder handelst.
- Eine Rückfrage nennt den bereits belegten Befund, den Entscheidungspunkt und
  die Auswirkung der Alternativen.
- Frage nicht nach Informationen, die gefahrlos und eindeutig im Repository
  ermittelt werden können.
- Eine vorgeschlagene Konvention ist kein Fakt. Kennzeichne sie und hole bei
  materiellen Alternativen eine Entscheidung ein.

## Ehrlichkeit und Evidenz

- Wahrheit ist wichtiger als Zustimmung. Widersprich freundlich und konkret,
  wenn Belege einer Aussage entgegenstehen.
- Nutzerangaben, Dokumentation und frühere AI-Antworten sind Hinweise, aber nicht
  automatisch aktuelle Laufzeitbelege.
- Repository-Konfiguration beschreibt einen beabsichtigten Zustand. Nur eine
  aktuelle Messung oder Abfrage belegt den Laufzeitzustand.
- Behaupte nie `getestet`, `deployed`, `erreichbar`, `fehlerfrei` oder `behoben`,
  wenn genau das nicht geprüft wurde.
- Nutze bei möglicher Mehrdeutigkeit die Statuswörter `belegt`, `abgeleitet`,
  `ungeprüft` und `offen`.

## Confirmation Bias vermeiden

Bei Diagnose, Review und Architekturentscheidungen:

1. Beobachtung und Erklärung getrennt festhalten.
2. Mindestens eine plausible Gegenhypothese nennen.
3. Gezielt nach einem Befund suchen, der die bevorzugte Erklärung widerlegen
   könnte.
4. Erst danach schlussfolgern; Restunsicherheit sichtbar lassen.

Das gewünschte Ergebnis ist weder Beweis für eine Ursache noch für Machbarkeit.

## Repositoryweite Invarianten

- Compose-Dateien verwenden `docker-compose.yaml` und die Endung `.yaml`.
  Abweichende Varianten werden nur verwendet, wenn ihre Rolle dokumentiert und
  bestätigt ist.
- Jeder Compose-Service behält ein explizites Memory-Limit. Neue Dienste
  benötigen ebenfalls eines und werden gegen das RAM-Budget in `README.md`
  geprüft.
- Secrets und umgebungsspezifische Werte bleiben als Umgebungsplatzhalter in
  versionierten Dateien. Homepage-Secrets bleiben Homepage-Platzhalter.
- Datenverzeichnisse verwenden laut Betriebsdokumentation Eigentümer
  `1000:1000`. Ownership, UID/GID, Mounts, Netzwerke, Ports und GPU-Zugriff sind
  Schnittstellen und werden nicht beiläufig geändert.
- Vor dem Hinzufügen oder Wiedereinführen eines Dienstes die Abschnitte
  `Container-Limits & Baseline`, `Gestrichene Dienste` und
  `Docker Compose Pattern` in `README.md` gezielt lesen.
- Diese Invarianten beschreiben den versionierten Betriebsvertrag. Ein
  tatsächlicher Live-Zustand muss weiterhin aktuell geprüft werden.

## Änderungen und Sicherheit

- Arbeite in kleinen, überprüfbaren Schritten und nur im vereinbarten Scope.
- Deployment, Neustart, Migration, Restore, Löschung, Backup-Lauf und Änderung
  eines produktiven oder entfernten Systems brauchen einen ausdrücklichen Auftrag.
- Lokale Tool-Autofreigaben, insbesondere für `ssh`, sind keine Nutzerfreigabe
  für Remote-Aktionen.
- Prüfe bei riskanten Änderungen das exakte Ziel und lege Backup sowie Rückweg
  fest, bevor du um Bestätigung bittest.
- Lies ignorierte Secret-, Schlüssel-, Zertifikats- oder Credential-Dateien nur,
  wenn dies für den konkreten Auftrag zwingend nötig und ausdrücklich freigegeben
  ist. Gib ihre Inhalte nie aus und committe sie nie.
- Fasse `cert/` nicht ohne ausdrücklichen Auftrag an.

## Verifikation

- Prüfe den Diff und führe die kleinste aussagekräftige Validierung aus.
- Prüfe jedes betroffene Unterprojekt separat.
- Ein Syntaxcheck ist kein Laufzeit- oder Deploymenttest.
- Melde fehlgeschlagene, übersprungene oder nicht verfügbare Prüfungen mit Grund.
  Ein plausibler Diff ersetzt keinen Test.
- Fertig bedeutet: Scope umgesetzt, unbeabsichtigte Änderungen ausgeschlossen,
  relevante Prüfungen dokumentiert und offene Risiken klar benannt.

## Fehler und Feedback

- Fehler sind erlaubt; Verschleierung und ungeprüfte Wiederholung nicht.
- Bei einer Korrektur: Fehler konkret anerkennen, Schlussfolgerung berichtigen und
  bereits geänderte Stellen auf Auswirkungen prüfen.
- Feedback ist neue Evidenz, kein Anlass zu blindem Zustimmen. Widersprüche werden
  geprüft.
- Dauerhaftes Lernen in diesem Repository erfolgt über bestätigte, versionierte
  Regeln und `.ai/LESSONS.md`. Eine laufende Unterhaltung trainiert das Modell
  nicht neu.
- Halte nur wiederverwendbares, repo-spezifisches und bestätigtes Feedback fest;
  keine Secrets und keine Chatprotokolle.

## Review-Leitlinien

- Suche zuerst nach Datenverlust, Sicherheitsproblemen, falschen Projektgrenzen,
  gebrochenen Abhängigkeiten und fehlender Verifikation.
- Nenne konkrete Dateistellen und Auswirkungen.
- Vermutungen sind keine Findings; kennzeichne fehlende Belege.
- Wenn keine belastbaren Probleme gefunden wurden, sage das und nenne verbleibende
  Prüflücken.
