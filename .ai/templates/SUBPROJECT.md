# Vorlage für ein Unterprojekt

Diese Vorlage wird beim Anlegen oder grundlegenden Neuordnen eines Unterprojekts
verwendet. Nicht zutreffende Abschnitte werden bewusst entfernt, nicht mit
erfundenen Werten gefüllt.

```markdown
# Projektname

- Typ:
- Zielsystem:
- Deploymentstatus:

## Zweck und Erfolgskriterium

## Im Scope

## Nicht im Scope

## Inhalt dieses Ordners

| Pfad | Rolle | Änderungshinweis |
|---|---|---|

## Quellen und Zustände

- gewünschte Konfiguration:
- aktuelle Laufzeitprüfung:
- historische Dokumente:

### Verifizierter Laufzeitstand

Nur tatsächlich ausgeführte Prüfungen eintragen. Fehlt eine Live-Prüfung, bleibt
die Tabelle leer.

| Datum | Zielsystem | geprüfter Scope oder Szenario | Ergebnis | Beleg |
|---|---|---|---|---|

## Abhängigkeiten und Schnittstellen

## Konfiguration und Secrets

Nur Variablennamen und Speicherorte beschreiben, niemals Werte.

## Betrieb

### Änderung oder Deployment

### Verifikation

### Rückweg

## Risiken

## Offene Fragen

## Verwandte Dokumente
```

Eine lokale `AGENTS.md` ist nur nötig, wenn dieses Projekt zusätzliche
Arbeitsregeln, Gefahren oder Prüfanforderungen besitzt. Sie wiederholt den
Root-Arbeitsvertrag nicht.
