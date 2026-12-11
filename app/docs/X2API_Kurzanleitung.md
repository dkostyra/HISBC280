# X2API – Kurzanleitung
## Daten zwischen Mandanten synchronisieren ohne individuellen Code

---

## Konzept in einem Satz

Ein **Mapping** beschreibt, welche Felder aus welcher Tabelle gelesen oder geschrieben werden.  
Eine **Verbindung** verknüpft zwei Mappings (Quelle → Ziel) und legt fest, welche Mandanten beteiligt sind.  
Der **SyncRunner** liest, überträgt und schreibt – gesteuert ausschließlich durch diese Konfiguration.

---

## Schritt-für-Schritt: Lagerorte von Mandant A nach Mandant B

### Voraussetzung

Beide Mandanten laufen auf derselben BC-Instanz. Es wird keine HTTP-Verbindung benötigt –  
der SyncRunner schreibt direkt per `ChangeCompany` in den Zielmandanten.

---

### 1 · Quell-Mapping anlegen (Lesen aus Mandant A)

**Navigation:** Suche → *Excel Mapping Card* → Neu

| Feld | Wert |
|---|---|
| **Nr.** | *(wird automatisch vergeben, z.B. 1001)* |
| **Description** | `Lagerorte Export` |
| **Main Table No.** | `14` *(Location)* |
| **Main Field No.** | `1` *(Code – Primärschlüssel)* |
| **API Enabled** | ✓ |
| **API Direction** | `Both` |
| **API Endpoint Code** | `LOC-EXPORT` |

**Mapping-Zeilen** (Reiter *Excel Mapping Subpage*):

| Position | Source Table No. | Source Field No. | Headline | JSON Property Name | Field Type |
|---|---|---|---|---|---|
| 1 | 14 | 1 | Code | `code` | Export |
| 2 | 14 | 2 | Name | `name` | Export |
| 3 | 14 | 5 | Address | `address` | Export |
| 4 | 14 | 7 | City | `city` | Export |
| 5 | 14 | 9 | Phone No. | `phoneNo` | Export |
| 6 | 14 | 51 | Use As In-Transit | `useAsInTransit` | Export |

> **Hinweis zu JSON Property Name:** Wenn das Feld leer bleibt, wird automatisch der Wert aus *Headline* verwendet. camelCase ist empfohlen, aber nicht Pflicht – Quelle und Ziel müssen nur übereinstimmen.

---

### 2 · Ziel-Mapping anlegen (Schreiben in Mandant B)

**Navigation:** Suche → *Excel Mapping Card* → Neu

| Feld | Wert |
|---|---|
| **Nr.** | *(z.B. 1002)* |
| **Description** | `Lagerorte Import` |
| **Main Table No.** | `14` *(Location)* |
| **Main Field No.** | `1` *(Code)* |
| **Import Only** | ✓ *(neue Datensätze anlegen wenn nicht vorhanden)* |
| **Run Insert Trigger** | ✓ |
| **API Enabled** | ✓ |
| **API Direction** | `Both` |
| **API Endpoint Code** | `LOC-IMPORT` |

**Mapping-Zeilen** – identische Struktur, aber Field Type = **Input**:

| Position | Source Table No. | Source Field No. | Destination Table No. | Destination Field No. | Headline | JSON Property Name | Field Type | Validation |
|---|---|---|---|---|---|---|---|---|
| 1 | 14 | 1 | 14 | 1 | Code | `code` | Input | ✓ |
| 2 | 14 | 2 | 14 | 2 | Name | `name` | Input | ✓ |
| 3 | 14 | 5 | 14 | 5 | Address | `address` | Input | ✓ |
| 4 | 14 | 7 | 14 | 7 | City | `city` | Input | ✓ |
| 5 | 14 | 9 | 14 | 9 | Phone No. | `phoneNo` | Input | ✓ |
| 6 | 14 | 51 | 14 | 51 | Use As In-Transit | `useAsInTransit` | Input | ✓ |

> **Import Order:** Wenn mehrere Felder von der Reihenfolge abhängen (z.B. Nummernserien), kann über das Feld *Import Order* die Schreibreihenfolge gesteuert werden.

