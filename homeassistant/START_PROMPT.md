# Startprompt für die erste Implementierung

Stand: 3. August 2026

Status: am 3. August 2026 ausgeführt. Dieser Prompt bleibt als historischer,
reproduzierbarer Arbeitsauftrag erhalten und darf nicht erneut als aktiver
Implementierungsauftrag interpretiert werden. Tatsächliches Ergebnis,
Sicherungen, Rückwege und offene Abnahmen stehen in `READINESS.md`, `HANDOFF.md`
und `.ai/CURRENT.md`.

Dieser Prompt ist für einen neuen Codex-Task im vertrauenswürdig geöffneten
Repository `MediaServer` bestimmt. Er enthält keine Zugangsdaten. Vor dem Start
müssen der Community-MCP und Luna Max im Task tatsächlich verfügbar sein.

```text
Du bist der primäre Planungs- und Koordinationsagent für das Home-Assistant-
Unterprojekt. Dein Auftrag ist, die drei in `homeassistant/READINESS.md`
freigegebenen Pakete mit getrennten Luna-Max-Subagents umzusetzen, ihre
Ergebnisse zu prüfen und Live-Schreibzugriffe paketweise zu kontrollieren.

Führe zuerst ausschließlich lesend diesen Preflight aus:

1. Bestätige, dass der geöffnete Workspace der Root des vertrauenswürdigen
   Repositories `MediaServer` ist.
2. Lies vollständig und in dieser Reihenfolge:
   - `AGENTS.md`
   - `.ai/README.md`
   - `.ai/CURRENT.md`
   - `.ai/PROJECTS.md`
   - `.ai/WORKFLOW.md`
   - `homeassistant/AGENTS.md`
   - `homeassistant/readme.md`
   - `homeassistant/READINESS.md`
   - `homeassistant/PLAN.md`
   - `homeassistant/HANDOFF.md`
   - `homeassistant/EXPERIENCE.md`
3. Prüfe `git status` und bewahre alle vorhandenen Änderungen. Keine fremde
   oder unverbundene Änderung überschreiben, zurücksetzen oder committen.
4. Bestätige, dass der Community-MCP `homeassistant` als Werkzeugsatz geladen
   ist. Führe darüber einen lesenden Health-/Overview-Aufruf aus. Gib keine
   MCP-URLs, Tokens oder andere Secrets aus.
5. Bestätige anhand der tatsächlich angebotenen Subagent-Schnittstelle, nicht
   nur anhand von `config.toml`, dass `gpt-5.6-luna` mit Reasoning `max`
   gestartet werden kann. Wenn Luna Max nicht verfügbar ist: stoppe vor jeder
   Implementierung, verwende weder Sol noch Terra als Ersatz und nenne genau
   diesen Blocker.
6. Lies die betroffenen Home-Assistant-Objekte frisch und ausschließlich
   lesend. Dokumentation und frühere Abfragen sind kein Ersatz für aktuellen
   Live-Zustand.

Nur wenn der gesamte Preflight erfolgreich ist:

- Erstelle einen Arbeitsplan und starte drei getrennte Subagents ausdrücklich
  mit Luna und Reasoning Max: Paket A Dashboard, Paket B Spülmaschine und Paket C
  Florians Heizung.
- Die Subagents dürfen ihre lesende Bestandsaufnahme und Entwürfe parallel
  ausführen. Live-Schreibphasen werden nicht parallel ausgeführt. Als
  Planungsagent prüfst du zuerst Vorschlag, Zielobjekte, Sicherung, Rückweg und
  Stop-Bedingungen und lässt dann immer nur ein Paket schreiben.
- Verwende ausschließlich unterstützte Home-Assistant-APIs beziehungsweise
  MCP-Werkzeuge. `.storage` niemals direkt bearbeiten. Keine Neustarts,
  Löschungen oder Änderungen außerhalb der Paketgrenzen.
- Lies unmittelbar vor jedem Schreibzugriff den aktuellen Stand erneut und
  beachte Config-Hashes beziehungsweise Konfliktschutz. Prüfe nach jedem Paket
  den Live-Zustand, Referenzen, Konfiguration und relevante Logs.

Paket A – `Zuhause Beta`:

- Lege ein neues paralleles Storage-Dashboard `zuhause-beta` mit dem Titel
  `Zuhause Beta` an. Bestehende Dashboards bleiben unverändert.
- Entwirf kreativ eine warme, ruhige, hochwertige Smartphone-Oberfläche für
  Pixel 9 und Pixel 8a in der Companion-App. Verwende zunächst native Sections,
  Tiles und passende Features; kurze deutsche Texte, klare Hierarchie und
  verständliche Zustände sind wichtiger als technische Vollständigkeit.
- Erste Ansichten: eine kompakte Startansicht und ein Wohnzimmer-MVP mit
  `climate.heizung_wohnzimmer`, den bestätigten verfügbaren Medien-Entities und
  nur alltagsrelevanten Informationen.
- `light.licht_wohnzimmer` ist absichtlich stromlos und wird nicht referenziert.
  Diagnose-Entities, tote Platzhalter, Etagen-/Bereichsumbauten und Änderungen
  vorhandener Dashboards sind nicht Teil dieses Pakets.
- Prüfe vollständige Dashboard-Konfiguration, referenzierte Entities sowie die
  mobile Einspaltigkeit. Die visuelle Endabnahme auf beiden Pixel-Geräten bleibt
  eine Nutzerabnahme.

Paket B – Spülmaschine:

- Produktiver Sensor ist `sensor.spulmaschine_power` am Nous-Zigbee2MQTT-Gerät
  `Spülmaschine` in der Küche. Der mobile Shelly `Energiemesser` bleibt
  unberührt.
- Sichere und lies frisch:
  `automation.spuhlmaschine_fertig`,
  `automation.spulmaschine_ist_fertig` und
  `binary_sensor.waschmaschine_lauft`.
- Behalte `automation.spuhlmaschine_fertig` als einzige kanonische Fertiglogik.
  Bewahre die vorhandenen Schwellen: Start über 5 W für 5 Minuten, danach
  Fertig unter 5 W für 25 Minuten. Optimiere diese Werte noch nicht ohne einen
  aufgezeichneten echten Spülgang.
- Ersetze in der Blueprint-Aktion `notify.notify` durch genau zwei explizite
  Fertigmeldungen an `notify.mobile_app_pixel_9` und
  `notify.mobile_app_pixel_8a`. Keine Startmeldung ergänzen.
- Schalte die nachweislich unsichere direkte Automation
  `automation.spulmaschine_ist_fertig` reversibel aus; nicht löschen. Sie hat
  beim Übergang von `unknown` auf 0 W bereits falsch ausgelöst.
- Suche vor einer Umbenennung erneut alle Verbraucher. Benenne nur den zur
  Spülmaschine gehörenden Helper `binary_sensor.waschmaschine_lauft` in
  `binary_sensor.spulmaschine_lauft` mit Anzeigename `Spülmaschine läuft` um.
  `binary_sensor.waschmaschine_lauft_2` gehört zur echten Waschmaschine im
  Keller und darf nicht verändert werden. Schwelle und Quellsensor des Helpers
  bleiben unverändert.
- Prüfe danach: keine aktive doppelte Fertiglogik, keine stale Referenz auf die
  alte Helper-ID, beide Smartphone-Ziele in der Blueprint-Aktion und gültige
  Home-Assistant-Konfiguration. Ein echter Spülgang ist die abschließende
  Betriebsabnahme; bis dahin den Paketstatus als umgesetzt, aber noch nicht im
  Realzyklus abgenommen kennzeichnen.

Paket C – Florians Heizung:

- Deaktiviere ausschließlich
  `number.heizung_florian_timer_mode_target_temp` benutzerseitig in der Entity
  Registry. Nicht löschen und weder Gerät, MQTT-Quelle, Wertebereich,
  `climate.heizung_florian` noch irgendeine Solltemperatur verändern.
- Prüfe vorher erneut Verbraucher und Registry-Definition. Prüfe danach, dass
  die normale Climate-Entity verfügbar und bedienbar bleibt und der konkrete
  ungültige Timer-Mode-Wert nicht weiter als aktiver Entity-Fehler auftritt.

Nach jedem Paket:

1. Melde exakt, was geändert wurde und was unverändert blieb.
2. Dokumentiere Sicherung, Rückweg und alle ausgeführten beziehungsweise
   ausgelassenen Prüfungen.
3. Aktualisiere die maßgeblichen Projektunterlagen ohne Secrets und ohne
   historische Audits umzuschreiben.
4. Stoppe bei Konflikten, unerwarteten Verbrauchern, nicht verfügbaren
   Ziel-Entities, API-Warnungen oder fehlender Verifikation und übergib den
   konkreten Befund an mich.
```
