---
inclusion: auto
name: hoermann-ci-styleguide
description: HÖRMANN Corporate Identity (Farben, Schriften, Logos, Wording, Tabellenstil, PowerPoint-Theme). Verwenden bei Report-Layouts (RDLC), Excel-/Word-Ausgaben, Dokumenten, Präsentationen und UI-Texten.
---

# HÖRMANN Corporate Design – Styleguide Grundlagen
**Version:** 2.0 | **Stand:** Mai 2022 | **Herausgeber:** HÖRMANN Holding GmbH & Co. KG
**Quelle:** Hoermann-Styleguide-Grundlagen-V2-Mai-2022.pdf
**Für KI-Nutzung aufbereitet:** März 2026

---

## Zweck dieses Dokuments

Dieses Dokument enthält alle relevanten CI-Informationen aus dem HÖRMANN Styleguide V2 (Mai 2022)
in maschinenlesbarer Form. Es dient als Referenz für KI-Assistenten bei der Erstellung
CI-konformer Dokumente, Templates und Präsentationen.

---

## 1. Markenwerte

| Wert | Beschreibung |
|---|---|
| Tatkraft | Was wir tun, tun wir richtig – mit maximaler Qualität und Zuverlässigkeit |
| Innovationsfreude | Wir denken in Chancen, technologisch und unternehmerisch |
| Augenhöhe | Respekt gegenüber Kollegen, Kunden und Partnern – fair und solidarisch |
| Verantwortung | Entscheidungen mit Vernunft im Interesse aller – wir denken an Morgen |

**Design-Prinzipien:** Souveränität · Prägnanz · Flexibilität · Gruppengefühl

---

## 2. Farben

### Primärfarbe – HÖRMANN Rot

| Format | Wert |
|---|---|
| Pantone | 186 |
| CMYK | 0 / 100 / 85 / 20 |
| RGB | 168 / 37 / 43 |
| HEX | `#A8252B` |

**Verwendung:** Primärfarbe für Überschriften, Akzente, Logos, Trennlinien, Buttons

### Grautöne (Sekundärpalette)

| Name | CMYK | RGB | HEX | Verwendung |
|---|---|---|---|---|
| Hellgrau 1 | 0/0/0/5 | 241/243/245 | `#F1F3F5` | Hintergründe |
| Hellgrau 2 | 3/0/0/13 | 230/231/233 | `#E6E7E9` | Tabellen-Zebra, Trennflächen |
| Hellgrau 3 | 5/0/0/25 | 206/209/212 | `#CED1D4` | Rahmen, Linien |
| Dunkelgrau 1 | 10/0/0/50 | 152/156/160 | `#989CA0` | Sekundärtext |
| Dunkelgrau 2 | 20/0/0/75 | 86/88/96 | `#565860` | Fließtext, Quellenangaben |
| Schwarz | 0/100/85/20 | 168/37/43 | → Rot (Primär) | – |

### Hinweis zu alten Templates

Ältere HÖRMANN-Templates (vor Mai 2022) verwenden fälschlicherweise Dunkelblau (`#003366`)
als Primärfarbe. **Korrekt ist HÖRMANN-Rot `#A8252B`** laut Styleguide V2.

---

## 3. Typografie

### Print / Web: KARBON

| Schnitt | Verwendung |
|---|---|
| Karbon Light | Fließtext, lange Texte |
| Karbon Regular | Standard-Text |
| Karbon Semibold | Überschriften, Hervorhebungen |

### Office (Word, Excel, PowerPoint): CALIBRI

| Schnitt | Verwendung |
|---|---|
| Calibri Light | Fließtext, Untertitel |
| Calibri Regular | Standard-Text, Tabellen |
| Calibri Bold | Überschriften, Tabellen-Header |

**Wichtig:** In Office-Dokumenten immer **Calibri** verwenden – Karbon ist nur für Print/Web.

### Empfohlene Schriftgrößen (Office)

| Element | Schrift | Größe | Stil |
|---|---|---|---|
| Überschrift 1 | Calibri | 16–18 pt | Bold, Rot `#A8252B` |
| Überschrift 2 | Calibri | 13–14 pt | Bold, Dunkelgrau `#565860` |
| Fließtext | Calibri | 10–11 pt | Regular |
| Tabellen-Header | Calibri | 10–11 pt | Bold, Weiß auf Rot |
| Quellenangaben | Calibri | 8–9 pt | Italic, Dunkelgrau |
| Footer | Calibri | 8 pt | Regular, Dunkelgrau |

---

## 4. Logo

### Verfügbare Logos (CI/Logos/)

