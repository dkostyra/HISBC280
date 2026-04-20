# OnPrem-Konfiguration für Payroll Export API

## Wichtige Unterschiede zu Cloud

### 1. Authentifizierung (VEREINFACHT)

**OnPrem unterstützt mehrere Auth-Methoden:**

#### Option A: Windows Authentication (EMPFOHLEN für OnPrem)
```http
GET /api/his/sap/v1.0/companies(id)/payrollExports
Authorization: Basic <base64(DOMAIN\username:password)>
```

**Vorteile:**
- Keine OAuth-Konfiguration
- Nutzt bestehendes Active Directory
- Einfache Integration

**C# Beispiel:**
```csharp
var handler = new HttpClientHandler
{
    Credentials = new NetworkCredential("username", "password", "DOMAIN"),
    UseDefaultCredentials = false
};
var client = new HttpClient(handler);
```

#### Option B: NavUserPassword
```http
Authorization: Basic <base64(username:password)>
```

**BC Server Config aktivieren:**
```xml
<appSettings>
  <add key="ClientServicesCredentialType" value="NavUserPassword" />
</appSettings>
```

#### Option C: OAuth 2.0 (NUR wenn externe Zugriffe)
- Komplexer Setup mit Azure AD
- Nur nötig für Zugriffe von außerhalb

### 2. BC Server Konfiguration

**Datei:** `C:\Program Files\Microsoft Dynamics 365 Business Central\250\Service\CustomSettings.config`

```xml
<appSettings>
  <!-- API Services aktivieren -->
  <add key="ApiServicesEnabled" value="true" />
  <add key="ODataServicesEnabled" value="true" />
  
  <!-- Ports -->
  <add key="ApiServicesPort" value="7048" />
  <add key="ClientServicesPort" value="7046" />
  <add key="SOAPServicesPort" value="7047" />
  
  <!-- SSL (optional bei OnPrem) -->
  <add key="ApiServicesSSLEnabled" value="false" />
  
  <!-- Credential Type -->
  <add key="ClientServicesCredentialType" value="Windows" />
  <!-- ODER: <add key="ClientServicesCredentialType" value="NavUserPassword" /> -->
</appSettings>
```

**Nach Änderungen:**
```powershell
Restart-Service "MicrosoftDynamicsNavServer$BC250"
```

### 3. Firewall Konfiguration

```powershell
# API Port öffnen
New-NetFirewallRule -DisplayName "BC API Port" `
  -Direction Inbound `
  -LocalPort 7048 `
  -Protocol TCP `
  -Action Allow

# Optional: SOAP Port (falls parallel)
New-NetFirewallRule -DisplayName "BC SOAP Port" `
  -Direction Inbound `
  -LocalPort 7047 `
  -Protocol TCP `
  -Action Allow
```

### 4. URL-Format OnPrem

**Basis-URL:**
```
http://<servername>:<port>/<instance>/api/<publisher>/<group>/<version>/
```

**Ihre API:**
```
http://bc-server:7048/BC250/api/his/sap/v1.0/companies(<company-id>)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport
```

**Company ID ermitteln:**
```http
GET http://bc-server:7048/BC250/api/v2.0/companies
Authorization: Basic <credentials>
```

### 5. SSL/TLS (Optional)

**Wenn SSL gewünscht:**

1. Zertifikat installieren
2. BC Server Config anpassen:
```xml
<add key="ApiServicesSSLEnabled" value="true" />
<add key="ApiServicesCertificateThumbprint" value="<thumbprint>" />
```

3. URL wird zu:
```
https://bc-server:7048/BC250/api/...
```

### 6. Netzwerk-Zugriff

**Intern (SAP im gleichen Netzwerk):**
- Direkte Verbindung möglich
- Windows Auth empfohlen
- Kein Reverse Proxy nötig

**Extern (SAP außerhalb):**
- Reverse Proxy (IIS/nginx) empfohlen
- SSL Pflicht
- Ggf. OAuth 2.0

