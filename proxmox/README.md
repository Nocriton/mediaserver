# Proxmox

- Typ: Hostbetriebs- und Virtualisierungs-Unterprojekt
- Zielsystem: gemeinsamer Proxmox-VE-Host mit VM 100 und LXCs 102/103
- Repository-Status: Hostarchitektur und Betriebsnotizen werden hier gebündelt
- Live-Status: vor operativen Aussagen neu über `ssh mediaserver` prüfen

## Zweck und Erfolgskriterium

Dieses Projekt beschreibt den Host, auf dem die übrigen Unterprojekte betrieben
werden. Erfolg bedeutet, dass Host, Gäste, Ressourcen, Storage, Kernel/GPU und
Rückwege nachvollziehbar dokumentiert und sicher prüfbar sind.

## Im Scope

- Proxmox-Host und seine Betriebsgrundlagen;
- VM 100 für Home Assistant;
- LXC 102 für Docker/Medien- und Betriebsdienste;
- LXC 103 für AdGuard Home;
- RAM-Budget, ZFS, externe Mounts, Kernel, NVIDIA/GPU und Boot-Rückweg;
- betriebliche Prüfungen über `ssh mediaserver`.

## Nicht im Scope

- Fachkonfiguration von Jellyfin, Immich, evcc, Home Assistant oder UniFi;
- Docker-Compose-Definitionen und Container-Updates;
- Backup- oder Restore-Läufe ohne ausdrücklichen Auftrag;
- Secrets und ignorierte Laufzeitdaten.

## Verbindlicher Zugang

Der gemeinsame SSH-Einstiegspunkt für Prüfungen und beauftragte Arbeiten ist:

```bash
ssh mediaserver
```

Vor einer Änderung ist zu prüfen, auf welcher Zielschicht die Sitzung landet
und ob die benötigten Rechte vorhanden sind. Für reine Prüfungen sind bevorzugt
lesende Kommandos zu verwenden. Neustarts, `qm set`, `pct set`, Storage-
Änderungen, Snapshots, Restores und Deployments benötigen einen ausdrücklichen
Auftrag.

## Bekannter Architekturbezug

Die aktuelle Architektur ist in der Root-README beschrieben. Die relevanten
Gastinstanzen sind VM 100 (Home Assistant), LXC 102 (Docker) und LXC 103
(AdGuard Home). Die Root-README enthält außerdem historische Betriebsbefunde;
deren Aktualität ist vor einer Live-Entscheidung erneut zu prüfen.

## Konfiguration und Secrets

Hostkonfiguration, Proxmox-Clusterdateien, SSH-Schlüssel, Tokens und sonstige
Laufzeitdaten liegen außerhalb dieses Unterprojekts. Dokumentiert werden nur
Namen, Rollen und sichere Verfahrenshinweise, niemals Secret-Werte.

## Verifikation

| Ebene | Beispiel | Statusregel |
|---|---|---|
| Statisch | Doku, Projektgrenzen, Querverweise | lokal prüfen |
| Host | `pveversion`, `uname -r`, `zpool status` | über SSH neu messen |
| Gäste | `qm status 100`, `pct status 102/103` | über SSH neu messen |
| Betrieb | Neustart, Restore, Failover | nur mit Auftrag und Rückweg |

Ein dokumentierter früherer Messwert ist kein Beleg für den aktuellen
Laufzeitzustand.

## Offene Fragen

- Welcher konkrete Host bzw. welche Zielschicht wird durch den SSH-Alias
  `mediaserver` erreicht?
- Welche Proxmox-Host- und Gastprüfungen sollen als wiederholbares Skript in
  diesem Unterprojekt versioniert werden?

## Verwandte Dokumente

- [`../README.md`](../README.md) – Gesamtarchitektur, Ressourcen und Historie
- [`../.ai/PROJECTS.md`](../.ai/PROJECTS.md) – Projekt-Routing
- [`../.ai/WORKFLOW.md`](../.ai/WORKFLOW.md) – Prüf- und Änderungsablauf
