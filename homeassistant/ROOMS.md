# Etagen, Räume und Labels

Stand: 16. Juli 2026

Das Hausmodell ist die gemeinsame semantische Basis für Dashboards, Sprachsteuerung und Automationen. Seine Bereinigung ist kein Selbstzweck: Räume und Labels sollen insbesondere eine verständliche Navigation, dynamische Karten und robuste Bereichsaktionen ermöglichen.

## Vorgeschlagenes Zielmodell

| Etage | Räume |
|---|---|
| Untergeschoss (`ug`) | Keller |
| Erdgeschoss (`eg`) | Büro, Garten |
| 1. Obergeschoss (`1_og`) | Florian Kinderzimmer, Manuel Kinderzimmer, Wohnzimmer, Esszimmer, Küche, Bad, Klo |
| 2. Obergeschoss (`2_og`) | Schlafzimmer; der frühere Dachboden ist heute Teil des Schlafzimmers |

## Labels statt künstlicher Räume

- `Hidden` wird ein Label, kein physischer Raum. Ein Label ist ein zusätzliches Merkmal wie ein Aufkleber: Ein versteckter Zwischenstecker kann gleichzeitig im Raum `Wohnzimmer` liegen und das Label `Hidden` tragen. Dadurch bleibt der Standort korrekt, während Dashboards das Gerät über das Label ausblenden können.
- Infrastruktur ohne sinnvollen Standort darf ohne Raum bleiben. Beispiele sind Home Assistant Core, Integrationen, Apps, Backups und virtuelle Geräte.
- Später sinnvolle weitere Labels: `Infrastruktur`, `Diagnose`, `Batterie`, `Wartung` und `Dashboard ausblenden`.

## Abgleich mit dem aktuellen Bestand

| Aktueller Bereich | Ziel | Vorgehen |
|---|---|---|
| Bad | Bad, 1. OG | beibehalten und Etage setzen |
| Büro | Büro, EG | beibehalten und Etage setzen |
| Esszimmer | Esszimmer, 1. OG | beibehalten und Etage setzen |
| Hidden | Label `Hidden` | Geräte prüfen, physischen Raum setzen, Label ergänzen; Bereich zuletzt entfernen |
| Keller | Keller, UG | beibehalten und Etage setzen |
| Kinderzimmer | Florian Kinderzimmer, 1. OG | Bereich umbenennen und Etage setzen |
| Küche | Küche, 1. OG | beibehalten und Etage setzen |
| Musikzimmer | Manuel Kinderzimmer, 1. OG | Bereich umbenennen und Etage setzen |
| Outdoor | Garten, EG | Bereich umbenennen und Etage setzen; `Outdoor` kann zusätzlich als Label verwendet werden |
| Schlafzimmer | Schlafzimmer, 2. OG | beibehalten und Etage setzen |
| Wohnzimmer | Wohnzimmer, 1. OG | beibehalten und Etage setzen |
| nicht vorhanden | Klo, 1. OG | neu anlegen |
| nicht vorhanden | Dach/Dachboden | kein eigener Bereich; gehört heute zum Schlafzimmer |

## Festgelegte Entscheidungen

1. `Kinderzimmer` wird `Florian Kinderzimmer`.
2. `Musikzimmer` wird `Manuel Kinderzimmer`.
3. Der frühere Dachboden gehört heute zum Schlafzimmer und wird kein eigener Bereich.
4. `Outdoor` wird der physische Bereich `Garten` im Erdgeschoss.
5. `Hidden` wird als Label geführt; der gleichnamige Bereich wird erst nach der Gerätemigration entfernt.

Bereiche werden nach Möglichkeit umbenannt statt gelöscht und neu angelegt. Dadurch bleiben vorhandene Gerätezuordnungen erhalten.