---

### 3 · Verbindung anlegen

**Navigation:** Suche → *X2API Connections* → Neu

| Feld | Wert | Erläuterung |
|---|---|---|
| **Code** | `LOC-A-TO-B` | Frei wählbar |
| **Description** | `Lagerorte Mandant A → B` | |
| **Enabled** | ✓ | |
| **Base URL** | *(leer lassen)* | Leer = kein HTTP, direkter Mandantenwechsel |
| **Auth Type** | `None` | Kein Token nötig bei Same-Instance |
| **Source Mapping No.** | `1001` | Das Quell-Mapping aus Schritt 1 |
| **Target Mapping No.** | `1002` | Das Ziel-Mapping aus Schritt 2 |
| **Target Company** | `Mandant B` | Exakter Mandantenname wie in BC hinterlegt |

---

### 4 · Synchronisierung starten

Auf der Verbindungskarte: Aktion **„Jetzt synchronisieren"**

Was passiert intern:

```
1. SyncRunner liest alle Location-Datensätze aus Mandant A (aktiver Mandant)
   → via HISX2APIMapper.ReadRecordsToJson() mit Mapping 1001

2. Da Base URL leer ist: kein HTTP-Aufruf
   → JSON-Array wird direkt weitergereicht

3. SyncRunner schreibt in Mandant B
   → via HISX2APIMapper.WriteJsonToRecords() mit Mapping 1002
   → RecRef.ChangeCompany('Mandant B')
   → Für jeden Lagerort: FindFirst() auf Code,
     wenn nicht vorhanden → Insert, wenn vorhanden → Modify

4. Log-Eintrag wird geschrieben:
   → Records Processed: Anzahl Lagerorte
   → Fields Changed: Anzahl tatsächlich geänderter Felder
```

Nach Abschluss zeigt die Verbindungskarte:

```
Last Sync At:      17.07.2025 09:14:32
Last Sync Status:  ✓ Success
Last Sync Message: 12 records processed, 8 fields changed.
```

---

### 5 · Log prüfen

Aktion **„Log anzeigen"** auf der Verbindungskarte.

Über **„JSON Payload anzeigen"** kann der vollständige übertragene JSON-Inhalt eingesehen werden:

```json
[
  {
    "code": "BERLIN",
    "name": "Lager Berlin",
    "address": "Industriestr. 12",
    "city": "Berlin",
    "phoneNo": "030 / 123456",
    "useAsInTransit": "false"
  },
  {
    "code": "HAMBURG",
    "name": "Lager Hamburg",
    "address": "Hafenweg 7",
    "city": "Hamburg",
    "phoneNo": "040 / 654321",
    "useAsInTransit": "false"
  }
]
```

---

## Automatisierung per Jobwarteschlange

Damit die Synchronisierung automatisch läuft:

**Navigation:** Suche → *Jobwarteschlangenposten* → Neu

| Feld | Wert |
|---|---|
| **Object Type to Run** | `Codeunit` |
| **Object ID to Run** | `50192` *(HISX2APISyncRunner)* |
| **Description** | `Lagerorte Sync A→B` |
| **No. of Minutes between Runs** | `60` *(oder gewünschter Takt)* |

Der SyncRunner erwartet den **Connection Code als Parameter** – dieser wird über das Feld  
*Parameter String* übergeben. Dazu muss `HISX2APISyncRunner` um einen Parameter-Einleseschritt  
ergänzt werden (nächster Ausbauschritt, derzeit nur direkte Übergabe per `RunSync('LOC-A-TO-B')`).

---

## Weitere Anwendungsszenarien ohne zusätzlichen Code

Dasselbe Prinzip funktioniert für jede weitere Tabelle:

| Szenario | Main Table No. | Besonderheit |
|---|---|---|
| Ressourcen synchronisieren | 156 | – |
| Debitoren synchronisieren | 18 | Nummernserien-Mapping beachten |
| Artikel synchronisieren | 27 | Ggf. `Import Order` für Einheit vor Preis |
| Dimensionswerte synchronisieren | 349 | Zusätzliches Schlüsselfeld `Dimension Code` |
| Benutzerdefinierte Tabellen | beliebig | Funktioniert identisch |

