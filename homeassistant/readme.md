# Home Assistant auf hohem Niveau

Dieses Projekt entwickelt die Home-Assistant-Instanz unter `http://192.168.20.2:8123/` zu einem zuverlässigen, hochwertigen und gern genutzten Smart Home. Die technische Bereinigung ist dafür ein wichtiges Fundament, aber nicht das eigentliche Ziel.

## Zielbild

Die fertige Installation verbindet fünf Qualitäten:

1. **Hervorragende Dashboards:** schnell, ruhig, konsistent und gezielt für Smartphone, Wandtablet und Desktop gestaltet.
2. **Hoher WAF:** häufige Aufgaben sind ohne technisches Wissen verständlich und mit höchstens ein bis zwei Interaktionen erledigt.
3. **Spürbare Automatisierung:** Licht, Klima, Beschattung, Energie, Sicherheit und Haushalt arbeiten sinnvoll zusammen, ohne Bewohner zu überraschen.
4. **Professioneller Betrieb:** Backups, Restore, Updates, Monitoring, Namenskonventionen und Dokumentation gehören zur Lösung.
5. **Kuratierte Erweiterungen:** Home-Assistant-Apps, Integrationen und HACS-Komponenten werden dort eingesetzt, wo sie Bedienung oder Funktion deutlich verbessern.

## Technischer Bestand

Home Assistant selbst läuft als **VM 100 (haos11.3) auf dem Proxmox-Host**
(`192.168.20.2:8123`) und nicht als Docker-Container. Dieser Ordner enthält:

| Inhalt | Zweck |
|---|---|
| `dashboards/` | Lovelace-Dashboards für Familie und Energie; manuell in Home Assistant einspielen |
| `automations/` | Automationen für VELUX-Klima, Hausgeräte, Solar, Garten und Routinen |
| `SETUP_GUIDE.md` | Anleitung zum Einspielen und Entity-ID-Checkliste |
| `docker-compose.yaml` | Mosquitto-Stack; derzeit nicht als produktiver Broker bestätigt |

Produktiv als Home-Assistant-Apps beziehungsweise Add-ons laufen derzeit
Mosquitto, Home-Assistant-Matter-Hub, Studio Code und Zigbee2MQTT. Die im
Repository enthaltene Mosquitto-Compose-Datei ist ein historischer Teststand
und kein Deploymentziel.

Andere Broker-Instanzen waren Tests und sind nicht als produktiv zu behandeln.

## Produktprinzipien

- Alltagserlebnis und Zuverlässigkeit entscheiden über die Priorität, nicht technische Eleganz allein.
- Native Home-Assistant-Funktionen bilden die stabile Basis; Custom Cards und Integrationen ergänzen sie gezielt.
- Ein neues Familien-Dashboard entsteht früh parallel zum Bestand und wird auf echten Zielgeräten erprobt.
- Physische Schalter und manuelle Bedienung bleiben sinnvolle Rückfallwege.
- Automationen respektieren manuelle Eingriffe und erzeugen keine Benachrichtigungsflut.
- Technik- und Diagnoseinformationen bleiben im Administrations-Dashboard.
- Erweiterungen benötigen einen klaren Zweck, einen Updateweg und eine Rückfalloption.

## Erfolgsmaßstab

Das Projekt ist nicht abgeschlossen, wenn nur Bereiche, Entitäten und Altlasten bereinigt wurden. Es ist abgeschlossen, wenn:

- die wichtigsten Alltagsszenarien reproduzierbar funktionieren;
- Bewohner die Oberfläche ohne Einweisung bedienen können;
- Kernaktionen höchstens zwei Interaktionen benötigen;
- Dashboards auf Smartphone und Wandtablet schnell und fehlerfrei laufen;
- kritische Funktionen bei Ausfall einer Zusatzkomponente weiter bedienbar bleiben;
- ein externes Backup und ein getesteter Wiederherstellungsweg vorhanden sind.

## Arbeitsregeln

- Änderungen erfolgen in kleinen, überprüfbaren Paketen.
- Vor jeder Änderung an Entity-IDs werden alle Verbraucher gesucht: Dashboards, Automationen, Skripte, Szenen, Gruppen und Integrationen.
- Bestehende Konfiguration wird über Home-Assistant-APIs geändert; interne `.storage`-Dateien werden nicht direkt bearbeitet.
- Vor größeren Umbauten wird eine Sicherung erstellt und ein Rückweg festgelegt.
- Neue Dashboards und Automationen entstehen zunächst parallel zu den bestehenden.
- Nach jedem Paket werden Zustand, Referenzen, Zielgeräte und Alltagsszenarien geprüft.

## Dokumente

- `HANDOFF.md` – Einstiegspunkt für Projektumzug, Zugänge, letzter Zustand und offene Fehler
- `EXPERIENCE.md` – Zielerlebnis, Dashboard-Architektur und messbare WAF-Anforderungen
- `EXTENSIONS.md` – kuratierter Stack für Apps, Integrationen und HACS-Erweiterungen
- `ROOMS.md` – gewünschtes Hausmodell und offene Entscheidungen
- `AUDIT.md` – technische Ausgangslage; Grundlage, nicht Projektzweck
- `PLAN.md` – phasenweiser Ausbau mit frühen sichtbaren Ergebnissen
