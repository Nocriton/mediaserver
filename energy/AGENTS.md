# Lokale AI-Regeln: Energy

Diese Datei ergänzt `/AGENTS.md` nur für `energy/`.

## Einstieg und Scope

- Lies `readme.md`, `../.ai/OPEN_QUESTIONS.md` und die konkret betroffene
  Compose-Datei.
- Dieses Projekt verantwortet evcc und die Schnittstellen zur Lade- und
  Energieinfrastruktur.

## Kanonische Compose-Datei

- `docker-compose.yaml` ist die einzige versionierte Compose-Datei dieses
  Projekts und das dokumentierte Deploymentziel.

## Sicherheit und Betrieb

- Host-Netzwerk, `NET_ADMIN` und Discovery haben Auswirkungen außerhalb des
  Containers.
- Port- und Netzänderungen gegen andere Dienste und reale Zielgeräte prüfen.
- Der ignorierte evcc-Konfigurationsbereich kann Tokens und Zugangsdaten
  enthalten; ohne ausdrückliche Notwendigkeit und Freigabe nicht lesen.
- Adressen in Automationen oder Dokumenten sind kein Live-Beleg.

## Prüfung

- Compose-Varianten getrennt und ohne Secret-Ausgabe prüfen.
- Ein Compose-Check beweist weder Geräteerreichbarkeit noch korrektes
  Ladeverhalten.
- Deployment oder Ladetest nur nach ausdrücklichem Auftrag.
