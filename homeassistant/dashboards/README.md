# Dashboard-Artefakte

Stand: 13. August 2026

Die YAML-Dateien in diesem Ordner sind historische Entwürfe. Sie sind weder
eine aktuelle Kopie der produktiven Home-Assistant-Dashboards noch die
verbindliche Zielkonfiguration. Sie dürfen nicht unverändert importiert oder
von einem Subagent als Ausgangswahrheit behandelt werden.

Für eine spätere Umsetzung gilt diese Reihenfolge der Quellen:

1. `../DASHBOARD_DESIGN.md` für Designsystem, Zielarchitektur und Paketgrenzen;
2. `../EXPERIENCE.md` für Nutzungserlebnis und Abnahmeszenarien;
3. ein frischer, ausschließlich lesender Live-Abgleich für Dashboard-Hash,
   Entities, Zustände und installierte Resources;
4. diese YAML-Dateien nur als historische Inhaltsquelle.

Ein umsetzender Subagent übernimmt genau ein Paket `D00` bis `D11` aus
`../DASHBOARD_DESIGN.md`. Er darf keine Entity-ID raten, keine interne
`.storage`-Datei bearbeiten und keine Bestandsoberfläche löschen. Schreibende
Arbeit an Home Assistant benötigt einen eigenen Implementierungsauftrag und
erfolgt ausschließlich über unterstützte APIs beziehungsweise MCP-Werkzeuge.

Der Auftrag vom 3. August 2026 umfasste nur das Design. Ein separater Auftrag
vom 13. August 2026 hat den nativen Hybridstand im Storage-Dashboard
`zuhause-beta` über unterstützte Home-Assistant-APIs umgesetzt. Die historischen
YAML-Dateien in diesem Ordner wurden dabei nicht verändert und bleiben keine
Exportkopie des Live-Dashboards.

Der aktuelle Live-Hash ist `734e0db14fc81c91`. Der unmittelbar vorherige Stand
liegt als MCP-Edit-Backup `dashboard.zuhause-beta.20260813_081540.yaml` vor. Der
unterstützte Rückweg ist dessen Restore über `ha_manage_backup`; `.storage` wird
auch für einen Rückweg niemals direkt bearbeitet.
