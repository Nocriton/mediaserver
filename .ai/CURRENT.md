# Repository-Handoff

- Stand: 2026-08-13
- Scope: abgeschlossene erste Home-Assistant-Implementierung und offene
  Geräte-/Langzeitabnahme
- Aktuelle Laufzeitbelege: ausschließlich die in
  [`homeassistant/READINESS.md`](../homeassistant/READINESS.md) dokumentierten
  Abfragen und Änderungen vom 3. und 13. August 2026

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
- Bei der ursprünglichen Repository-Strukturierung wurden keine Deployments,
  Remote-Änderungen oder Live-Systemprüfungen ausgeführt. Die späteren lesenden
  Home-Assistant-Prüfungen sind separat in `homeassistant/READINESS.md` belegt.

## Aktueller Auftrag

- Die Pakete `Zuhause Beta`, Spülmaschinen-Fertigmeldung und Florians
  Heizungs-Logfehler wurden in den Grenzen aus `homeassistant/READINESS.md`
  umgesetzt. Vorhandene Dashboards und die echte Waschmaschinen-Logik blieben
  unverändert.
- Der Community-MCP 8.2.0 ist geladen und wurde für Preflight, unterstützte
  Änderungen, Sicherungen und gemeinsame Live-Verifikation verwendet.
- `gpt-5.6-sol`, `gpt-5.6-terra` und `gpt-5.6-luna` lösten mit
  `multi_agent_version = "v1"` auf. Luna war mit Reasoning `max` auswählbar;
  die drei ursprünglichen Implementierungspakete wurden von genau drei
  Luna-Max-Subagents bearbeitet, ohne Ersatzmodell. Beim späteren Hybrid-Update
  waren Vorbereitung, exklusiver Schreibzugriff und unabhängige Verifikation
  ebenfalls getrennt.
- Das Storage-Dashboard `zuhause-beta` ist parallel vorhanden und wurde am
  13. August 2026 als nativer Hybrid aus ruhiger Statushierarchie und
  zustandsabhängigen Medienkarten weiterentwickelt. Die Startansicht verwendet
  zwei kompakte Status-Tiles, eine native Shortcut-Navigation und eine
  vollbreite Klima-Tile; das Wohnzimmer ist eine Subview. Der aktuelle
  Config-Hash ist `734e0db14fc81c91`. Der direkte Rückweg ist das Edit-Backup
  `dashboard.zuhause-beta.20260813_081540.yaml`.
- Die
  Blueprint-Spülmaschinenautomation ist die einzige aktive Fertiglogik und
  benachrichtigt Pixel 9 sowie Pixel 8a. Die ungenutzte fehlerhafte
  Heizungs-Number ist benutzerseitig deaktiviert.

## So wird weitergearbeitet

1. Nennt der Auftrag ein Projekt oder Ergebnis, über `PROJECTS.md` einsteigen.
2. Betrifft er eine offene Frage, diese erst mit Evidenz oder Nutzerentscheidung
   klären.
3. Lautet der Auftrag nur „mach weiter“ und ist kein aktives Ziel genannt, nicht
   aus verstreuten TODOs raten. Nach Projekt und gewünschtem Ergebnis fragen.
4. Nach einer fachlichen Änderung Prüfstatus nach `CHECKS.md` und
   `WORKFLOW.md` übergeben.

## Aktuelle Gates

- OQ-005 bleibt für den nicht vollständig inventarisierten Home-Assistant-
  Gesamtbestand offen. Für die drei ersten Pakete ist der Live-Abgleich in
  `homeassistant/READINESS.md` dokumentiert; die MCP-Suche kann 37
  YAML-Automationen und fünf YAML-Skripte weiterhin nicht vollständig lesen.
- Die erste Delegation und Implementierung sind abgeschlossen. Offene Gates
  sind reale Companion-App-Abnahme, ein vollständiger Spülgang nach der
  Änderung, längere Heizungs-Logbeobachtung sowie externes Backupziel und
  praktisch getesteter Restore.
- Diese Gates blockieren nur Aufgaben, die den jeweiligen Bereich berühren.

## Nächster aktiver Schritt

1. `Zuhause Beta` real in der Companion-App auf Pixel 9 und Pixel 8a abnehmen;
   Hell-/Dunkelmodus, Textumbruch, Touch-Ziele und Navigation prüfen.
2. Den nächsten echten Spülgang beobachten und genau eine Fertigmeldung auf
   jedem Pixel bestätigen. Leistungsschwellen erst danach anhand des
   aufgezeichneten Verlaufs bewerten.
3. Den Heizungs-Log über weitere MQTT-Zyklen beobachten und bestätigen, dass
   kein neuer Fehler der deaktivierten Number entsteht.
4. Danach mit dem minimalen Hausmodell und der `Hidden`-Migration gemäß
   `homeassistant/PLAN.md` und `homeassistant/ROOMS.md` fortfahren.

## Modellwahl

Das Repository pinnt allgemein kein Modell und keinen Service-Tier. Für den
abgeschlossenen Home-Assistant-Auftrag galt die ausdrückliche Nutzerentscheidung
Luna Max; sie wurde mit genau drei `gpt-5.6-luna`-Subagents und Reasoning `max`
eingehalten. Bei neuen Aufträgen gilt die jeweils neue Nutzerentscheidung.
