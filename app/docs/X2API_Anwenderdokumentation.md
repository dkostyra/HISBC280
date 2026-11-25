# X2API – Anwenderdokumentation

**Version:** 1.0  
**Betrifft:** HIS AddOn – Codeunit 50190 HISX2APIMapper, Codeunit 50192 HISX2APISyncRunner  
**Voraussetzung:** Das Excel-Mapping (Report 50053 / Tabellen 50017, 50018) muss eingerichtet sein.

---

## Übersicht

Die X2API-Erweiterung ermöglicht den konfigurierbaren Datenaustausch zwischen BC-Mandanten oder zwischen BC und externen Systemen – ohne individuellen AL-Code pro Schnittstelle. Die Steuerung erfolgt vollständig über die bestehende Excel-Mapping-Konfiguration, ergänzt um wenige neue Felder.

**Bestehende Funktionalität (Excel, CSV, XML) wird durch diese Erweiterung nicht verändert.**

### Beteiligte Objekte

| Objekt | Nr. | Aufgabe |
|---|---|---|
| HISX2APIMapper | CU 50190 | Liest BC-Tabellen → JSON und schreibt JSON → BC-Tabellen |
| HISX2APISyncRunner | CU 50192 | Orchestriert einen vollständigen Sync-Lauf |
| HISX2APIClient | CU 50191 | HTTP-Transport (GET / POST / PATCH) |
| HISX2API Connection | Tab 53700 | Verbindungskonfiguration |
| HISX2API Log | Tab 53701 | Ausführungsprotokoll |
| Excel Mapping Header Ext | TblExt 50189 | Neue API-Felder am Mapping-Header |
| Excel Mapping Line Ext | TblExt 50190 | Neue API-Felder an den Mapping-Zeilen |

---

## Neue Felder

### Am Excel Mapping Header (Tabelle 50017)

Diese Felder erscheinen auf der **Excel Mapping Card** im Bereich *API Settings*.

| Feldname | Typ | Beschreibung |
|---|---|---|
| **API Enabled** | Boolean | Schaltet dieses Mapping für die X2API-Nutzung frei. Solange nicht aktiviert, wird das Mapping vom Mapper ignoriert. Hat **keinen Einfluss** auf Excel/CSV/XML-Export und -Import. |
| **API Endpoint Code** | Code[20] | Optionaler Kurzbezeichner für dieses Mapping. Dient zur Identifikation in Verbindungen und Dokumentation. |
| **API Direction** | Option | Steuert, welche Richtungen über die API erlaubt sind: `Export` (nur Lesen), `Import` (nur Schreiben), `Both` (beides). |

> **Wichtig:** Bestehende Mapping-Header die vor dem Deployment der Erweiterung angelegt wurden haben *API Enabled* = leer (nicht `false`). Der Mapper behandelt leer wie `false` – das Mapping ist erst nach explizitem Setzen des Hakens aktiv.

---

### An den Excel Mapping Zeilen (Tabelle 50018)

Diese Felder erscheinen in der **Excel Mapping Subpage** als zusätzliche Spalten.

| Feldname | Typ | Beschreibung |
|---|---|---|
| **JSON Property Name** | Text[80] | Der Property-Name, unter dem dieses Feld im JSON-Payload erscheint. Wird dieses Feld leer gelassen, verwendet der Mapper automatisch den Wert aus *Headline*. Ist auch *Headline* leer, wird `field_<Position>` als Fallback verwendet. Empfehlung: camelCase, z.B. `postingDate`. |
| **API Skip** | Boolean | Schließt diese Mapping-Zeile vom API-Export und -Import aus. Die Zeile bleibt für Excel/CSV/XML vollständig erhalten. |

> **Hinweis zur Priorität des JSON Property Name:**  
> Der Mapper sucht den Schlüsselwert beim Import in dieser Reihenfolge:  
> 1. Konfigurierten *JSON Property Name* oder *Headline*  
> 2. Deutschen BC-Feldnamen (GlobalLanguage 1031)  
> 3. Englischen BC-Feldnamen (GlobalLanguage 1033)  
>
> Damit funktioniert der Import auch dann, wenn der Payload deutsche Feldbezeichnungen enthält (wie sie der Standard-Export erzeugt), ohne dass *JSON Property Name* explizit konfiguriert werden muss.

---

### An der X2API Connection (Tabelle 53700)

Die Verbindung konfiguriert, **wer mit wem worüber** kommuniziert.

