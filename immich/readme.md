# Immich-Stack (immich/)

Foto-Verwaltung mit ML-Features (CUDA). Details zur Gesamtarchitektur und den Volume-Mounts: [Root-README](../README.md).

## Storage-Template (Ordnerstruktur beim Upload)

```
{{y}}/{{#if album}}{{album}}{{else}}Other{{/if}}/{{MM}}/{{filename}}
```

## API-Keys

Zwei Nutzer-Keys (Andy/admin, Kerstin) — liegen in `immich/.env`, nicht im Repo.

## Bulk-Upload mit immich-go

```powershell
# Lokaler Ordner (erst mit --dry-run testen)
.\immich-go.exe upload from-folder --api-key $env:IMMICH_API_KEY `
  --server http://mediaserver.girrbach:2283 --recursive "G:\Bilder\" `
  --on-server-errors continue --dry-run

# Google Takeout (Zips direkt, --include-unmatched für Fotos ohne JSON-Metadaten)
.\immich-go.exe upload from-google-photos --include-unmatched `
  --server=http://mediaserver.girrbach:2283 --api-key $env:IMMICH_API_KEY `
  --admin-api-key $env:IMMICH_ADMIN_API_KEY D:\TakeoutAndy\takeout-*.zip
```

## Backup auf den Windows-Rechner

[backup-to-local.ps1](backup-to-local.ps1) ersetzt den manuellen WinSCP-Sync:

```powershell
.\backup-to-local.ps1 -DryRun   # nur anzeigen
.\backup-to-local.ps1           # Fotos spiegeln + neuesten DB-Dump holen
```

- Spiegelt `/data/media/immich-archive/library` → `G:\immich` (Vergleich Pfad+Größe,
  auf dem Server Gelöschtes wird lokal gelöscht)
- **Lösch-Bremse**: bricht ab, wenn >10 % gelöscht würden (z. B. Server-Mount weg) —
  Übersteuern nur bewusst mit `-Force`
- DB: kopiert den neuesten nächtlichen Immich-Dump nach `G:\immich-db-backup`
  (bewusst außerhalb von `G:\immich`, sonst würde der Spiegel ihn löschen); behält 7 Stück
- Log: `%USERPROFILE%\immich-backup.log`
- Transport: SSH + tar-Stream — braucht nur Windows-Bordmittel

## RAM-Hinweis

In `.env` sollte gesetzt sein (entlädt ML-Modelle nach 5 min Idle, ~1-2 GB RAM):
```bash
MACHINE_LEARNING_MODEL_TTL=300
```