| Datei | Beschreibung | Verwendung |
|---|---|---|
| `Hoermann-Logo-Gruppe_rgb.png` | HÖRMANN Gruppe | Konzernweite Dokumente |
| `Hoermann-Bildmarke_rgb.png` | Nur Bildmarke (ohne Schrift) | Icons, kleine Formate |
| `Hoermann-Logo-pur_rgb.png` | Logo pur (ohne Unterzeile) | Allgemein |
| `Hoermann-Logo-Automotive_rgb.png` | Automotive | Automotive-Dokumente |
| `Hoermann-Logo-Intralogistics_rgb.png` | Intralogistics | Intralogistics-Dokumente |
| `Hoermann-Logo-Warnsysteme_rgb.png` | Warnsysteme (HWS) | HWS-Dokumente |
| `Hoermann-Logo-KN_rgb.png` | Kommunikation & Netze | KN-Dokumente |
| `Hoermann-Logo-Digital_rgb.png` | Digital | Digital-Dokumente |
| `Hoermann-Logo-BauPlan_rgb.png` | BauPlan | BauPlan-Dokumente |
| `Hoermann-Logo-Rawema_rgb.png` | Rawema | Rawema-Dokumente |
| `Hoermann-Logo-Property_rgb.png` | Property | Property-Dokumente |
| `Hoermann-Logo-Vehicle-Engineering_rgb.png` | Vehicle Engineering | HVE-Dokumente |
| `Hoermann-Logo-Hans-Hoermann-Stiftung_rgb.png` | Hans Hörmann Stiftung | Stiftungs-Dokumente |

### Logo im Projekt (verbindlich für dieses Repo)

Das Gruppen-Logo liegt unter `Media/Logo/Hoermann-Logo-Gruppe_rgb.png` (PNG, 1591 × 539 px, Seitenverhältnis ca. 2,95:1).
Wenn ein Report, Dokument oder eine Ausgabe ein Logo braucht, diese Datei verwenden und nicht auf `CI/Logos/...` verweisen (existiert hier nicht).
Das Seitenverhältnis beim Skalieren beibehalten. Die Datei `Media/Logo/HörmannGruppe.png` ist nur die Bildmarke (320 × 320 px, ohne Schriftzug). Sie ist nur für Icons und kleine Formate geeignet, nicht als Logo für Reports oder Dokumente.
Für Logos anderer Gesellschaften gilt die Tabelle oben. Diese Dateien liegen noch nicht im Projekt.

### Logo-Regeln

- **Schutzraum:** Mindestabstand X (= Logo-Höhe) rundum, ½X an kurzen Seiten
- **Unterzeile:** Bei kurzer Unterzeile einzeilig, bei längerer zweizeilig
- **Externe Dokumente:** Logo der sendenden Gesellschaft verwenden, nicht Gruppen-Logo
- **Konzernpräsentationen:** Gruppen-Logo verwenden
- **Koppelungen:** Immer ohne Bindestrich (z.B. "HÖRMANN Rente", nicht "HÖRMANN-Rente")
- **Schreibweise:** HÖRMANN immer in Versalien

---

## 5. Layout-Prinzipien

### Communication Layer

- Wesentlicher Bestandteil der HÖRMANN Gestaltungswelt
- Flexibel in Größe und Position einsetzbar
- Auf Bildern: Prinzip **1:1+X** einhalten (1 Teil Bild, 1+X Teil Layer)
- In Print-Anwendungen: Communication Layer auf **Multiplizieren** stellen

### Bildsprache

- Menschen, Anlagen, Produkte
- Kontrastreich, technisch, authentisch
- Wide Shot, Close-Ups, Soft Focus
- Rote HÖRMANN Farbakzente, falls möglich
- **Emotion vor Information**

---

## 6. Briefbogen / Geschäftsbriefe

**Absender:** HÖRMANN Holding GmbH & Co. KG
**Adresse:** Hauptstraße 45-47, 85614 Kirchseeon
**Telefon:** +49 8091 5630-0
**Fax:** +49 8091 5630-195
**Web:** www.hoermann-gruppe.com

**Footer-Pflichtangaben:**
- Sitz: Kirchseeon, Lkr. Ebersberg / Registergericht München
- HR B 141 701 / USt-ID DE 811 691 040
- Geschäftsführer: Dr. Michael Radke, Johann Schmid-Davis

---

## 7. Corporate Wording

