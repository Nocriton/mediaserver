# Lokale AI-Regeln: Proxmox

Diese Datei ergänzt `/AGENTS.md` nur für `proxmox/`.

## Einstieg und Scope

- Lies zuerst `README.md` und danach nur die für die Aufgabe betroffene
  Hostbetriebsdokumentation.
- Betriebliche Prüfungen beginnen über den vorgesehenen SSH-Einstiegspunkt
  `ssh mediaserver`.
- Dieses Projekt verantwortet den gemeinsamen Proxmox-Host und seine VMs/LXCs;
  die Fachkonfiguration der darin laufenden Projekte bleibt getrennt.

## Besondere Risiken

- Änderungen an Host, Kernel, Bootloader, GPU, ZFS, VM- oder LXC-Ressourcen
  können mehrere Unterprojekte gleichzeitig ausfallen lassen.
- Vor Änderungen an Storage, Netzwerk, Kernel oder Ressourcen müssen Ziel,
  Rückweg und betroffene Gäste ausdrücklich geprüft werden.
- SSH-Kommandos sind nicht automatisch eine Freigabe für Neustart, Migration,
  Snapshot-, Restore- oder andere zustandsverändernde Aktionen.

## Prüfung

- Statische Änderungen an dieser Dokumentation gegen `.ai/PROJECTS.md` und die
  Root-README abgleichen.
- Live-Befunde über `ssh mediaserver` mit Datum, Ziel und konkretem Kommando
  dokumentieren.
- Nur ausdrücklich beauftragte Host- oder Gaständerungen ausführen; reine
  Dokumentationsaufträge führen keine Remote-Aktion aus.
