# Lokale AI-Regeln: MediaServer

Diese Datei ergänzt `/AGENTS.md` nur für `mediaserver/`.

## Einstieg und Scope

- Lies zuerst `readme.md` und für die konkrete Änderung
  `docker-compose.yaml` oder das betroffene Skript.
- Dieses Projekt verantwortet Medien-Automation und -Bereitstellung. Plattform,
  Fotos, Energie und Smart Home sind getrennte Projekte.

## Invarianten

- Behandle VPN und darüber geroutete Dienste als gekoppelte Konfiguration.
- Bewahre das gemeinsame Datenlayout für Downloader und Medienmanager; ändere
  Mounts nicht ohne Prüfung von Imports und Hardlinks.
- GPU-, Transcode- und Memory-Konfiguration beeinflussen das knappe Host-Budget.
- Entfernte Dienste nicht ohne ausdrückliche Entscheidung wieder einführen. Die
  bestätigte Liste steht in der Root-`README.md`, Abschnitt `Gestrichene Dienste`.
- Secrets bleiben in ignorierten Umgebungsdateien und dürfen nicht in aufgelöster
  Compose-Ausgabe oder Dokumentation erscheinen.

## Prüfung

- Compose-Auflösung nur ausführen, wenn die nötige lokale Umgebung vorhanden ist,
  und keine aufgelösten Secret-Werte ausgeben.
- Nach Compose-Änderungen Abhängigkeiten, Netzwerke, Mounts, GPU-Reservation und
  Memory-Limits statisch prüfen.
- Ein erfolgreicher Compose-Check beweist weder Deployment noch funktionierende
  Downloads, Hardlinks oder Transcoding.
