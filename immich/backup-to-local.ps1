# ============================================================================
# Immich-Backup: Server -> lokaler Rechner (Spiegel + DB-Dump)
# ============================================================================
# Spiegelt die Original-Fotos (/data/media/immich-archive/library) nach
# G:\immich und kopiert den neuesten naechtlichen DB-Dump von Immich mit.
#
# Verhalten wie der fruehere manuelle WinSCP-Sync:
#   - vorhandene Dateien werden uebersprungen (Vergleich: Pfad + Groesse)
#   - auf dem Server Geloeschtes wird auch lokal geloescht
#
# Sicherheitsbremse: Wuerden mehr als -MaxDeletePercent der lokalen Dateien
# geloescht (z.B. weil der Server-Mount fehlt), bricht das Script ab.
#
# Transport: SSH (Host-Alias "mediaserver", Key-Auth) + tar-Stream.
# Kein WinSCP/SMB/rsync noetig - nur Windows-Bordmittel (ssh, scp, tar).
#
# Beispiele:
#   .\backup-to-local.ps1 -DryRun      # nur anzeigen, nichts aendern
#   .\backup-to-local.ps1              # Spiegel + DB-Dump
#   .\backup-to-local.ps1 -SkipDb      # nur Fotos
# ============================================================================

param(
    [string]$SshHost = 'mediaserver',
    [string]$RemoteLibrary = '/data/media/immich-archive/library',
    [string]$RemoteDbBackups = '/data/cache/immich/backups',
    [string]$LocalRoot = 'G:\immich',
    #[string]$LocalRoot = 'C:\Users\andre\OneDrive\Bilder\immich',
    # DB-Dumps NICHT unter $LocalRoot ablegen - der Spiegel wuerde sie loeschen!
    [string]$LocalDbDir = 'G:\immich-db-backup',
    #[string]$LocalDbDir = 'C:\Users\andre\OneDrive\Bilder\immich-db-backup',
    [int]$KeepDbBackups = 7,
    [double]$MaxDeletePercent = 10,
    [string]$LogFile = "$env:USERPROFILE\immich-backup.log",
    [switch]$DryRun,
    [switch]$Force,   # Loesch-Bremse uebersteuern
    [switch]$SkipDb
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Write-Log([string]$Msg, [string]$Color = 'Gray') {
    $line = "{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $Msg
    Write-Host $line -ForegroundColor $Color
    Add-Content -LiteralPath $LogFile -Value $line
}

Write-Log "=== Immich-Backup gestartet (DryRun=$DryRun) ===" Cyan

# ---------------------------------------------------------------- Preflight
$null = & ssh -o BatchMode=yes -o ConnectTimeout=10 $SshHost "echo ok" 2>$null
if ($LASTEXITCODE -ne 0) { Write-Log "FEHLER: SSH zu '$SshHost' fehlgeschlagen." Red; exit 1 }
if (-not (Test-Path -LiteralPath $LocalRoot)) { Write-Log "FEHLER: Lokales Ziel '$LocalRoot' existiert nicht." Red; exit 1 }

# ------------------------------------------------- Remote-Dateiliste holen
Write-Log "Hole Dateiliste vom Server ($RemoteLibrary)..."
$remoteLines = & ssh -o BatchMode=yes $SshHost "find '$RemoteLibrary' -type f -printf '%P\t%s\n'"
if ($LASTEXITCODE -ne 0) { Write-Log "FEHLER: find auf dem Server fehlgeschlagen." Red; exit 1 }

$remote = @{}
foreach ($line in $remoteLines) {
    $i = $line.LastIndexOf("`t")
    if ($i -gt 0) { $remote[$line.Substring(0, $i)] = [long]$line.Substring($i + 1) }
}
if ($remote.Count -eq 0) { Write-Log "ABBRUCH: Server-Liste ist leer (Mount fehlt?). Nichts geaendert." Red; exit 1 }
Write-Log "Server: $($remote.Count) Dateien."

# -------------------------------------------------- Lokale Dateiliste holen
Write-Log "Erfasse lokalen Bestand ($LocalRoot)..."
$local = @{}
$prefixLen = (Get-Item -LiteralPath $LocalRoot).FullName.TrimEnd('\').Length + 1
Get-ChildItem -LiteralPath $LocalRoot -Recurse -File | ForEach-Object {
    $local[$_.FullName.Substring($prefixLen).Replace('\', '/')] = $_.Length
}
Write-Log "Lokal:  $($local.Count) Dateien."

# ------------------------------------------------------------------- Diff
$toGet = [System.Collections.Generic.List[string]]::new()
foreach ($k in $remote.Keys) {
    if (-not $local.ContainsKey($k) -or $local[$k] -ne $remote[$k]) { $toGet.Add($k) }
}
$toDel = [System.Collections.Generic.List[string]]::new()
foreach ($k in $local.Keys) {
    if (-not $remote.ContainsKey($k)) { $toDel.Add($k) }
}
Write-Log "Zu kopieren: $($toGet.Count) | Zu loeschen: $($toDel.Count)" Yellow

# ------------------------------------------------------------ Loesch-Bremse
$deleteOk = $true
if ($toDel.Count -gt 0 -and $local.Count -gt 0) {
    $pct = [math]::Round(100.0 * $toDel.Count / $local.Count, 2)
    if ($pct -gt $MaxDeletePercent -and -not $Force) {
        Write-Log "BREMSE: $pct% des lokalen Bestands wuerden geloescht (> $MaxDeletePercent%)." Red
        Write-Log "Loeschungen werden UEBERSPRUNGEN. Pruefen und ggf. mit -Force wiederholen." Red
        $deleteOk = $false
    }
}

if ($DryRun) {
    $toGet | Select-Object -First 10 | ForEach-Object { Write-Log "  + $_" }
    if ($toGet.Count -gt 10) { Write-Log "  + ... ($($toGet.Count - 10) weitere)" }
    $toDel | Select-Object -First 10 | ForEach-Object { Write-Log "  - $_" }
    if ($toDel.Count -gt 10) { Write-Log "  - ... ($($toDel.Count - 10) weitere)" }
    Write-Log "DryRun beendet - nichts geaendert." Cyan
    exit 0
}

# ------------------------------------------------------- Kopieren (tar-Stream)
if ($toGet.Count -gt 0) {
    Write-Log "Kopiere $($toGet.Count) Dateien per tar-Stream..."
    $listFile = Join-Path $env:TEMP "immich-sync-list.txt"
    # UTF-8 ohne BOM, LF - sonst stolpert tar ueber den ersten Dateinamen
    [System.IO.File]::WriteAllText($listFile, ($toGet -join "`n") + "`n", [System.Text.UTF8Encoding]::new($false))
    & scp -o BatchMode=yes -q $listFile "${SshHost}:/tmp/immich-sync-list.txt"
    if ($LASTEXITCODE -ne 0) { Write-Log "FEHLER: Upload der Kopierliste fehlgeschlagen." Red; exit 3 }

    # cmd-Pipe = garantiert binaersicher (unabhaengig von PS-Version).
    # Achtung: --verbatim-files-from ist ein Schalter OHNE Argument, gehoert zu -T.
    $pipeline = "ssh -o BatchMode=yes $SshHost ""cd '$RemoteLibrary' && tar -cf - --verbatim-files-from -T /tmp/immich-sync-list.txt"" | tar -xf - -C ""$LocalRoot"""
    cmd /c $pipeline
    if ($LASTEXITCODE -ne 0) { Write-Log "FEHLER: tar-Transfer fehlgeschlagen (Exit $LASTEXITCODE)." Red; exit 3 }
    & ssh -o BatchMode=yes $SshHost "rm -f /tmp/immich-sync-list.txt" | Out-Null

    # Jede kopierte Datei einzeln pruefen (die cmd-Pipe meldet nur den Exit-Code
    # des LETZTEN Befehls - ein Fehler auf der Server-Seite bliebe sonst unbemerkt)
    $failed = 0
    foreach ($rel in $toGet) {
        $p = Join-Path $LocalRoot ($rel.Replace('/', '\'))
        if (-not (Test-Path -LiteralPath $p) -or (Get-Item -LiteralPath $p).Length -ne $remote[$rel]) { $failed++ }
    }
    if ($failed -gt 0) {
        Write-Log "FEHLER: $failed von $($toGet.Count) Dateien fehlen/unvollstaendig - LOESCHUNGEN UEBERSPRUNGEN." Red
        exit 3
    }
    Write-Log "Kopieren abgeschlossen und verifiziert ($($toGet.Count) Dateien)." Green
}

# ---------------------------------------------------------------- Loeschen
if ($deleteOk -and $toDel.Count -gt 0) {
    Write-Log "Loesche $($toDel.Count) lokale Dateien (auf Server entfernt)..."
    foreach ($rel in $toDel) {
        Remove-Item -LiteralPath (Join-Path $LocalRoot ($rel.Replace('/', '\'))) -Force
        Add-Content -LiteralPath $LogFile -Value "  geloescht: $rel"
    }
    # leere Ordner aufraeumen (tiefste zuerst)
    Get-ChildItem -LiteralPath $LocalRoot -Recurse -Directory |
        Sort-Object { $_.FullName.Length } -Descending |
        Where-Object { -not (Get-ChildItem -LiteralPath $_.FullName -Force | Select-Object -First 1) } |
        Remove-Item -Force
    Write-Log "Loeschen abgeschlossen." Green
}

# ------------------------------------------------------------- Verifikation
$localAfter = (Get-ChildItem -LiteralPath $LocalRoot -Recurse -File | Measure-Object).Count
if ($localAfter -eq $remote.Count) {
    Write-Log "VERIFIKATION OK: lokal = Server = $localAfter Dateien." Green
} else {
    Write-Log "WARNUNG: lokal $localAfter vs. Server $($remote.Count) Dateien - naechsten Lauf pruefen." Yellow
}

# ------------------------------------------------------------- DB-Backup
if (-not $SkipDb) {
    $newest = (& ssh -o BatchMode=yes $SshHost "ls -1t $RemoteDbBackups/*.sql.gz 2>/dev/null | head -1").Trim()
    if (-not $newest) {
        Write-Log "WARNUNG: Kein DB-Dump auf dem Server gefunden ($RemoteDbBackups)." Yellow
    } else {
        if (-not (Test-Path -LiteralPath $LocalDbDir)) { New-Item -ItemType Directory -Path $LocalDbDir | Out-Null }
        $name = Split-Path $newest -Leaf
        $target = Join-Path $LocalDbDir $name
        if (Test-Path -LiteralPath $target) {
            Write-Log "DB-Dump '$name' ist lokal schon vorhanden - uebersprungen."
        } else {
            Write-Log "Hole DB-Dump '$name'..."
            & scp -o BatchMode=yes -q "${SshHost}:$newest" $target
            if ($LASTEXITCODE -ne 0) { Write-Log "FEHLER: DB-Dump-Transfer fehlgeschlagen." Red; exit 3 }
            Write-Log "DB-Dump gesichert." Green
        }
        # Rotation: nur die neuesten $KeepDbBackups behalten
        Get-ChildItem -LiteralPath $LocalDbDir -Filter '*.sql.gz' |
            Sort-Object Name -Descending | Select-Object -Skip $KeepDbBackups |
            ForEach-Object { Write-Log "Rotation: entferne $($_.Name)"; Remove-Item -LiteralPath $_.FullName -Force }
    }
}

Write-Log "=== Immich-Backup fertig ===" Cyan
