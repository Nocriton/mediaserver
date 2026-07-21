# Repository-Handoff

- Stand: 2026-07-20
- Scope: Repository-Struktur und AI-Zusammenarbeit
- Kein Beleg für: aktuellen Zustand der produktiven Systeme

## Bestätigter Ausgangspunkt

- Das Repository besteht aus sieben eigenständigen Unterprojekten; siehe
  [Entscheidung 0001](decisions/0001-subprojects.md).
- Das Monorepo ist die kanonische Quelle für `homeassistant/`; das frühere
  externe Repository und der separate lokale Ordner entfallen.
- Der produktive MQTT-Broker läuft als Home-Assistant-App. Andere Broker waren
  Tests; `homeassistant/docker-compose.yaml` ist kein Deploymentziel.
- Home-Assistant-Automationen verwenden für evcc `mediaserver.girrbach:7070`,
  aktuell aufgelöst zu `192.168.30.32`.
- Für betriebliche Prüfungen und Arbeiten ist `ssh mediaserver` der vorgesehene
  SSH-Einstiegspunkt. Die konkrete Zielschicht und die verfügbaren Rechte sind
  bei Bedarf am Zielsystem zu prüfen.
- `/AGENTS.md` ist der gemeinsame Arbeitsvertrag. Lokale `AGENTS.md` enthalten
  nur projektspezifische Ergänzungen.
- `PROJECTS.md` routet Aufgaben. `OPEN_QUESTIONS.md` hält bekannte materielle
  Widersprüche sichtbar.
- Die veraltete, duplizierende Copilot-Dokumentation wurde zu einem Adapter auf
  dieselben Regeln reduziert.
- Für diese Struktur wurden keine Deployments, Remote-Änderungen oder
  Live-Systemprüfungen ausgeführt.

## So wird weitergearbeitet

1. Nennt der Auftrag ein Projekt oder Ergebnis, über `PROJECTS.md` einsteigen.
2. Betrifft er eine offene Frage, diese erst mit Evidenz oder Nutzerentscheidung
   klären.
3. Lautet der Auftrag nur „mach weiter“ und ist kein aktives Ziel genannt, nicht
   aus verstreuten TODOs raten. Nach Projekt und gewünschtem Ergebnis fragen.
4. Nach einer fachlichen Änderung Prüfstatus nach `CHECKS.md` und
   `WORKFLOW.md` übergeben.

## Aktuelle Gates

- Der Live-Entity-Status ist offen; Details und Stop-Regeln
  stehen in `OPEN_QUESTIONS.md`.
- Diese Gates blockieren nur Aufgaben, die den jeweiligen Bereich berühren.

## Noch keine aktiven Aufträge

Die folgenden Punkte sind sinnvolle spätere Verbesserungen, aber ohne neue
Nutzerentscheidung kein aktiver Scope:

- offene Projekt- und Laufzeitgrenzen klären;
- reproduzierbare `.env.example`-Verträge für Compose-Prüfungen entwerfen;
- die umfangreiche Root-README kontrolliert in Architektur, Betrieb, Historie
  und Backlog aufteilen;
- Zeilenenden und README-Casing in einem separaten Cleanup vereinheitlichen.

## Modellwahl

Das Repository pinnt absichtlich kein Modell und keinen Service-Tier. Die Wahl
von Terra/Fast oder einem gründlicheren Modell bleibt eine Einstellung der
Codex-Oberfläche; alle Modelle erhalten dieselben versionierten Regeln.