Für ein neues Szenario sind ausschließlich **Schritt 1–3** zu wiederholen – kein AL-Code.

---

## Verbindung zu einem externen System per HTTP

Wenn Quelle und Ziel auf unterschiedlichen BC-Instanzen oder auf einem Fremdsystem laufen,  
ersetzt eine HTTP-Verbindung den direkten `ChangeCompany`-Wechsel. Der SyncRunner sendet  
den JSON-Payload dann als HTTP POST an die `Base URL` und erwartet ein JSON-Array als Antwort.

---

### Wie der SyncRunner HTTP einsetzt

```
Base URL gesetzt?
│
├── Nein → direkter ChangeCompany-Wechsel (Same-Instance, siehe oben)
│
└── Ja   → HISX2APIClient.SendPost(Base URL, JSON-Payload, Connection Code)
            ↓
            Antwort-JSON wird als Import-Payload für das Target Mapping verwendet
```

Das bedeutet: Das Zielsystem muss den empfangenen JSON-Array entweder selbst verarbeiten  
und eine Bestätigung zurückgeben – oder, wenn das Zielsystem ebenfalls BC mit X2API ist,  
kann es den Payload direkt über sein eigenes Import-Mapping verarbeiten und als Response  
den verarbeiteten Array zurücksenden.

---

### Szenario: Lagerorte von BC-Instanz A an BC-Instanz B senden

Die Mappings (Schritte 1 und 2 aus dem Mandanten-Beispiel) bleiben identisch.  
Nur die Verbindung wird anders konfiguriert.

**Navigation:** Suche → *X2API Connections* → Neu

| Feld | Wert | Erläuterung |
|---|---|---|
| **Code** | `LOC-HTTP` | |
| **Description** | `Lagerorte → externe BC-Instanz` | |
| **Enabled** | ✓ | |
| **Base URL** | `https://bc-instanz-b.example.com/X2API/locations` | Endpunkt auf dem Zielsystem |
| **Auth Type** | `Bearer Token` oder `Basic Auth` | Je nach Zielsystem |
| **Secret Name** | `LOC-HTTP-SECRET` | Frei wählbarer Schlüsselname für Isolated Storage |
| **Source Mapping No.** | `1001` | Quell-Mapping wie gehabt |
| **Target Mapping No.** | *(leer)* | Wenn das Zielsystem selbst importiert |
| **Target Company** | *(leer)* | Kein Same-Instance-Wechsel |

---

### Zugangsdaten hinterlegen

Zugangsdaten werden **nicht in der Datenbank gespeichert**, sondern im BC Isolated Storage –  
verschlüsselt, pro Mandant, nicht auslesbar über normale Datenbankabfragen.

**Auf der Verbindungskarte:** Aktion **„Zugangsdaten speichern"**

Es erscheint ein Eingabedialog:

```
Bearer Token:   Zugangsdaten speichern
                ┌─────────────────────────────────────────┐
                │ Token oder Passwort eingeben:            │
                │ eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ... │
                └─────────────────────────────────────────┘
                                          [OK]  [Abbrechen]
```

Das Feld **„Credential Stored"** auf der Karte zeigt danach `✓ gespeichert` (grün).

**Bei Basic Auth** wird das Secret im Format `benutzername:passwort` eingegeben –  
der HTTP-Client kodiert es automatisch als Base64 und setzt den `Authorization`-Header.

---

### Was der HTTP-Client technisch sendet

Für jeden Sync-Lauf sendet `HISX2APIClient.SendPost()` exakt diesen Request:

```http
POST https://bc-instanz-b.example.com/X2API/locations HTTP/1.1
Accept: application/json
Content-Type: application/json
Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ...

[
  { "code": "BERLIN", "name": "Lager Berlin", "address": "Industriestr. 12", ... },
  { "code": "HAMBURG", "name": "Lager Hamburg", "address": "Hafenweg 7", ... }
]
```