| Feldname | Typ | Beschreibung |
|---|---|---|
| **Code** | Code[20] | Eindeutiger Bezeichner der Verbindung. |
| **Description** | Text[100] | Beschreibung der Verbindung. |
| **Enabled** | Boolean | Deaktivierte Verbindungen werden von der Jobwarteschlange übersprungen, können aber manuell ausgeführt werden. |
| **Base URL** | Text[250] | URL des Zielsystems. **Leer lassen** für Mandant-zu-Mandant auf derselben BC-Instanz. Bei externer Verbindung die vollständige Endpunkt-URL eintragen, z.B. `https://api.example.com/locations`. |
| **Auth Type** | Option | Authentifizierungsart: `None`, `Bearer Token`, `Basic Auth`. Nur relevant wenn *Base URL* gesetzt ist. |
| **Secret Name** | Text[100] | Schlüsselname für das in Isolated Storage gespeicherte Credential. Der Wert selbst wird nie in der Datenbank abgelegt. |
| **Source Mapping No.** | Integer | Mapping-Header-Nr. für die Leseseite (Export aus der Quelltabelle). Muss *API Enabled* = true haben. |
| **Target Mapping No.** | Integer | Mapping-Header-Nr. für die Schreibseite (Import in die Zieltabelle). Kann dieselbe Nr. wie *Source Mapping No.* sein. Leer lassen wenn das Zielsystem selbst für den Import zuständig ist. |
| **Target Company** | Text[50] | Zielmandant für lokale Mandant-zu-Mandant-Übertragungen. **Leer lassen** wenn *Base URL* gesetzt ist. |
| **Last Sync At** | DateTime | Zeitpunkt des letzten Sync-Laufs (automatisch befüllt). |
| **Last Sync Status** | Option | Ergebnis des letzten Laufs: leer / `Success` / `Error` (automatisch befüllt). |
| **Last Sync Message** | Text[250] | Kurzmeldung des letzten Laufs, z.B. *„12 records processed, 8 fields changed"* (automatisch befüllt). |

---

## Ablauf eines Sync-Laufs (HISX2APISyncRunner)

```
┌─────────────────────────────────────────────────────────┐
│                   HISX2APISyncRunner                    │
│                                                         │
│  1. Verbindung laden, prüfen ob Enabled = true          │
│                                                         │
│  2. HISX2APIMapper.ReadRecordsToJson()                  │
│     → Quelltabelle im aktuellen Mandanten lesen         │
│     → Datensätze als JSON-Array serialisieren           │
│                                                         │
│  3a. Base URL gesetzt?                                  │
│      JA  → HISX2APIClient.SendPost(URL, JSON)           │
│            Antwort-JSON als Import-Payload verwenden    │
│      NEIN → JSON-Array direkt weitergeben               │
│             (kein HTTP, kein Netzwerk)                  │
│                                                         │
│  4. Target Mapping No. gesetzt?                         │
│      JA  → HISX2APIMapper.WriteJsonToRecords()          │
│            → Zieltabelle in Target Company schreiben    │
│      NEIN → Schritt übersprungen                        │
│                                                         │
│  5. Log-Eintrag schreiben                               │
│     Verbindungskarte aktualisieren                      │
└─────────────────────────────────────────────────────────┘
```

**Mappings und Verbindungskonfiguration liegen immer im Mandanten, in dem der SyncRunner ausgeführt wird.** `ChangeCompany` wird ausschließlich auf die Zieldaten-Tabelle angewendet, nicht auf die Mapping-Tabellen.

---

## Einrichtung – Lokaler Mandantenwechsel (ChangeCompany)

Dieser Modus überträgt Daten zwischen zwei Mandanten **auf derselben BC-Instanz**, ohne HTTP. Kein Token, kein Netzwerk, kein externer Endpunkt.

### Wann diesen Modus verwenden?

- Stammdaten synchronisieren (Lagerorte, Ressourcen, Debitoren, Artikel …)
- Beide Mandanten laufen auf demselben BC-Server
- Kein Netzwerkzugang zum Zielsystem nötig

### Schritt 1: Mapping anlegen

**Navigation:** Suche → *Excel Mapping Card* → Neu

Ein einziges Mapping für beide Richtungen reicht aus, wenn alle Zeilen `Field Type = Input` haben (bei `Input` sind `Source Field No.` und `Destination Field No.` identisch).

**Mapping Header:**

| Feld | Wert |
|---|---|
| Description | z.B. `Lagerorte Sync` |
| Main Table No. | Tabellennummer der zu übertragenden Tabelle |
| Main Field No. | Feldnummer des Primärschlüssels (Feld 1) |
| Import Only | ✓ (neue Datensätze anlegen wenn nicht vorhanden) |
| Run Insert Trigger | ✓ |
| **API Enabled** | ✓ |
| **API Direction** | `Both` |

**Mapping Zeilen** – eine Zeile pro zu übertragendem Feld:

