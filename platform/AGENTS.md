# Lokale AI-Regeln: Platform

Diese Datei ergänzt `/AGENTS.md` nur für `platform/`.

## Einstieg und Scope

- Lies zuerst `README.md` und danach nur die betroffene Compose- oder
  Homepage-Datei.
- Dieses Projekt verantwortet Betriebs- und Managementdienste, nicht die
  Fachkonfiguration der übrigen Projekte.

## Besondere Risiken

- Docker-Socket-Zugriff ist hoch privilegiert. Berechtigungen nicht beiläufig
  erweitern.
- Änderungen an automatischen Updates können alle Container betreffen.
- Änderungen an Backup-Jobs können Aufbewahrung, Restore und Datenverlust
  beeinflussen.
- Homepage-Platzhalter bleiben Platzhalter; keine API-Schlüssel oder
  Zugangsdaten einsetzen.
- Neue Dienste gegen Ressourcenbudget, Angriffsfläche und Rückweg prüfen.

## Prüfung

- Compose und alle geänderten Homepage-YAML-Dateien statisch prüfen.
- Links, Servicenamen und Platzhalter gegeneinander abgleichen.
- Keine Update-, Backup- oder Restore-Ausführung ohne ausdrücklichen Auftrag.
