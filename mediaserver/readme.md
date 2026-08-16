# Media-Stack (mediaserver/)

Automatisierung und Bereitstellung von Filmen/Serien. Details zur Gesamtarchitektur: [Root-README](../README.md).

## Services

| Service | Port | Zweck |
|---|---|---|
| vpn (Gluetun) | 8888/8388/9696 | WireGuard-Tunnel; Prowlarr läuft darüber |
| sabnzbd | 8080 | Usenet-Downloads (nach `/data/usenet`) |
| prowlarr | 9696 (via vpn) | Indexer-Verwaltung |
| radarr | 7878 | Filme |
| sonarr | 8989 | Serien |
| jellyfin | 8096 | Media-Server (NVENC-GPU) |
| seerr | 5055 | Medien-Requests |
| umlautadaptarr | 5005/5006 | Umlaut-Fix für deutsche Releases |

Alle Secrets (API-Keys, WireGuard-Konfiguration, Zugangsdaten) liegen in `.env` — **nicht** in diesem Repo.
Service-URLs folgen dem Muster `http://mediaserver.girrbach:<Port>`.

## Datenlayout

```
/data
├── usenet/            # SSD: incomplete/ + complete/ (SABnzbd)
└── media/             # HDD: movies/ (Radarr), tv/ (Sonarr)
```

Hardlink-freundlich: Radarr/Sonarr und SABnzbd sehen denselben `/data`-Mount.

## Deployment

```bash
cd /config/mediaserver
./gpu-preflight.sh
docker compose pull && docker compose up -d --remove-orphans
```

### NVIDIA-Treiber-Synchronisation

Jellyfin und Immich ML verwenden dieselbe NVIDIA-GPU im Docker-LXC. Der
Kernel-Treiber kommt vom Proxmox-Host; NVML, CUDA und NVENC liegen im LXC.
Beide Versionen müssen identisch sein. Vor jedem Stack-Start prüft
`gpu-preflight.sh` deshalb diese Kopplung sowie die NVIDIA-Container-Runtime.

Nach einem Host-Treiberupdate:

```bash
cd /config/mediaserver
./gpu-preflight.sh --repair
docker start jellyfin immich_machine_learning
```

`--repair` installiert den passenden, apt-verwalteten NVIDIA-Userspace anhand
der im LXC sichtbaren Host-Kernelversion. Ein bloßer Jellyfin-Neustart behebt
keinen `nvml error: driver/library version mismatch`.

Die Versionskopplung ist ein Betriebsvertrag: Der Proxmox-Host darf keinen
NVIDIA-Treiber aktivieren, für den im LXC kein passender Userspace verfügbar
ist. Nach einer Reparatur sind `nvidia-smi`, `nvidia-container-cli info`, der
Jellyfin-Healthcheck und ein echter NVENC-Test zu prüfen.

## GPU-Transcoding-Notizen (VAAPI-Test, historisch)

Falls `renderD128`-Berechtigungen klemmen (Proxmox-Host):
```bash
# Udev-Regel /etc/udev/rules.d/99-dri.rules:
KERNEL=="renderD128", GROUP="video", MODE="0660"
```
Test im Container:
```bash
/usr/lib/jellyfin-ffmpeg/ffmpeg -vaapi_device /dev/dri/renderD128 \
  -f lavfi -i testsrc2=size=1280x720:rate=30 \
  -vf 'format=nv12,hwupload' -c:v h264_vaapi -t 5 -f mp4 /tmp/test.mp4
```
(Produktiv wird NVENC genutzt, nicht VAAPI — siehe Root-README.)
