# MediaServer Infrastructure

Complete Docker-based media server stack running on Proxmox VE with GPU acceleration and optimized storage tiering.

## 🎯 Overview

This infrastructure provides a self-hosted media automation and management platform with:
- **Media Server**: Jellyfin with NVIDIA GPU transcoding
- **Content Automation**: Sonarr, Radarr, Prowlarr, SABnzbd (via VPN)
- **Photo Management**: Immich with ML-powered features
- **Request System**: Seerr for user requests
- **Infrastructure Management**: Homepage, Dozzle (logs), Watchtower (updates), Duplicati (backups)
- **Energy**: evcc (EV charging control)
- **Smart Home**: Home Assistant OS as VM on the same host

**Performance**: Optimized for 10x faster thumbnail/poster loading through intelligent Hot/Cold storage tiering on SSD/HDD.

## 🏗️ Architecture

```
Proxmox VE 9.1.2 (Host: 192.168.30.2, 15GB RAM)
├── VM 100: haos11.3 (Home Assistant OS, 192.168.20.2)
├── LXC 103: adguard (DNS/Ad-Blocking, 192.168.30.3)
└── LXC 102: docker (mediaserver.girrbach: 192.168.30.32)
    ├── Docker Compose Stack: mediaserver/
    │   ├── VPN (Gluetun WireGuard)
    │   ├── Prowlarr (via VPN)
    │   ├── SABnzbd (Usenet)
    │   ├── Sonarr, Radarr
    │   ├── Jellyfin (NVENC GPU)
    │   ├── Seerr
    │   └── UmlautAdaptarr
    │
    ├── Docker Compose Stack: platform/
    │   ├── Homepage Dashboard
    │   ├── Dozzle (Logs), Watchtower (Updates)
    │   └── Duplicati (Backups)
    │
    ├── Docker Compose Stack: immich/
    │   ├── Immich Server
    │   ├── Machine Learning (CUDA)
    │   ├── PostgreSQL 14 (VectorChord)
    │   └── Redis (Valkey)
    │
    ├── Docker Compose Stack: energy/
    │   └── evcc (EV Charging, host network)
    │
    └── Docker Compose Stack: homeassistant/  [noch nicht deployed]
        └── Mosquitto (MQTT Broker)
```

> **Hinweis**: Home Assistant läuft NICHT extern, sondern als VM 100 auf demselben
> Proxmox-Host — relevant fürs RAM-Budget (siehe unten). Der Ordner `homeassistant/`
> in diesem Repo enthält HA-Dashboards/Automationen (werden manuell in HA eingespielt,
> siehe `homeassistant/SETUP_GUIDE.md`) plus einen noch nicht deployten Mosquitto-Stack.
> Aktiver MQTT-Broker laut Netzwerk-Doku: 192.168.30.7 — vor Deployment klären, sonst Doppelung.

### Infrastructure Layers

1. **Proxmox VE**: Type-1 hypervisor managing hardware resources
2. **LXC Container**: Unprivileged container for efficient Docker hosting
3. **Docker Compose**: Service orchestration in isolated stacks
4. **ZFS + XFS**: Optimized storage with redundancy and performance

### Why This Stack?

- **Proxmox over Bare Metal**: Hardware abstraction, GPU passthrough, snapshots
- **LXC over VM**: 2-3x less overhead, near-native I/O, easier management
- **Unprivileged LXC**: Security isolation without sacrificing Docker compatibility
- **ZFS Mirror**: Software RAID-1 redundancy without hardware controller
- **Docker Compose**: Reproducible deployments, easy updates, clear dependency management

## 🧠 RAM-Budget (15 GB Host)

**Baseline-Messung 2026-07-11**: Host 11 GB belegt + 2 GB Swap aktiv → überbucht.
Nominale Zuteilungen summierten sich auf ~20 GB (LXC 102: 12 GB, HA-VM: 6 GB, AdGuard: 1 GB, ARC: 1 GB).
Der Docker-LXC nutzte real nur **3,8 GB von 12 GB**.

### Ziel-Budget

| Verbraucher | Zuteilung alt | Ziel | Status |
|---|---|---|---|
| ZFS ARC | 1 GB | 1 GB | ✅ (seit April 2026) |
| Proxmox-Host-Overhead | ~1 GB | ~1 GB | — |
| VM 100 Home Assistant | 6 GB | **4 GB** | ⬜ auf Proxmox anpassen |
| LXC 103 AdGuard | 1 GB | 1 GB | ✅ |
| LXC 102 Docker | 12 GB | **8 GB** | ⬜ nach 1 Woche stabiler Limits |

