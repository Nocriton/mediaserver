# Energy-Stack (energy/)

## evcc — EV-Ladesteuerung

- Web-UI: `http://mediaserver.girrbach:7070`
- `network_mode: host` + `NET_ADMIN` für mDNS/Zeroconf-Discovery der Wallbox
- Config: `/config/energy/evcc/evcc.yaml` (read-only gemountet), DB unter `/config/energy/evcc/evcc-data`
- UDP-Port 8887 für Broadcast-Discovery; Jellyfins DLNA-Port 1900 ist deswegen deaktiviert (Konflikt)

Deployment:
```bash
cd /config/energy && docker compose up -d
```
