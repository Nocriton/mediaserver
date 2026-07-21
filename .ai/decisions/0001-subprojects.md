# 0001 – Repository als Sammlung eigenständiger Unterprojekte

- Status: bestätigt
- Datum: 2026-07-20
- Betroffene Projekte: alle
- Ersetzt: die implizite Einordnung als bloße Sammlung von Docker-Stacks

## Kontext

Mehrere Verzeichnisse enthalten neben Compose-Dateien eigene Ziele, Skripte,
Dokumentation, Risiken und Lebenszyklen. `homeassistant/` und `unifi/` zeigen
besonders deutlich, dass eine Stack-Grenze die fachliche Verantwortung nicht
abbildet.

## Entscheidung

`mediaserver/`, `platform/`, `immich/`, `energy/`, `homeassistant/` und
`unifi/` werden als eigenständige Unterprojekte behandelt. Ein Auftrag wird
zuerst fachlich geroutet. Projektübergreifende Änderungen werden ausdrücklich
benannt und separat geprüft.

## Folgen

- `.ai/PROJECTS.md` ist die kompakte Projektkarte.
- Jedes Unterprojekt erhält einen dokumentierten Einstieg.
- Lokale `AGENTS.md` beschreiben nur zusätzliche Regeln und Risiken.
- Gemeinsame Infrastruktur bedeutet nicht automatisch gemeinsamen
  Änderungsscope.

## Belege und Bestätigung

- Direkte Nutzerentscheidung vom 20. Juli 2026.
- Repository-Inventur der sechs fachlichen Verzeichnisse.