| Regel | Korrekt | Falsch |
|---|---|---|
| HÖRMANN | Immer in Versalien | Hörmann, hörmann |
| Koppelungen | Ohne Bindestrich: "HÖRMANN Rente" | "HÖRMANN-Rente" |
| Anführungszeichen (DE, Gestaltung) | »Blindtext« (französisch) | "Blindtext" |
| Anführungszeichen (DE, Fließtext) | „Blindtext" | "Blindtext" |
| Anführungszeichen (EN) | "Placeholder text" | »Placeholder« |
| Finanzkommunikation | € / T€ / EUR | Euro, Tsd. EUR |

---

## 8. Grafiken & Infografiken

- Icons werden kontinuierlich erweitert
- Diagramme: CI-Farben verwenden (Rot, Grautöne)
- Keine Standard-Office-Farben in Diagrammen
- Tabellen: Rot-Header (`#A8252B`) mit weißer Schrift, alternierende Grauzeilen

---

## 9. Kontakt CI / Marketing

**Intern:**
Leiterin Marketing & Kommunikation, HÖRMANN Holding GmbH & Co. KG
Hauptstraße 45-47, 85614 Kirchseeon
→ Kontaktliste: SharePoint (kein Name im Dokument)

**Agentur:**
Kochan & Partner, Hirschgartenallee 25, 80639 München
www.kochan.de

---

## 10. Für KI: Schnellreferenz

```python
# HÖRMANN CI – Python-Konstanten für python-docx / openpyxl

# Farben
ROT        = RGBColor(0xA8, 0x25, 0x2B)   # Primärrot Pantone 186
DUNKELGRAU = RGBColor(0x56, 0x58, 0x60)   # Fließtext
HELLGRAU1  = RGBColor(0xE6, 0xE7, 0xE9)   # Tabellen-Zebra
HELLGRAU2  = RGBColor(0xCE, 0xD1, 0xD4)   # Rahmen
WEISS      = RGBColor(0xFF, 0xFF, 0xFF)
SCHWARZ    = RGBColor(0x1A, 0x1A, 0x1A)

# HEX für openpyxl
ROT_HEX        = "A8252B"
DUNKELGRAU_HEX = "565860"
HELLGRAU1_HEX  = "E6E7E9"
HELLGRAU2_HEX  = "CED1D4"

# Schrift
FONT_OFFICE = "Calibri"   # Word, Excel, PowerPoint
FONT_PRINT  = "Karbon"    # Print, Web (nicht in Office verfügbar)

# Logo-Pfade
LOGO_GRUPPE     = "CI/Logos/Hoermann-Logo-Gruppe_rgb.png"
LOGO_BILDMARKE  = "CI/Logos/Hoermann-Bildmarke_rgb.png"
LOGO_HWS        = "CI/Logos/Hoermann-Logo-Warnsysteme_rgb.png"
LOGO_AUTOMOTIVE = "CI/Logos/Hoermann-Logo-Automotive_rgb.png"
```

---

## 11. Word-Überschriftenstruktur (Anlage)

Die 6-Ebenen-Überschriftenhierarchie für Word (Größen, Farben, Abstände) ist im Modul
`word_ci.py` umgesetzt (AI-Register Nr. 7) – `CIDocument` setzt sie automatisch.

---

## 12. Verfügbare Vorlagen (Stand März 2026)

Bezug über MyHÖRMANN (Service → Marketing), Login erforderlich:

| Vorlage | Typ | Stand |
|---|---|---|
| HÖRMANN Master 2025 mit Folienbibliothek | PowerPoint Konzern-Master | 12.06.2025 |
| Styleguide Grundlagen V2 | PDF | Mai 2022 |
| Logos aller Gesellschaften + Logo-Guides | PNG/EMF/EPS/SVG, PDF | auch im IMS-Register (HG-Governance) |

---

*Aufbereitet aus: Hoermann-Styleguide-Grundlagen-V2-Mai-2022.pdf (MyHÖRMANN)*
*Stand der Aufbereitung: März 2026 | Projekt: CI*

---

## 12. PowerPoint-Vorlage 2025 – Ergänzungen

**Quelle:** HÖRMANN Master 2025 mit Folienbibliothek, Toolbox und Styleguide (PowerPoint, MyHÖRMANN)
**Stand:** 12.06.2025 | 83 Folien | Querformat 16:9 (25,4 × 14,3 cm)

### Vorlagenpool-Übersicht

| Bestandteil | Beschreibung |
|---|---|
| Folienbibliothek & Toolbox | Große Auswahl gestalteter Folien, Karten und Elemente |
| Styleguide (Folien 1–14) | Gestaltungsregeln, Tipps & Kniffe zur Handhabung |
| Blankomaster | Arbeitsgrundlage für individuelle Präsentationen |
| Ready-to-Use Präsentationen | Fertige Präsentationen für Gruppe + Geschäftsbereiche |