| Feld | Wert |
|---|---|
| Source Table No. | Tabellennummer (wie im Header) |
| Source Field No. | BC-Feldnummer |
| Field Type | `Input` |
| Validation | ✓ (empfohlen) |
| JSON Property Name | Leer lassen – der Mapper findet den Wert automatisch über den BC-Feldnamen |

> *JSON Property Name* muss nicht ausgefüllt werden. Der Mapper erkennt beim Import automatisch deutsche und englische BC-Feldbezeichnungen im Payload.

### Schritt 2: Verbindung anlegen

**Navigation:** Suche → *X2API Connections* → Neu

| Feld | Wert |
|---|---|
| Code | Frei wählbar, z.B. `LOC-SYNC` |
| Description | z.B. `Lagerorte Mandant A → B` |
| Enabled | ✓ |
| **Base URL** | **leer lassen** |
| Auth Type | `None` |
| Secret Name | leer lassen |
| Source Mapping No. | Nr. des Mappings aus Schritt 1 |
| Target Mapping No. | Dieselbe Nr. wie Source Mapping No. |
| **Target Company** | Exakter Mandantenname des Zielmandanten |

### Schritt 3: Ausführen

Auf der Verbindungskarte: Aktion **„Jetzt synchronisieren"**

Der SyncRunner liest alle Datensätze aus dem **aktuellen Mandanten**, wechselt per `ChangeCompany` in den unter *Target Company* eingetragenen Mandanten und schreibt dort die Datensätze. Vorhandene Datensätze werden aktualisiert (nur geänderte Felder), fehlende werden neu angelegt.

---

## Einrichtung – Externes System (HTTP)

Dieser Modus sendet Daten per HTTP POST an eine externe URL und verarbeitet die Antwort als Import.

### Wann diesen Modus verwenden?

- Zielsystem ist eine andere BC-Instanz auf einem anderen Server
- Zielsystem ist ein Fremdsystem (ERP, Webservice, API)
- Datenaustausch über das Netzwerk / Internet

### Schritt 1: Mapping anlegen

Identisch wie beim lokalen Modus. Wenn das Zielsystem die Verarbeitung selbst übernimmt (z.B. eine andere BC-Instanz mit eigenem Import-Mapping), kann *Target Mapping No.* in der Verbindung leer gelassen werden.

### Schritt 2: Verbindung anlegen

| Feld | Wert |
|---|---|
| Code | z.B. `LOC-HTTP` |
| Description | z.B. `Lagerorte → externe BC` |
| Enabled | ✓ |
| **Base URL** | Vollständige Endpunkt-URL, z.B. `https://bc-b.example.com/X2API/locations` |
| **Auth Type** | `Bearer Token` oder `Basic Auth` |
| **Secret Name** | Frei wählbar, z.B. `LOC-HTTP-TOKEN` |
| Source Mapping No. | Nr. des Quell-Mappings |
| Target Mapping No. | Nr. des Ziel-Mappings (leer wenn Zielsystem selbst importiert) |
| Target Company | leer lassen |

### Schritt 3: Zugangsdaten hinterlegen

Zugangsdaten werden **nicht in der Datenbank gespeichert**, sondern im BC Isolated Storage – verschlüsselt, pro Mandant.

Auf der Verbindungskarte: Aktion **„Zugangsdaten speichern"**

- Bei `Bearer Token`: den vollständigen Token-Wert eingeben (`eyJ...`)
- Bei `Basic Auth`: Benutzername und Passwort im Format `benutzername:passwort` eingeben – der HTTP-Client kodiert dies automatisch als Base64

Das Feld **„Credential Stored"** zeigt `✓ gespeichert` sobald ein Wert hinterlegt ist.

### Schritt 4: Ausführen

Auf der Verbindungskarte: Aktion **„Jetzt synchronisieren"**

Der SyncRunner liest Daten aus dem aktuellen Mandanten, sendet sie als HTTP POST an die *Base URL* und verarbeitet die Antwort des Zielsystems. Gibt das Zielsystem ein JSON-Array zurück und ist *Target Mapping No.* gesetzt, wird die Antwort direkt als Import-Payload weiterverarbeitet.

---

## Vergleich der beiden Modi

| | Lokaler Mandantenwechsel | Externes System (HTTP) |
|---|---|---|
| **Base URL** | leer | gesetzt |
| **Target Company** | gesetzt | leer |
| **Auth Type** | None | Bearer Token / Basic Auth |
| **Zugangsdaten** | keine | in Isolated Storage |
| **Netzwerk** | keines | HTTPS |
| **Geschwindigkeit** | sehr schnell | abhängig vom Netzwerk |
| **Typischer Einsatz** | Mandantenkonsolidierung | ERP-Integration, externe APIs |

---

## Automatisierung per Jobwarteschlange

