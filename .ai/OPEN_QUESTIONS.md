# Offene, materielle Fragen

Diese Liste verhindert, dass bekannte Widersprüche stillschweigend aufgelöst
werden. Sie ist kein Aufgaben-Backlog. Vor einer betroffenen Änderung muss die
Frage durch aktuelle Evidenz oder eine Nutzerentscheidung geklärt werden.

| ID | Bereich | Offene Frage | Warum materiell | Bis dahin |
|---|---|---|---|---|
| OQ-005 | Home Assistant | Welche Entity-IDs und YAML-Artefakte sind bestätigt produktiv? | Setup- und Vorschlagsdateien enthalten Platzhalter oder historische IDs | vor Änderung Verbraucher und Live-Zustand prüfen |

Der Live-Abgleich für die ersten drei Implementierungspakete ist in
[`homeassistant/READINESS.md`](../homeassistant/READINESS.md) dokumentiert.
OQ-005 bleibt für den restlichen, noch nicht inventarisierten Projektbestand
offen und wird nicht pauschal geschlossen.

## Pflege

- Eine Frage wird erst geschlossen, wenn Entscheidung oder Beleg dokumentiert ist.
- Ein projektlokales Ergebnis gehört in die betroffene Projekt-README oder ein
  eindeutig benanntes Fachdokument. Ein projektübergreifendes Ergebnis gehört
  in `decisions/`.
- Danach die Zeile entfernen oder mit Link auf die Entscheidung als erledigt
  markieren; keine parallelen Wahrheiten erzeugen.