### 7. Testing OnPrem

**PowerShell Test:**
```powershell
$user = "DOMAIN\username"
$pass = "password"
$base64 = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${user}:${pass}"))

$headers = @{
    "Authorization" = "Basic $base64"
    "Content-Type" = "application/json"
}

$body = @{
    AccountingUnit = "1000"
    PeriodDate = "012024"
} | ConvertTo-Json

$url = "http://bc-server:7048/BC250/api/his/sap/v1.0/companies(guid)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport"

Invoke-RestMethod -Uri $url -Method Post -Headers $headers -Body $body
```

**cURL Test:**
```bash
curl -X POST "http://bc-server:7048/BC250/api/his/sap/v1.0/companies(guid)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport" \
  -H "Authorization: Basic $(echo -n 'DOMAIN\username:password' | base64)" \
  -H "Content-Type: application/json" \
  -d '{"AccountingUnit":"1000","PeriodDate":"012024"}'
```

### 8. Berechtigungen

**Windows User:**
- Muss in BC als User angelegt sein
- Permission Set mit API-Rechten
- User Setup: "SAP Interface Administrator" = true

**NavUserPassword:**
- User in BC anlegen
- Passwort setzen
- Gleiche Berechtigungen wie oben

### 9. Troubleshooting OnPrem

**Problem: 404 Not Found**
```powershell
# Prüfen ob API aktiviert
Get-NAVServerConfiguration BC250 -KeyName ApiServicesEnabled
# Sollte: true

# Service neu starten
Restart-Service "MicrosoftDynamicsNavServer$BC250"
```

**Problem: 401 Unauthorized**
```powershell
# Credential Type prüfen
Get-NAVServerConfiguration BC250 -KeyName ClientServicesCredentialType

# User in BC prüfen
Get-NAVServerUser -ServerInstance BC250
```

**Problem: 500 Internal Server Error**
```powershell
# Event Log prüfen
Get-EventLog -LogName Application -Source "MicrosoftDynamics*" -Newest 10
```

### 10. Performance OnPrem

**Vorteile:**
- Keine Internet-Latenz
- Direkter Datenbankzugriff
- Schnellere Antwortzeiten

**Empfehlungen:**
- Connection Pooling nutzen
- Batch-Requests für große Datenmengen
- Monitoring einrichten

### 11. SAP-Integration OnPrem

**Typische Architektur:**
```
SAP System (OnPrem)
    ↓
    HTTP/HTTPS
    ↓
BC API (OnPrem)
    ↓
BC Database (SQL Server)
```

**Keine Cloud-Komponenten nötig!**

### 12. Migrations-Checkliste OnPrem

- [ ] BC Server Config anpassen (CustomSettings.config)
- [ ] Service neu starten
- [ ] Firewall-Regeln erstellen
- [ ] API-Objekte deployen (Codeunit 50210, Pages 50210/50211)
- [ ] Berechtigungen vergeben
- [ ] Windows/NavUser Auth testen
- [ ] SAP-Schnittstelle anpassen
- [ ] Parallel-Betrieb mit SOAP
- [ ] Monitoring einrichten
- [ ] SOAP deaktivieren

### 13. Vorteile OnPrem vs Cloud

✅ Einfachere Authentifizierung (Windows Auth)
✅ Keine OAuth-Komplexität
✅ Schnellere Antwortzeiten
✅ Volle Kontrolle über Server
✅ Keine Internet-Abhängigkeit
✅ Bestehende AD-Integration

### 14. Wichtige Hinweise

⚠️ **Kein OAuth nötig** - Windows/NavUserPassword reicht
⚠️ **SSL optional** - Nur bei externem Zugriff Pflicht
⚠️ **Firewall** - Ports müssen offen sein
⚠️ **Service Restart** - Nach Config-Änderungen erforderlich
⚠️ **Berechtigungen** - User muss in BC existieren