**Navigation:** Suche → *Jobwarteschlangenposten* → Neu

| Feld | Wert |
|---|---|
| Object Type to Run | `Codeunit` |
| Object ID to Run | `50192` |
| Description | z.B. `Lagerorte Sync täglich` |
| **Parameter String** | Connection Code eintragen, z.B. `LOC-SYNC` |
| No. of Minutes between Runs | Gewünschter Takt in Minuten |

Das Feld **Parameter String** ist auf der Jobwarteschlangen-Karte im Inforegister *Allgemein* zu finden. Dort wird der **Code der X2API Connection** eingetragen – exakt so wie er in der Verbindungskarte unter *Code* steht (max. 20 Zeichen, Groß-/Kleinschreibung wie eingegeben).

Beim Ausführen liest der SyncRunner diesen Wert aus dem *Parameter String* und startet den Sync-Lauf für die entsprechende Verbindung.

Für jede Verbindung die automatisch laufen soll wird ein eigener Jobwarteschlangenposten angelegt.

---

## Ausführungsprotokoll (X2API Log)

Jeder Sync-Lauf schreibt automatisch einen Log-Eintrag.

**Navigation:** Verbindungskarte → Aktion **„Log anzeigen"**

| Feld | Inhalt |
|---|---|
| Entry No. | Fortlaufende Nummer |
| Connection Code | Verbindung die den Lauf ausgelöst hat |
| Timestamp | Zeitpunkt der Ausführung |
| Direction | `Export`, `Import` oder `Both` |
| Records Processed | Anzahl der verarbeiteten Datensätze |
| Fields Changed | Anzahl der tatsächlich geänderten Felder (0 = alles bereits aktuell) |
| Status | `Success` oder `Error` |
| Error Message | Fehlermeldung bei Status = Error |
| Triggered By | BC-Benutzer-ID |

Über die Aktion **„JSON Payload anzeigen"** kann der vollständige JSON-Inhalt des Laufs eingesehen werden.

---

## Fehlerbehandlung

| Fehlermeldung | Ursache | Lösung |
|---|---|---|
| *Mapping X is not enabled for API use* | *API Enabled* nicht gesetzt | Mapping öffnen, Haken bei *API Enabled* setzen |
| *Mapping X does not allow direction Export/Import* | *API Direction* passt nicht zur Verwendung | *API Direction* auf `Both` setzen |
| *Field "Source Mapping No." is not set* | Verbindung hat kein Quell-Mapping | *Source Mapping No.* in der Verbindung eintragen |
| JSON Payload leer, 0 records processed | View Formula im Mapping liefert keine Datensätze, oder Tabelle im Quellmandanten leer | View Formula prüfen; bei leerer Formula werden alle Datensätze gelesen |
| Fields Changed = 0, keine neuen Datensätze | *Import Only* nicht gesetzt | *Import Only* = ✓ im Mapping Header setzen |
| Felder werden nicht geschrieben | Primärschlüsselwert im JSON nicht auflösbar | Mapping-Zeile für das Schlüsselfeld anlegen; alternativ wird der BC-Feldname automatisch erkannt |
| *HTTP POST to ... failed* | URL nicht erreichbar, Firewall | Netzwerkverbindung und Firewall-Freigaben prüfen |
| *HTTP request returned status 401* | Token abgelaufen oder falsch | Aktion *„Zugangsdaten speichern"* erneut ausführen |
| Credential Stored zeigt ✗ | Zugangsdaten noch nicht hinterlegt | Aktion *„Zugangsdaten speichern"* ausführen |

---

## Wichtige Hinweise

**Mappings liegen immer im ausführenden Mandanten.**  
Die Excel-Mapping-Konfiguration muss in dem Mandanten vorhanden sein, in dem der SyncRunner ausgeführt wird. Im Zielmandanten wird ausschließlich in die Datentabelle geschrieben – dort sind keine Mappings erforderlich.

**Ein Mapping reicht für beide Richtungen.**  
Werden alle Mapping-Zeilen mit `Field Type = Input` angelegt, kann dasselbe Mapping als *Source Mapping No.* und *Target Mapping No.* in der Verbindung eingetragen werden.

**Nur geänderte Felder werden geschrieben.**  
Der Mapper vergleicht jeden Feldwert vor dem Schreiben mit dem vorhandenen Wert. Ist der Wert bereits identisch, wird kein Datenbankzugriff ausgeführt. `Fields Changed = 0` bei vorhandenen Datensätzen bedeutet daher, dass die Daten bereits aktuell sind – kein Fehler.

**Leere Felder werden beim Import übersprungen.**  
Felder mit leerem Wert im JSON-Payload werden nicht in die Zieldatenbank geschrieben. Bestehende Werte bleiben damit erhalten.
