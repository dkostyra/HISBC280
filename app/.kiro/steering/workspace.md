---
inclusion: always
---

# Workspace: HIS AddOn Hörmann Gruppe (AL, Business Central)

## Projekt

- App: HIS AddOn Hörmann Gruppe, Publisher Hörmann Informationssysteme (`app.json`)
- Plattform/Application: 29.0.0.0, Runtime 18.0, Target Cloud
- Features: `TranslationFile`, `NoImplicitWith`, `NoPromotedActionProperties`
  - Kein `with`. Auf Pages keine `promoted`-Properties, sondern `actionref` in `area(Promoted)`.
- Präfix für neue Objekte und Felder: `HIS`
- Objekt-IDs nur in diesen Bereichen vergeben (`app.json`, `idRanges`):
  50000–59949, 60000, 63664, 67422, 67423, 69480–69486, 71157–71159, 91000–91003.
  Vor jeder neuen ID prüfen, ob sie schon vergeben ist.

## Ordner

- `src/` – AL-Objekte nach Typ (z.B. `src/codeunit/`)
- `Translations/` – `*.g.xlf` (vom Compiler erzeugt, nie von Hand ändern) und `*.DE.xlf`
- `layout/` und Projekt-Root – RDLC-Layouts
- `.alpackages/` – Symbole der Abhängigkeiten (nicht ändern)
- `.CodeAnalysis/` – CodeCop-Ruleset `kvscodingguide.ruleset.json`
- `Scripts/`, `docs/` – PowerShell-Skripte und Dokumentation
- `Media/Logo/` – Logos (Gruppen-Logo: `Hoermann-Logo-Gruppe_rgb.png`)
- `.kiro/specs/` – Specs

## Konventionen

- Dateinamen: `<ID>.<Name>.<Typ>.al`, z.B. `50000.ConvertEnum.Cod.al`.
  Typkürzel wie im vorhandenen Bestand (Cod, Pag, Tab, Enum, Rep, ...).
- Neue Objekte und Felder bekommen das Präfix `HIS`.
- Captions, Tooltips, Labels und Fehlertexte im Code auf Englisch (Quellsprache en-US).
- Tooltips schreiben, auch wenn AA0218 im Ruleset deaktiviert ist. Auf Englisch.
- Deutsche Texte in `Translations/*.DE.xlf` pflegen (target-language de-DE).
  Nach Änderungen an Captions/Labels prüfen, ob `DE.xlf` Einträge braucht.
- CodeCop: Das Ruleset schaltet AA0218, AA0470, AA0215, AA0074, AA0237 und AA0247 ab.
  Alle anderen Regeln beachten.

## Abhängigkeiten

Kumavision (base, Core, project, DMS and ECM Interface, Advance Payment, GAEB, Bridges),
Continia (Document Capture, OPplus, Expense Management u.a.), Aptean Advanced Workflow,
agiles, SIEVERS (DATEV, E-Rechnung), TempVision, Travel Expenses, Cost Accounting 365,
Handyman, GSG Hoermann Customization.
Vor Eigenentwicklungen prüfen, ob die Funktion in diesen Apps schon existiert.

## CI

Für RDLC, Excel, Word und UI-Wording gilt `hoermann-ci-styleguide`.
