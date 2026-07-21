# Lokale AI-Regeln: Home Assistant

Diese Datei ergänzt `/AGENTS.md` nur für `homeassistant/`.

## Projektbild und Leseweg

- `homeassistant/` ist ein eigenes Smart-Home-Produktprojekt, kein bloßer
  Compose-Stack.
- Lies `readme.md` als Zielbild, `HANDOFF.md` als datierte Übergabe und `PLAN.md`
  als Absicht. Nutze danach nur die aufgabenrelevanten Fachdateien.
- `AUDIT.md` und `HANDOFF.md` sind Momentaufnahmen. `SETUP_GUIDE.md` sowie YAML-
  Artefakte können Vorschläge, Platzhalter oder historische Entity-IDs enthalten.
- Der Compose-Inhalt beschreibt nicht die vollständige Home-Assistant-Instanz.
  Der produktive Broker läuft als Home-Assistant-App; die Compose-Datei ist
  kein bestätigtes Deploymentziel. Der verbleibende Live-Status steht in
  `../.ai/OPEN_QUESTIONS.md`.

## Änderungen

- Vor Entity-ID-Änderungen alle Verbraucher in Dashboards, Automationen,
  Skripten, Szenen, Gruppen und Integrationen prüfen.
- Interne `.storage`-Dateien niemals direkt bearbeiten.
- Größere Live-Änderungen brauchen ein verifiziertes Backup und einen Rückweg.
- Neue Dashboards und eingreifende Automationen zunächst parallel oder in einem
  sicheren Beobachtungsmodus erproben.
- Bestehende Konfiguration nicht löschen, nur weil sie im Repository
  unreferenziert erscheint; Live-Verbraucher können außerhalb des Repos liegen.

## Prüfung

- YAML-Syntax und lokale Referenzen statisch prüfen.
- Home-Assistant-Konfigurationsprüfung, Reload, Neustart, Trace oder
  Bedienprobe sind getrennte Live-Prüfungen und brauchen einen ausdrücklichen
  Auftrag.
- Keine Aussage über WAF, Geräteverhalten oder Automationswirkung ohne Test am
  vorgesehenen Zielgerät beziehungsweise mit realen Entitäten.