### Raumnutzung der Folie (Folie 6)

- **Folientitel:** Calibri, 20pt
- **Arbeitsbereich:** Nur im hell hinterlegten Bereich arbeiten
- **Führungslinien:** Helfen den Arbeitsbereich klar anzuzeigen
- **Textebenen:**

| Ebene | Stil |
|---|---|
| Erste Ebene | Bullet |
| Zweite Ebene | Eingerückte Bullet |
| Dritte Ebene | Standard Text |
| Vierte Ebene | Fett |
| Fünfte Ebene | Highlight |

### Farbschema-Regeln (Folie 8)

- **Immer:** Voreingestellte Designfarben verwenden
- **Nur bei akutem Bedarf:** Zusatzfarben in Schaubildern
- **Nie:** Eigene Farben außerhalb des CI-Schemas
- **Signalfarbe:** Nur für besondere Hervorhebungen in Schaubildern

### Designfarben des Masters 2025 (Theme, ausgelesen 24.11.2026)

Quelle: Farbschema „Benutzerdefiniert 42“ der PowerPoint-Vorlage Master 2025.

| Theme-Platz | HEX | Bezeichnung in den Regeln |
|---|---|---|
| accent1 / dk2 | `#E40A00` | Signalrot (nur PowerPoint) |
| accent2 | `#A8252B` | HÖRMANN-Rot |
| accent3 | `#989CA0` | Mittelgrau (= Dunkelgrau 1) |
| accent4 | `#565C60` | Dunkelgrau (PowerPoint-Fassung) |
| accent5 | `#D8E7D1` | Hellgrün (Schaubilder positiv) |
| accent6 | `#A7C0A7` | Grün (Schaubilder sekundär) |
| lt2 | `#D9DADD` | Hellgrau (Hintergrund PowerPoint) |
| hlink | `#0563C1` | Hyperlink |

## 13. Welche Werte gelten wo (ergänzen, nicht widersprechen)

| Dateityp | Maßgebliche Werte | Beispiel Dunkelgrau |
|---|---|---|
| Word, Excel, E-Mail, Web | Farbpalette Abschnitt 3 (Styleguide V2 2022) | `#565860` |
| PowerPoint | Designfarben des Masters 2025 (oben) – in PowerPoint immer die Theme-Farben wählen | `#565C60` |
| Eigene Vorlage einer Gesellschaft/Person | die Vorlage, nur für ihren Dateityp (Baustein „eigene-vorlage“) | lt. Vorlage |

Kurzfassungen (`ci-vorgaben.md`, `office-dokumente.md`, Prompts) übernehmen diese Werte, führen keine eigenen.
Weicht eine Kurzfassung ab, gilt dieser Styleguide (Herausgeber prüft das vor jeder Veröffentlichung).

### Smarte Zwischenablage (Folie 4)

- Versteckt im Bereich **Start** in PowerPoint
- Speichert die **25 zuletzt kopierten Elemente**
- Funktioniert für: Bilder, Texte, Formen, Formengruppen, ganze Folien
- Öffnen: Start → Zwischenablage-Symbol

### Bilder einfügen (Folie 10)

- Bilder immer in **Platzhalter** einfügen (nicht frei platzieren)
- Beim Speichern: Bilder komprimieren für kleinere Dateigröße

### PDF-Export (Folie 11)

- Präsentation als PDF speichern für Versand
- Bilder beim Speichern gesammelt komprimieren
- Ergebnis: Versandfertige, kleinere Datei

### Design-Elemente (Folie 14)

- Status-Labels verfügbar (z.B. "CONFIDENTIAL", "STATUS")
- Textfelder mit vordefinierten Stilen
- Schrift für Designelemente: **Open Sans** (nicht Calibri)

### Struktur einer Präsentation

| Element | Verwendung |
|---|---|
| Titelfolie | Einstieg, Thema, Datum |
| Kapiteltrenner | Gliederung in Abschnitte |
| Agenda | Übersicht der Inhalte |
| Inhaltsfolien | Verschiedene Layouts verfügbar |
| Schlussfolie | Abschluss, Kontakt, Vielen Dank |

### Wichtige Regeln beim Kopieren

- Folien aus alten Präsentationen in neuen Master übertragen
- Beim Kopieren: Zielformat beibehalten (nicht Quellformat)
- Smarte Zwischenablage nutzen für häufig verwendete Elemente

### Verfügbare Präsentationstypen (Ready to Use)

- HÖRMANN Gruppe (konzernweit)
- HÖRMANN Automotive
- HÖRMANN Intralogistics
- Weitere Geschäftsbereiche (Communication, Engineering)
