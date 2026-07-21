# Lokale AI-Regeln: Immich

Diese Datei ergänzt `/AGENTS.md` nur für `immich/`.

## Einstieg und Scope

- Lies `readme.md` und danach `docker-compose.yaml` oder
  `backup-to-local.ps1`, abhängig von der Aufgabe.
- Dieses Projekt umfasst Fotoverwaltung, ML, Datenbank und den dokumentierten
  lokalen Backup-Workflow. Reale Bibliothek, Datenbank und Secrets liegen nicht
  im Repository.

## Daten- und Backup-Schutz

- Pfade oder Mounts für Originale, Cache, Uploads und Datenbank nie aus
  Dokumentation allein als aktuellen Live-Zustand annehmen.
- `backup-to-local.ps1` spiegelt Löschungen lokal und rotiert DB-Backups.
- Vor jeder beauftragten Backup-Ausführung zuerst `-DryRun` ausführen und Ergebnis
  prüfen.
- Ein Lauf ohne `-DryRun` braucht eine eigene ausdrückliche Bestätigung.
  `-Force` braucht zusätzlich eine separate, konkrete Bestätigung.
- Das Skript bei einer reinen Code- oder Dokumentationsprüfung niemals
  ausführen.

## Prüfung

- Bei Compose-Änderungen Mounts, Datenbank, GPU/ML, Healthchecks und
  Memory-Limits statisch prüfen.
- Bei Skriptänderungen PowerShell-Syntax und Löschgrenzen prüfen, ohne
  Remote-Verbindung oder Dateisynchronisierung auszulösen.
- Ein statischer Check beweist weder intakte Fotos noch ein restorable Backup.
