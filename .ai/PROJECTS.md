# Projektkarte

Die fachlichen Verzeichnisse dieses Repositories sind Unterprojekte. Ihre Grenze
ist Verantwortung und Lebenszyklus, nicht allein eine Compose-Datei.

## Unterprojekte

| Pfad | Typ und Verantwortung | Einstieg | Besondere Grenze |
|---|---|---|---|
| `proxmox/` | Hostbetrieb, Virtualisierung und Ressourcen des gemeinsamen Proxmox-Systems | `proxmox/AGENTS.md`, dann `proxmox/README.md` | Host-, VM-, LXC-, Kernel-, Storage- und Ressourcenänderungen sind betriebskritisch |
| `mediaserver/` | Medien-Automation und -Bereitstellung; Compose ist ein Teil des Projekts | `mediaserver/AGENTS.md`, dann `mediaserver/readme.md` | VPN-Kopplung, gemeinsames Datenlayout, Hardlinks und GPU-Nutzung bewahren |
| `platform/` | Betriebs- und Managementdienste für die übrige Umgebung | `platform/AGENTS.md`, dann `platform/README.md` | Docker-Socket, automatische Updates und Backups haben projektübergreifende Wirkung |
| `immich/` | Fotoverwaltung, ML, Datenbank und lokaler Backup-Workflow | `immich/AGENTS.md`, dann `immich/readme.md` | Backup-Skript kann lokale Dateien löschen; Laufzeitdaten liegen nicht im Repo |
| `energy/` | EV-Ladesteuerung mit evcc | `energy/AGENTS.md`, dann `energy/readme.md` | Host-Netzwerk, Discovery und Datenpfade bewahren |
| `homeassistant/` | Eigenes Smart-Home-Produktprojekt mit UX, Automationen, Planung und HAOS-Bezug | `homeassistant/AGENTS.md`, dann `homeassistant/readme.md`, `homeassistant/HANDOFF.md` und `homeassistant/PLAN.md` | Nicht als bloßen Mosquitto-Stack behandeln; Repository- und Live-Zustand sind getrennt |
| `unifi/` | Analysewerkzeug für einen extern laufenden UniFi-Controller | `unifi/AGENTS.md`, dann `unifi/readme.md` | Kein Docker-Projekt; Rohdaten und Remote-Zugriff sind sensibel |

## Repository- und Supportbereiche

| Pfad | Rolle | Regel |
|---|---|---|
| `.ai/` | AI-Navigation, Arbeitsweise, Übergabe, Prüfungen, offene Fragen, Entscheidungen und Learnings | keine beweglichen Betriebsfakten duplizieren |
| `.github/` | GitHub-spezifische Konfiguration | AI-Datei ist Adapter mit minimaler Fail-safe-Kopie auf `/AGENTS.md` |
| `.vscode/` | lokale Editor-Einstellungen | Auto-Freigaben gelten nicht als Auftrag für Remote-Aktionen |
| `.agents/` | derzeit leer; Zweck nicht bestätigt | nicht als Instruktionsquelle behandeln oder befüllen, bevor der Zweck geklärt ist |
| `cert/` | ignorierter, sensibler Laufzeitbereich | kein Unterprojekt; ohne ausdrücklichen Auftrag weder lesen noch ändern |
| `scripts/` | sichere lokale Repository-Prüfwerkzeuge | keine Remote- oder Live-Aktionen im Standardlauf |

## Root-Ebene

`README.md` beschreibt Gesamtarchitektur, Betrieb, Historie und offene Punkte. Sie
ist umfangreiche Fachdokumentation, aber kein Ersatz für eine aktuelle
Live-Prüfung. Projektübergreifende Änderungen beginnen an der Root-Ebene und
werden anschließend in jedem betroffenen Unterprojekt separat geprüft.
