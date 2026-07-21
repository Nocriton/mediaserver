# Lokale AI-Regeln: UniFi

Diese Datei ergänzt `/AGENTS.md` nur für `unifi/`.

## Einstieg und Scope

- Lies `readme.md` und bei Skriptarbeit `unifi_analyze.ps1`.
- Der Controller läuft extern; dieses Projekt ist ein Analysewerkzeug und kein
  Docker-Stack.

## Datenschutz und Remote-Zugriff

- Die Skriptausführung ist eine Remote-Abfrage und braucht einen ausdrücklichen
  Auftrag, auch wenn die API-Aufrufe nur lesend vorgesehen sind.
- Das Skript schreibt vollständige API-Antworten nach `output/`. Behandle diese
  Dateien als sensibel; nie anzeigen, weitergeben oder committen.
- `output/` bleibt ignoriert. Alte Ausgaben sind kein aktueller Controllerzustand.
- Die Zertifikatsprüfung ist im aktuellen Skript standardmäßig deaktiviert.
  Dies bei jeder Ausführung oder Sicherheitsbewertung ausdrücklich benennen.
- API-Schlüssel ausschließlich über den vorgesehenen Secret-Kanal übergeben,
  niemals in Prompt, Befehl, Skript oder Dokumentation einbetten.

## Prüfung

- Bei Codeänderungen PowerShell-Syntax und ausschließlich vorgesehene
  HTTP-Methoden statisch prüfen.
- Keine API-Abfrage, WLAN-Änderung oder Controlleraktion aus einer
  Dokumentations- oder Codeprüfung ableiten.
