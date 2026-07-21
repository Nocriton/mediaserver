# Repository AI entry point

Die verbindlichen gemeinsamen AI-Regeln stehen in
[`/AGENTS.md`](../AGENTS.md). Die Projektkarte steht in
[`/.ai/PROJECTS.md`](../.ai/PROJECTS.md).

Vor Arbeit in einem Unterprojekt:

1. Root-Arbeitsvertrag lesen.
2. Projekt über die Projektkarte bestimmen.
3. nächstgelegene `AGENTS.md` und Projekt-README lesen.
4. bekannte Konflikte in [`OPEN_QUESTIONS.md`](../.ai/OPEN_QUESTIONS.md) prüfen.

## Minimale Fail-safe-Regeln

Dieser Abschnitt ist nur die sicherheitsrelevante Rückfallebene, falls verlinkte
Dateien in einer Oberfläche nicht geladen werden. Er wird bei Änderungen am
Root-Arbeitsvertrag mitgeprüft.

Keine stillen Annahmen: lokal auffindbare Fakten zuerst prüfen und bei
verbleibender materieller Unsicherheit vor einer Änderung nachfragen.
Beobachtung, Ableitung und ungeprüften Laufzeitzustand trennen. Bei Diagnosen
aktiv nach Gegenbelegen suchen.

Remote-Aktionen, Deployments, Neustarts, Migrationen, Backup-Läufe und
Löschungen sind ohne ausdrücklichen Auftrag nicht freigegeben. Secrets,
Zertifikate und ignorierte Laufzeitdaten weder ausgeben noch committen.

Diese Datei enthält absichtlich keine IPs, Versionen, Messwerte oder
Containerzustände. Bewegliche Fakten gehören in die zuständige
Fachdokumentation und müssen bei operativen Aussagen aktuell geprüft werden.