Anpassung auf dem Proxmox-Host (erst nach Bewährungsphase der Container-Limits):
```bash
# HA-VM auf 4GB (HA OS braucht typisch 2-3GB; vorher in HA prüfen: Einstellungen → System → Hardware)
qm set 100 --memory 4096
# Docker-LXC auf 8GB
pct set 102 --memory 8192
```

### Container-Limits & Baseline

Alle Services haben seit Juli 2026 `mem_limit` (bzw. `deploy.resources.limits.memory` bei
GPU-Services) im Compose-File. Baseline (idle) zur Einordnung:

| Container | Idle gemessen | Limit |
|---|---|---|
| immich_server | 751 MB | 2 GB |
| immich_postgres | 720 MB | 1,5 GB |
| jellyfin | 453 MB | 4 GB (4K-Transcode-Headroom) |
| duplicati | 350 MB | 1 GB |
| immich_machine_learning | 287 MB (Modelle entladen) | 3 GB |
| radarr / sonarr / prowlarr / seerr | 135–195 MB | je 512 MB |
| Rest (vpn, sabnzbd idle, homepage, dozzle, watchtower, redis, umlautadaptarr, evcc) | < 110 MB | 128 MB – 1 GB |

**Größter Einzelhebel**: In `immich/.env` setzen:
```bash
MACHINE_LEARNING_MODEL_TTL=300  # ML-Modelle nach 5 min Idle aus dem RAM entladen
```
(Erste Suche/Gesichtserkennung nach Idle dauert dann ~10 s länger — Modell lädt nach.)

### Gestrichene Dienste (Juli 2026, ~430 MB + Update-Fläche gespart)

code-server, Gitea, Huntarr, Profilarr, Immich Power-Tools, Easynews-Indexer, voice/Asterisk (nie deployed).
Deployment der Streichung: `docker compose up -d --remove-orphans` je Stack.
Die `/config/...`-Verzeichnisse der entfernten Dienste erst nach Bewährungsfrist löschen.

## 💾 Storage Architecture

### Hot/Cold Tiering Strategy

```
SSD (600+ MB/s)                    HDD (150-200 MB/s)
├─ Frequent Access                 ├─ Sequential Streaming
├─ Random I/O                      ├─ Long-term Storage
├─ Databases                       └─ Archival Data
└─ Active Processing
```

### Mount Points

| Mount | Size | Type | Usage | Proxmox Mount |
|-------|------|------|-------|---------------|
| `/config` | 30GB | ZFS SSD | Service configurations | mp0: subvol-102-disk-1 |
| `/data/cache` | 200GB | ZFS SSD | Hot data (thumbnails, transcodes, DB) | mp1: subvol-102-disk-3 |
| `/data/usenet` | 200GB | ZFS SSD | SABnzbd active downloads | mp2: subvol-102-disk-2 |
| `/data/media` | 11TB | XFS HDD | Original media (photos, movies, TV) | mp3: /dev/sda1 |

### Storage Distribution

```
/data/cache/ (SSD - 200GB)
├── immich/
│   ├── thumbs/          35GB  (CRITICAL: 10x performance vs HDD)
│   ├── encoded-video/   45GB  (Transcoded media)
│   ├── profile/         <1GB  (Profile pictures)
│   ├── upload/          Temp  (Staging area)
│   └── backups/         5GB   (Immich backups)
├── postgres/
│   └── immich/          2GB   (Database files)
├── jellyfin/
│   ├── cache/           361MB (Image cache)
│   └── transcodes/      Temp  (Active video transcodes)
└── [reserved for future services]

/data/usenet/ (SSD - 200GB)
├── incomplete/          Active downloads
└── complete/            Finished, pending processing

/data/media/ (HDD - 11TB)
├── immich-archive/
│   └── library/         480GB (Original photos)
├── movies/              4TB   (Radarr managed)
└── tv/                  2TB   (Sonarr managed)

/config/ (SSD - 30GB)
├── mediaserver/         17GB  (Jellyfin metadata: 14GB)
├── platform/            458MB
├── immich/              Docker compose location
└── energy/evcc/         evcc config + DB
```

### Performance Impact

