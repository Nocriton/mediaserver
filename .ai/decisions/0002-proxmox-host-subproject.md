# 0002 – Proxmox als Hostbetriebs-Unterprojekt

- Status: bestätigt
- Datum: 2026-07-20
- Betroffene Projekte: `proxmox/` und alle darauf betriebenen Unterprojekte

## Kontext

Die übrigen Unterprojekte laufen auf einem gemeinsamen Proxmox-System mit
VMs/LXCs. Der Hostbetrieb, Ressourcenhaushalt, Kernel/GPU, Storage und die
Gäste benötigen deshalb eine eigene fachliche Grenze.

## Entscheidung

`proxmox/` wird als eigenständiges Unterprojekt für den gemeinsamen
Hostbetrieb geführt. Betriebliche Prüfungen und beauftragte Arbeiten beginnen
über den SSH-Einstiegspunkt `ssh mediaserver`. Die konkrete Zielschicht und die
verfügbaren Rechte werden vor zustandsverändernden Aktionen geprüft.

## Folgen

- Host-, VM-, LXC-, Kernel-, GPU-, Storage- und Ressourcenfragen werden nach
  `proxmox/` geroutet.
- Fachkonfigurationen bleiben in den jeweiligen Unterprojekten.
- Ein SSH-Zugang ist ein Arbeitsweg, aber keine automatische Freigabe für
  Neustarts, Migrationen, Snapshots, Restores oder Deployments.
