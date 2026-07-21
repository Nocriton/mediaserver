# Platform

- Typ: Betriebs- und Management-Unterprojekt
- Zielsystem: Docker-Umgebung des MediaServers
- Repository-Status: Konfiguration vorhanden
- Live-Status: vor operativen Aussagen neu prüfen

## Zweck

Dieses Projekt bündelt die Dienste, mit denen die übrige Umgebung sichtbar,
aktualisiert, protokolliert und gesichert wird. Es ist ein eigenständiges
Unterprojekt, nicht bloß ein Anhang des Media-Stacks.

## Inhalt dieses Ordners

| Datei | Rolle |
|---|---|
| `docker-compose.yaml` | Definition der Betriebsdienste |
| `homepage-services.yaml` | Service-Kacheln und Integrationen |
| `homepage-widgets.yaml` | Dashboard-Widgets |
| `homepage-settings.yaml` | Homepage-Einstellungen |
| `homepage-bookmarks.yaml` | Links und Bookmarks |
| `homepage-docker.yaml` | Docker-Anbindung für Homepage |
| `AGENTS.md` | zusätzliche AI-Regeln und Risiken dieses Projekts |

## Dienste

| Dienst | Verantwortung |
|---|---|
| Homepage | zentraler Einstieg und Statusdarstellung |
| Dozzle | Container-Logs |
| Watchtower | automatische Container-Updates |
| Duplicati | Backups |

Die Liste beschreibt die versionierte Konfiguration. Ob ein Dienst aktuell
läuft oder gesund ist, muss am Zielsystem geprüft werden.

## Grenzen und Abhängigkeiten

- Fachkonfigurationen von MediaServer, Immich, Energy und Home Assistant bleiben
  in ihren jeweiligen Projekten.
- Docker-Socket-Zugriff erlaubt weitreichende Einsicht oder Steuerung der
  Container und ist sicherheitskritisch.
- Watchtower kann projektübergreifend laufende Images verändern.
- Duplicati-Konfiguration und Backupdaten liegen außerhalb dieses Repositories.

## Konfiguration und Secrets

Secrets und umgebungsspezifische Werte gehören in ignorierte
Umgebungsdateien. Homepage verwendet Platzhalter; reale Schlüssel werden nicht
in die versionierten YAML-Dateien oder Dokumentation übernommen.

## Änderung und Prüfung

Vor einem Deployment:

1. Compose-Auflösung mit vorhandener, lokaler Umgebung ohne Ausgabe von
   Secret-Werten prüfen.
2. geänderte Homepage-YAML-Dateien und Querverweise statisch prüfen;
3. Auswirkungen auf Docker-Socket, Updates, Backups und Memory-Limits prüfen;
4. Deployment und anschließend Healthchecks nur nach ausdrücklichem Auftrag
   ausführen.

Ein Syntaxcheck ist kein Beleg für laufende Dienste oder einen
wiederherstellbaren Backupstand.