| Data Type | Old Location | New Location | Speed Improvement |
|-----------|--------------|--------------|-------------------|
| Immich Thumbnails | HDD (150 MB/s) | SSD (600 MB/s) | **10x faster** (2-5s → 0.2s) |
| Jellyfin Posters | HDD | SSD | **Instant** after cache |
| PostgreSQL | Already SSD | SSD | No change (99.5% cache hit) |
| Video Transcoding | HDD | SSD | 3-5x faster I/O |

## 🖥️ Hardware

### CPU & Memory
- **CPU**: Intel Core i5-4670K @ 3.40GHz (4 cores, no HT, Haswell 2013)
- **RAM**: Host 15GB total — Verteilung siehe [RAM-Budget](#-ram-budget-15-gb-host)

### GPU (NVIDIA GTX 1660 SUPER)
- **VRAM**: 6GB GDDR6, Turing (2019)
- **Encoder**: NVENC Gen 6 (H.264, HEVC), max 3 simultaneous streams
- **Decoder**: NVDEC (h264, hevc, vc1, vp8, vp9); kein AV1
- **Used By**: Jellyfin (Transcoding + HDR-Tonemapping), Immich ML (CUDA)
- **Power Limit**: 100W (reduziert von 125W, Dez 2025)

### Storage Hardware

#### SSD Pool (ZFS Mirror `ssd_mirror`)
- 2x Intel SSDSC2BX016T4N Enterprise SSD, 1.6TB (1.45TB usable, RAID-1)
- `compression=lz4`, `atime=off`, `xattr=sa`, `autotrim=on`
- `recordsize=16K` für /config (kleine Dateien), `128K` für /data/cache

#### HDD
- WD Red 12TB (WD120EMFZ), XFS, APM 128 (~5min Spin-down)

## 🎬 Jellyfin Optimization

| Setting | Value | Reason |
|---------|-------|--------|
| **Hardware Acceleration** | nvenc | NVIDIA GPU encoding |
| **Tonemapping** | Enabled (bt2390) | HDR→SDR on GPU (5-10x faster than CPU) |
| **Throttling** | Enabled (180s delay) | Energy saving during pause/buffer |
| **Encoder Preset** | auto | Jellyfin intelligently chooses P4-P5 |
| **Subtitle Extraction** | Enabled | Pre-extract for instant display |
| **Audio VBR** | Enabled | Smaller files, better quality |
| **Transcoding Path** | /cache/transcodes | On SSD for fast I/O |

**Expected Performance**: 2-3 simultane 4K-HEVC→1080p-Transcodes, 5-8x 1080p H.264.
Settings: Dashboard → Playback → Hardware Acceleration.

## 📸 Immich Configuration

### Volume Mounts
Immich uses `/data/` internally (controlled by `UPLOAD_LOCATION` env variable):

```yaml
volumes:
  - /data/media/immich-archive/library:/data/library     # Originals on HDD
  - /data/cache/immich/thumbs:/data/thumbs               # Hot data on SSD
  - /data/cache/immich/encoded-video:/data/encoded-video # Hot data on SSD
  - /data/cache/immich/profile:/data/profile
  - /data/cache/immich/upload:/data/upload               # Upload staging
  - /data/cache/postgres/immich:/var/lib/postgresql/data # DB on SSD
```

### API Keys
API-Keys (Andy/admin, Kerstin) liegen in `immich/.env` — nicht im Repo.

### Bulk Upload
Use `immich-go` for efficient bulk uploads:
```bash
immich-go upload from-google-photos   # Google Takeout import
immich-go upload from-folder /path    # Local folder import
```

## 🔧 Configuration Management

### Environment Variables
All stacks use `.env` files for configuration:

**Secrets** (never in docker-compose or docs):
- API keys (Jellyfin, *arr services, Immich)
- VPN credentials (WireGuard keys)
- Database passwords

**Environment-specific**:
- Host configuration (MEDIASERVER_HOST, PROXMOX_HOST)
- Service ports, TZ, PUID/PGID, storage paths

### Docker Compose Pattern
- All files use `.yaml` extension (not `.yml`)
- Deployed unter `/config/<stack>/docker-compose.yaml` (mediaserver, platform, immich, energy)
- Use `${VARIABLE}` syntax for `.env` values
- Homepage uses `{{HOMEPAGE_VAR_*}}` placeholders
- **Jeder Service hat ein Memory-Limit** (`mem_limit` bzw. `deploy.resources.limits.memory`)

## 🚀 Common Tasks

### Deploy/Update Stack
```bash
cd /config/mediaserver  # oder platform, immich, energy
docker compose pull
docker compose up -d --remove-orphans
```

### View Logs
```bash
docker compose logs -f jellyfin
docker compose logs --tail 100 sonarr
# Oder Dozzle Web-UI (in Homepage)
```

### Check Container Status & RAM
```bash
docker compose ps
docker stats --no-stream --format "table {{.Name}}\t{{.MemUsage}}"
```

### Monitor Storage
```bash
zpool status ssd_mirror
zpool list -o name,size,alloc,free,frag,health
df -h /data/cache /data/media /config
du -h --max-depth=2 /data/cache | sort -h
```

### Fix Permissions
```bash
chown -R 1000:1000 /data/cache/immich
chown -R 1000:1000 /data/cache/postgres/immich
docker compose restart immich-server
```

## 🛠️ Troubleshooting

### Proxmox-Kernel-Crash nach Update (historisch)
Nach Crashes durch Kernel-Update + manuellem NVIDIA-.run-Treiber:
```bash
apt-mark unhold proxmox-kernel-7.0 proxmox-default-kernel
nvidia-uninstall
apt install nvidia-driver-headless nvidia-open-kernel-dkms  # apt-verwaltet, keine manuellen Rebuilds
sed -i 's/^GRUB_DEFAULT=.*/GRUB_DEFAULT=0/' /etc/default/grub
update-grub
```

### Container wird OOM-gekillt (neues Memory-Limit zu knapp)
**Symptome**: Container restartet unerwartet, `docker inspect <name> | grep OOMKilled` zeigt `true`
**Lösung**: Limit im Compose-File des Stacks erhöhen (Baseline-Tabelle oben als Referenz), `docker compose up -d`

### Slow Thumbnail Loading
```bash
ls -la /data/cache/immich/thumbs | head   # Owner muss 1000:1000 sein
chown -R 1000:1000 /data/cache/immich
docker compose restart immich-server
```

### GPU Not Detected
```bash
docker exec jellyfin nvidia-smi                       # GPU im Container sichtbar?
cat /etc/pve/lxc/102.conf | grep devices.allow        # auf Proxmox: c 195:* rwm
ls -l /dev/nvidia*                                    # im LXC: nvidia0-5
pct stop 102 && pct start 102                         # falls nötig
```

### ZFS Pool Degraded
```bash
zpool status -v ssd_mirror
zpool clear ssd_mirror              # nach behobenem Hardware-Fehler
zpool replace ssd_mirror <old> <new>  # bei Defekt
```
**Erfahrungswert**: 159GB resilvered in ~10 Minuten (314 MB/s)

### High Swap Usage (Host)
```bash
free -h && zpool status             # ARC prüfen (soll: 1GB max)
cat /sys/module/zfs/parameters/zfs_arc_max   # 1073741824
docker stats --no-stream | sort -k7 -h      # Memory-Hogs finden
```

### Transcoding Issues
1. Jellyfin Dashboard → Playback → Hardware Acceleration
2. Tonemapping, Throttling, Subtitle Extraction aktiv?
3. NVENC in "Show encoding information" sichtbar?
4. `docker compose restart jellyfin`

## 🔐 Security & Networking

### VPN Configuration
- **Provider**: Custom WireGuard via Gluetun
- **Routed Services**: Prowlarr (network_mode: service:vpn)
- **Firewall Subnet**: `192.168.30.0/24`, DNS: `192.168.30.3` (AdGuard)

### File Sharing (Windows Backups)
- **Samba/NFS laufen aktuell NICHT** (Port 445/2049 zu — Stand Juli 2026).
- Windows-Backups laufen stattdessen per SSH-Script: siehe `immich/backup-to-local.ps1`.

### Port Mapping (Auswahl)
Homepage 3000 · Jellyfin 8096 · Immich 2283 · Seerr 5055 · evcc 7070 · Samba 445 · NFS 2049

## 🚨 Offene Punkte / Security-TODO

> Bewusst zurückgestellt (Stand Juli 2026) — bei nächster Gelegenheit abarbeiten:

1. **Secrets rotieren + aus Git-History entfernen.** In früheren Commits (und bis Juli 2026 im
   Working Tree) lagen im Klartext: WireGuard-Private-Key + VPN-Zugangsdaten + IPTV-Credentials
   (`mediaserver/readme.md`), Immich-API-Keys (`README.md`, `immich/readme.md`), *arr-API-Keys.
   → Alle betroffenen Keys/Passwörter neu generieren; danach optional `git filter-repo`.
2. **Postgres-Port 5432** ist auf dem Host exponiert (`immich/docker-compose.yaml`) — auf
   internes Docker-Netz beschränken, falls kein externer Zugriff nötig.
3. **Mosquitto-Doppelung klären**: Repo-Stack `homeassistant/` vs. laufender Broker 192.168.30.7.
4. **HA-VM 6→4 GB und LXC 102 12→8 GB** nach Bewährungsphase der Container-Limits (siehe RAM-Budget).

## 📊 Performance History

### Dezember 2025 — Storage & Encoding
Immich-Hot-Data + Jellyfin-Cache auf SSD migriert, Permissions gefixt, ZFS-Pool repariert
(resilver 159GB/9:52), GPU-Tonemapping aktiviert.
**Ergebnis**: Thumbnails 2-5s → 0.2-0.5s (10x), HDR-Transcoding CPU → GPU.

### 19. Dezember 2025 — Power & Performance
GPU-Powerlimit 125→100W (Idle 8.5→4.0W), autotrim an, Swappiness 10, unnötige Host-Services
deaktiviert (spiceproxy, nfs-blkmap, postfix), CPU-Governor schedutil, HDD APM 128.
**Ergebnis**: ~8-15W gespart (~40-60€/Jahr).

### 7. April 2026 — NVIDIA OOM-Crash & ZFS ARC
**Problem**: Host alle ~3 Tage eingefroren. **Ursache**: ARC 8GB verdrängte NVIDIA-Treiber-RAM
(`NV_ERR_NO_MEMORY`). **Fix**: ARC auf 1GB (`/etc/modprobe.d/zfs.conf`:
`options zfs zfs_arc_max=1073741824`). **Ergebnis**: 6.3GB verfügbar, Swap nahe null.

### 11. Juli 2026 — RAM-Budget & Ausmisten
**Problem**: Host-RAM überbucht (nominal ~20GB auf 15GB), 2GB Swap aktiv; Doku-Drift.
**Maßnahmen**: 7 Dienste gestrichen (~430MB), Memory-Limits für alle Container, Immich-ML
Model-TTL, RAM-Budget dokumentiert, Doku auf Ist-Zustand konsolidiert.

## 🔗 Netzwerk-Übersicht

| Service | URL | Ort |
|---|---|---|
| Proxmox | https://192.168.30.2:8006 | Host |
| Home Assistant | http://192.168.20.2:8123 | **VM 100 auf Proxmox** |
| AdGuard Home | http://192.168.30.3 | **LXC 103 auf Proxmox** |
| Mediaserver (Docker) | 192.168.30.32 | **LXC 102 auf Proxmox** |
| evcc | http://192.168.30.32:7070 | Docker (energy-Stack) |
| Node-RED | http://192.168.30.5:1880 | extern |
| Zigbee2MQTT | http://192.168.30.4:8080 | extern |
| MQTT Broker | 192.168.30.7 | extern (s. Security-TODO #3) |
| Unifi (Dream Machine) | https://192.168.10.1 | extern |
| Fritz!Box | http://192.168.0.1 | Router |

### Network Segments
- `192.168.0.x` — Fritz!Box WAN/main
- `192.168.10.x` — LAN (Clients, Printer, UniFi)
- `192.168.20.x` — IoT (HA, Zigbee, Fritz DECT)
- `192.168.30.x` — Server (Proxmox, LXCs, MQTT, Node-RED)

## 📝 Important Notes

### File Permissions (CRITICAL!)
- **All data directories MUST have ownership**: `1000:1000`
- **After any rsync/copy**: Always run `chown -R 1000:1000`
- **Symptom of wrong permissions**: Slow loading, permission errors in logs

### Backup Strategy
1. **Immich photos → lokaler Windows-Rechner**: `immich/backup-to-local.ps1` spiegelt
   die Originale nach `G:\immich` (Skip vorhandener Dateien, Lösch-Sync mit 10%-Bremse)
   und kopiert den neuesten Immich-DB-Dump nach `G:\immich-db-backup` (Rotation: 7).
   Immich erzeugt die DB-Dumps selbst nächtlich um 02:00 unter `/data/cache/immich/backups`.
2. **Duplicati**: Immich-Fotos in Cloud (nightly), `/config` (weekly);
   Retention 30/14 Versionen.

---

**Infrastructure Version**: Juli 2026
**Last Major Update**: RAM-Budget, Service-Ausmisten, Memory-Limits
**Maintained By**: Andy Girrbach
