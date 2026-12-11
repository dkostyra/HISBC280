---
name: bc25-sync
description: Holt neue Aenderungen aus dem BC25-Repo (Remote bc25, Branch develop) per Merge in das BC29-Repo und loest die Konflikte. Nutzen bei "BC25 Sync", "BC25 synchronisieren", "Aenderungen aus BC25 holen", "sync bc25".
---

# BC25-Sync

BC25-Repo (`C:\VS_Projects\BC14_to_BC23\HIS_BC14_to_BC23`, Branch `develop`) ist die Quelle.
BC29-Repo (`C:\VS_Projects\BC28\HISBC28`, Branch `main`) ist das Ziel. Beide teilen eine Git-Historie.
Das BC25-Repo wird nur gelesen. Der Remote `bc25` hat gesperrten Push.

## Grenzen (immer einhalten)

- Im BC25-Repo nichts verändern (kein Checkout, kein Commit, kein Stash).
- Nie pushen, nie committen. Build, Commit, Push und PR macht der Nutzer.
- Nie `main` direkt ändern. Immer auf dem Branch `sync/bc25-<Datum>`.
- Nie `git merge --abort`, `reset --hard` oder `checkout --theirs` auf ganze Dateien ohne Rückfrage.
- Uncommittete Änderungen des Nutzers nie anfassen. Dann `-UseWorktree` verwenden.

## Ablauf

1. **Status melden.** `Scripts/Sync-BC25.ps1 -StatusOnly` ausführen und die Zahl der neuen Commits nennen.
   Bei 0 Commits: Ende.
2. **Vorschau.** `Scripts/Sync-BC25.ps1 -WhatIf` (mit `-UseWorktree`, falls `git status --short --untracked-files=no`
   nicht leer ist). Die Commit-Liste kurz zusammenfassen und beim Nutzer bestätigen lassen.
3. **Ausführen.** Nach Bestätigung dasselbe Kommando ohne `-WhatIf`. Das Skript legt den Branch an, mergt
   ohne Commit und löst `*.g.xlf` und reine Versionskonflikte in `app.json` selbst.
4. **Übrige Konflikte lösen** (Dateien in der Skriptausgabe unter „Offene Konflikte“):
   - Beide Seiten lesen und die Absicht der BC25-Änderung verstehen (`git log bc25/develop -- <Datei>`).
   - BC25-Änderung in den BC29-Stand übertragen, nicht die BC29-Anpassungen verwerfen.
   - Bei „beide neu angelegt“ (Status AA) beide Versionen vergleichen und die Unterschiede dem Nutzer nennen.
   - RDLC-Dateien nicht automatisch zusammenführen. Dem Nutzer beide Versionen nennen und fragen.
   - Danach `git add <Datei>`.
5. **BC29-Regeln prüfen** (siehe `workspace.md`) für alles, was aus BC25 kommt:
   - Kein `with`. Keine `promoted`-Properties auf Pages, stattdessen `actionref` in `area(Promoted)`.
   - Objekt-IDs nur in den erlaubten Bereichen aus `app.json`, keine Doppelungen.
   - Neue Captions, Tooltips und Labels auf Englisch, Eintrag in `Translations/*.DE.xlf` prüfen.
   - APIs, die sich zwischen BC25 und BC29 geändert haben, ggf. anpassen.
6. **`app.json` prüfen** (`git diff --cached app/app.json`): Abhängigkeiten und Versionen aus BC25 nicht blind übernehmen,
   die BC29-Werte gelten. Abweichungen dem Nutzer melden.
7. **Zusammenfassung** an den Nutzer:
   - Anzahl gemergter Commits, Liste der manuell gelösten Dateien mit je einem Satz zur Entscheidung.
   - Was automatisch gelöst wurde.
   - Offene Punkte (z. B. fehlende Übersetzungen, RDLC-Entscheidungen).
   - Nächste Schritte für den Nutzer: bauen (`Strg+Shift+B`), `git commit`, `git push -u origin <Branch>`, PR nach `main`,
     bei Worktree danach `git worktree remove`.

## Bei Problemen

- `main` hinter `origin/main`: Nutzer bitten, `git pull origin main` auszuführen.
- Mehr als 10 manuell zu lösende Konflikte oder unklare Absicht: anhalten und Nutzer fragen, statt zu raten.
- Der Build ist der Test. Ohne Build gilt der Merge als ungeprüft und das so benennen.