Die Antwort des Zielsystems wird als JSON-Token geparst. Gibt das Zielsystem ein Array zurück,  
wird dieses – sofern `Target Mapping No.` gesetzt ist – direkt als Import-Payload weiterverarbeitet.  
Gibt es ein einzelnes Objekt zurück (z.B. eine Bestätigung), wird es in ein Array gewrappt.

---

### Zielsystem ist ebenfalls BC mit X2API

In diesem Fall läuft auf der Ziel-BC-Instanz ein eigener `HISX2APISyncRunner`, der eingehende  
Daten per Import-Mapping verarbeitet. Die empfangende Seite benötigt dafür eine eigene Verbindung  
mit gesetztem `Target Mapping No.` und einem passenden Import-Mapping.

Das sendende System muss in diesem Fall **kein** `Target Mapping No.` setzen –  
die Verarbeitung liegt vollständig beim Empfänger.

```
BC-Instanz A                          BC-Instanz B
─────────────────                     ─────────────────
Quell-Mapping 1001                    Ziel-Mapping 2001
SyncRunner                            (eigener Endpunkt /X2API/locations)
     │                                     │
     └── POST JSON ──────────────────────► empfängt, verarbeitet per Mapping 2001
                                           antwortet mit { "status": "ok" }
```

---

### Fehlverhalten und Logging bei HTTP

Schlägt der HTTP-Aufruf fehl, schreibt `HISX2APIClient` sofort einen Log-Eintrag  
(Status = Error) und wirft einen Fehler, der den Sync-Lauf abbricht. Der SyncRunner  
aktualisiert dann ebenfalls `Last Sync Status = Error` auf der Verbindungskarte.

Typische Fehlerquellen:

| Situation | Fehlermeldung im Log | Lösung |
|---|---|---|
| URL nicht erreichbar | `HTTP POST to ... failed: ...` | Netzwerk/Firewall prüfen; in BC OnPrem muss die URL in der `NavAllowedRequestHeaders`-Konfiguration freigegeben sein |
| Token abgelaufen | `HTTP request returned status 401: ...` | Neue Zugangsdaten über „Zugangsdaten speichern" hinterlegen |
| Zielsystem antwortet mit Fehler | `HTTP request returned status 500: ...` | Payload im Log prüfen, Zielendpunkt debuggen |
| Kein Secret hinterlegt | Request geht ohne `Authorization`-Header ab | „Zugangsdaten speichern" ausführen, Feld „Credential Stored" prüfen |

> **BC OnPrem-Hinweis:** Ausgehende HTTP-Aufrufe aus AL erfordern, dass der BC-Dienst  
> Zugriff auf die Ziel-URL hat. Bei On-Premises-Installationen muss die URL ggf. in der  
> `CustomSettings.config` unter `RestrictedHttpHeaders` oder über Netzwerkfreigaben  
> erlaubt werden.

---

## Häufige Fehler und Lösung

| Fehlermeldung | Ursache | Lösung |
|---|---|---|
| *Mapping X is not enabled for API use* | `HISAPI Enabled` nicht gesetzt | Mapping öffnen, Haken setzen |
| *Mapping X does not allow direction Import* | `HISAPI Direction` = Export | Auf `Both` oder `Import` ändern |
| *No records found in Filter* | View Formula im Mapping zu restriktiv | View Formula prüfen oder leerlassen |
| Felder werden nicht überschrieben | Wert im Ziel bereits identisch | Kein Fehler – der Mapper schreibt nur bei Änderung |
| Lagerort wird nicht angelegt | `Import Only` nicht gesetzt | Im Ziel-Mapping `Import Only` = ✓ setzen |
| *HTTP POST to ... failed* | URL nicht erreichbar | Netzwerk/Firewall prüfen |
| *HTTP request returned status 401* | Token abgelaufen oder falsch | „Zugangsdaten speichern" erneut ausführen |
| Credential Stored zeigt ✗ | Secret noch nicht hinterlegt | Aktion „Zugangsdaten speichern" ausführen |
