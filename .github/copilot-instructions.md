# MediaServer Infrastructure — AI Assistant Context

Docker-Compose-Infrastruktur für einen Homeserver auf `mediaserver.girrbach` (Proxmox VE).
Die maßgebliche, ausführliche Doku ist die [Root-README](../README.md) — diese Datei fasst
das Nötigste für Code-Assistenten zusammen.

## Architektur (Stand Juli 2026)

```
Proxmox VE 9.1.2 (192.168.30.2, 15GB RAM, i5-4670K, GTX 1660 SUPER)
├── VM 100:  haos11.3 — Home Assistant OS (192.168.20.2) — läuft LOKAL, nicht extern!
├── LXC 103: adguard — DNS/Ad-Blocking (192.168.30.3)
└── LXC 102: docker (192.168.30.32) — alle Compose-Stacks:
    ├── mediaserver/  vpn(Gluetun), sabnzbd, prowlarr(via VPN), radarr, sonarr,
    │                 jellyfin(NVENC), seerr, umlautadaptarr
    ├── platform/     homepage, watchtower, dozzle, duplicati
    ├── immich/       immich-server, immich-ml(CUDA), postgres(VectorChord), redis(Valkey)
    ├── energy/       evcc (host network)
    └── homeassistant/ mosquitto [NICHT deployed — Broker-Doppelung mit 192.168.30.7 klären]
```

**Gestrichen (Juli 2026, nicht wieder einführen ohne Rückfrage)**: code-server, Gitea,
Huntarr, Profilarr, Immich Power-Tools, Easynews-Indexer, Asterisk.

## Konventionen

- Compose-Dateien heißen `docker-compose.yaml` (nicht `.yml`), deployed unter `/config/<stack>/`
- Secrets & umgebungsspezifische Werte NUR über `${VARIABLE}` aus `.env` — **niemals**
  Klartext-Secrets in Compose-Dateien, Readmes oder diese Datei schreiben
- Homepage nutzt `{{HOMEPAGE_VAR_*}}`-Platzhalter, injiziert via Environment
- **Jeder Service braucht ein Memory-Limit** (`mem_limit`; bei GPU-Services
  `deploy.resources.limits.memory` neben der GPU-Reservation) — Host hat nur 15GB
- PUID/PGID = 1000; nach Datei-Kopien immer `chown -R 1000:1000`
- Neue Dienste: RAM-Fußabdruck gegen das RAM-Budget in der Root-README abwägen

## RAM-Budget (kritisch!)

Host 15GB ist knapp: ZFS ARC fest auf 1GB (`zfs_arc_max=1073741824` — NICHT erhöhen,
8GB-ARC hat 2026 NVIDIA-Treiber-OOM und Host-Freezes verursacht). Ziel: HA-VM 4GB,
LXC 102 8GB. Details/Baseline: Root-README, Abschnitt "RAM-Budget".

## Storage

- **Hot (SSD, ZFS mirror)**: `/config` (Configs), `/data/cache` (Thumbnails, Transcodes,
  Postgres), `/data/usenet` (Downloads)
- **Cold (HDD, XFS)**: `/data/media` (Filme, Serien, Foto-Originale)
- Immich-Hot-Data MUSS auf SSD bleiben (10x-Performance); Postgres ebenso

## Netzwerk-Segmente

`192.168.0.x` Router · `10.x` LAN/Clients · `20.x` IoT (HA, Zigbee) · `30.x` Server
(Proxmox, LXCs, Node-RED 30.5, Zigbee2MQTT 30.4, MQTT 30.7)

## Häufige Befehle

```bash
cd /config/<stack> && docker compose pull && docker compose up -d --remove-orphans
docker stats --no-stream --format "table {{.Name}}\t{{.MemUsage}}"
zpool status ssd_mirror
```

SSH-Shortcuts: `ssh proxmox` (Host), `ssh mediaserver` (LXC 102).

## Offene Punkte

Siehe "Offene Punkte / Security-TODO" in der Root-README (Secrets-Rotation ausstehend,
Postgres-Port exponiert, Mosquitto-Doppelung, RAM-Zuteilungen reduzieren).
