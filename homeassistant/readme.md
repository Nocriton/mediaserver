# Home-Assistant-Ordner (homeassistant/)

Home Assistant selbst läuft als **VM 100 (haos11.3) auf dem Proxmox-Host** (192.168.20.2:8123) —
nicht als Docker-Container. Dieser Ordner enthält:

| Inhalt | Zweck |
|---|---|
| `dashboards/` | Lovelace-Dashboards (Familie, Energie) — manuell in HA einspielen |
| `automations/` | Automationen (VELUX-Klima, Hausgeräte, Solar, Garten, Routinen) |
| `SETUP_GUIDE.md` | Schritt-für-Schritt-Anleitung zum Einspielen + Entity-ID-Checkliste |
| `docker-compose.yaml` | Mosquitto (MQTT-Broker) — **noch nicht deployed** |

> ⚠️ Vor dem Mosquitto-Deployment klären: Laut Netzwerk-Doku läuft bereits ein
> MQTT-Broker auf 192.168.30.7. Entweder den bestehenden weiternutzen oder die
> Migration sauber planen — nicht beide parallel betreiben.
