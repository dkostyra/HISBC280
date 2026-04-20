# OnPrem Schnellstart - Payroll Export API

## Ihre Objekte

| Objekt | Typ | Name |
|--------|-----|------|
| 69480 | Codeunit | HISAPIPayrollExportManagement |
| 69480 | Page | HISPayroll Export API |
| 69481 | Page | HISPayroll Export Action API |

## 1. BC Server Konfiguration

**Datei:** `C:\Program Files\Microsoft Dynamics 365 Business Central\250\Service\CustomSettings.config`

```xml
<appSettings>
  <!-- API aktivieren -->
  <add key="ApiServicesEnabled" value="true" />
  <add key="ODataServicesEnabled" value="true" />
  
  <!-- Port -->
  <add key="ApiServicesPort" value="7048" />
  
  <!-- Windows Authentication (EMPFOHLEN für OnPrem) -->
  <add key="ClientServicesCredentialType" value="Windows" />
</appSettings>
```

**Service neu starten:**
```powershell
Restart-Service "MicrosoftDynamicsNavServer$BC250"
```

## 2. Firewall öffnen

```powershell
New-NetFirewallRule -DisplayName "BC API Port" `
  -Direction Inbound `
  -LocalPort 7048 `
  -Protocol TCP `
  -Action Allow
```

## 3. API URLs

### GET - Daten abrufen
```
http://<server>:7048/<instance>/api/his/sap/v1.0/companies(<company-id>)/payrollExports
```

### POST - Export ausführen
```
http://<server>:7048/<instance>/api/his/sap/v1.0/companies(<company-id>)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport
```

## 4. Company ID ermitteln

```powershell
$cred = Get-Credential
$response = Invoke-RestMethod -Uri "http://bc-server:7048/BC250/api/v2.0/companies" -Credential $cred
$response.value | Select-Object name, id
```

## 5. Test mit PowerShell

```powershell
# Credentials
$cred = Get-Credential -Message "BC User (DOMAIN\username)"

# Company ID (aus Schritt 4)
$companyId = "12345678-1234-1234-1234-123456789012"

# Request Body
$body = @{
    AccountingUnit = "1000"
    PeriodDate = "012024"
} | ConvertTo-Json

# API aufrufen
$url = "http://bc-server:7048/BC250/api/his/sap/v1.0/companies($companyId)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport"

$response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json" -Credential $cred

# Ergebnis anzeigen
Write-Host "Success: $($response.success)"
Write-Host "Records: $($response.recordCount)"
```

## 6. Test mit cURL

```bash
# Base64 encode credentials
echo -n 'DOMAIN\username:password' | base64

# API aufrufen
curl -X POST "http://bc-server:7048/BC250/api/his/sap/v1.0/companies(guid)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport" \
  -H "Authorization: Basic <base64-credentials>" \
  -H "Content-Type: application/json" \
  -d '{"AccountingUnit":"1000","PeriodDate":"012024"}'
```

## 7. C# Client Beispiel

```csharp
using System.Net.Http;
using System.Text.Json;

var handler = new HttpClientHandler
{
    Credentials = new NetworkCredential("username", "password", "DOMAIN")
};

var client = new HttpClient(handler);
var companyId = "12345678-1234-1234-1234-123456789012";
var url = $"http://bc-server:7048/BC250/api/his/sap/v1.0/companies({companyId})/payrollExportActions(0)/Microsoft.NAV.ExecuteExport";

var request = new
{
    AccountingUnit = "1000",
    PeriodDate = "012024"
};

var response = await client.PostAsJsonAsync(url, request);
var result = await response.Content.ReadFromJsonAsync<PayrollExportResult>();

Console.WriteLine($"Success: {result.Success}, Records: {result.RecordCount}");
```

## 8. Berechtigungen prüfen

**User Setup:**
- User muss in BC existieren
- "SAP Interface Administrator" = true

**Permission Set:**
- Read/Execute auf Codeunit 69480
- Read auf Table 50202 (HISSAPPayrollDataExpBuffer)
- Read auf Table 50200 (HISSAP Interface Setup)

## 9. Troubleshooting

### 404 Not Found
```powershell
# API aktiviert?
Get-NAVServerConfiguration BC250 -KeyName ApiServicesEnabled

# Service neu starten
Restart-Service "MicrosoftDynamicsNavServer$BC250"
```

### 401 Unauthorized
- Credentials korrekt?
- User in BC angelegt?
- Windows Auth aktiviert?

### 403 Forbidden
- User Setup: "SAP Interface Administrator" prüfen
- Permission Set prüfen

### 500 Internal Server Error
```powershell
# Event Log prüfen
Get-EventLog -LogName Application -Source "MicrosoftDynamics*" -Newest 10
```

## 10. Vorteile OnPrem

✅ Keine OAuth-Konfiguration nötig
✅ Windows Authentication nutzt bestehendes AD
✅ Einfacher Setup
✅ Schnellere Performance (keine Internet-Latenz)
✅ Volle Kontrolle über Server

## 11. Nächste Schritte

1. ✅ Objekte 69480/69481 deployen
2. ✅ BC Server Config anpassen
3. ✅ Service neu starten
4. ✅ Firewall öffnen
5. ⏳ API mit PowerShell testen
6. ⏳ SAP-Schnittstelle anpassen
7. ⏳ Parallel-Betrieb mit SOAP
8. ⏳ SOAP deaktivieren nach erfolgreicher Migration
