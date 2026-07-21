# Unifi (unifi/)

Kein Docker-Stack — der Unifi-Controller läuft auf der Dream Machine (https://192.168.10.1).

| Datei | Zweck |
|---|---|
| `unifi_analyze.ps1` | PowerShell-Script zur Analyse der Unifi-Netzwerkkonfiguration |
| `AGENTS.md` | Schutzregeln für Remote-Abfragen und sensible Ausgaben |

## Sicherheitshinweise

- Das Analyseskript greift auf einen externen Controller zu und wird nur nach
  ausdrücklichem Auftrag ausgeführt.
- Es schreibt vollständige API-Antworten nach `output/`. Dieser Ordner ist
  ignoriert und sein Inhalt ist als sensibel zu behandeln.
- Die Zertifikatsprüfung ist im aktuellen Skript standardmäßig deaktiviert.
  Die Verbindung ist deshalb vor einer Ausführung gesondert zu bewerten.
- Der API-Schlüssel wird für normale Läufe ausschließlich über die
  Umgebungsvariable `UNIFI_API_KEY` beziehungsweise externe Secret-Injektion
  bereitgestellt. Den Skriptparameter `-ApiKey` nicht in einer Kommandozeile mit
  Klartextwert verwenden; Argumente können in Historie oder Prozesslisten
  sichtbar werden.
