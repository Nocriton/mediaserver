# Prüfregister

Prüfungen werden nach `WORKFLOW.md` als `PASS`, `FAIL`, `SKIP` oder
`NOT RUN` gemeldet. Eine Ebene ersetzt keine andere.

## Sicherer Standardlauf

```powershell
pwsh -NoProfile -File .\\scripts\\check-repo.ps1
```

Der Standardlauf ist lokal und read-only. Er prüft:

- `git diff --check`;
- vorhandene Einstiegsdateien mit exaktem Casing;
- lokale Markdown-Links;
- Größe der Root-plus-lokalen `AGENTS.md`-Ketten;
- Ignore-Schutz für `unifi/output/`;
- offensichtlich getrackte Secret-Dateinamen.

Er parst keine Compose- oder Home-Assistant-Semantik und kontaktiert kein
Zielsystem.

## Compose-Konfiguration

Nur ausführen, wenn Docker Compose und die erforderliche lokale Umgebung
vorhanden sind und das Lesen der ignorierten Umgebungsdatei für den Auftrag
freigegeben ist. `--quiet` verhindert die Ausgabe der aufgelösten Konfiguration:

```powershell
docker compose --project-directory mediaserver -f mediaserver/docker-compose.yaml config --quiet
docker compose --project-directory platform -f platform/docker-compose.yaml config --quiet
docker compose --project-directory immich -f immich/docker-compose.yaml config --quiet
docker compose --project-directory homeassistant -f homeassistant/docker-compose.yaml config --quiet
```

Für `energy/` ist `docker-compose.yaml` die kanonische Compose-Datei. Eine
entfernte oder neu auftauchende Variante darf nicht stillschweigend wieder als
Deploymentziel verwendet werden.

Ein erfolgreicher Compose-Check belegt nur die Auflösung, nicht laufende
Container, korrekte Mounts oder funktionierende Geräte.

## Projekt- und Laufzeitprüfungen

| Ebene | Beispiel | Freigabe |
|---|---|---|
| statisch | YAML-/PowerShell-/Shell-Syntax, Referenzsuche | im Dateiänderungsauftrag enthalten |
| Konfiguration | Compose-Auflösung, Home-Assistant-Konfigurationsprüfung | lokale Secrets oder externe Instanz vorher klären |
| Laufzeit | Healthcheck, Logs, echte Entity oder API-Antwort | ausdrücklicher Diagnose-/Prüfauftrag |
| Betrieb | Deployment, Neustart, Backup, Restore, Bedienprobe | ausdrücklicher operativer Auftrag |

Projektlokale `AGENTS.md` definieren zusätzliche Gates. Nicht verfügbare Tools
oder fehlende Testumgebungen werden als `NOT RUN` mit Restrisiko gemeldet, nicht
durch Annahmen ersetzt.
