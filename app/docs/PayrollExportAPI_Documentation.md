# Payroll Export API - Dokumentation

## Übersicht
Diese API ersetzt den bisherigen SOAP Webservice für den Payroll Export (Codeunit 50203).

## Endpoints

### 1. GET - Payroll Daten abrufen
**URL:** `https://<bc-server>:<port>/<instance>/api/his/sap/v1.0/companies(<company-id>)/payrollExports`

**Query Parameter:**
- `$filter=inPeriod eq 2024-01-01` - Filtert nach Periode

**Beispiel Request:**
```http
GET /api/his/sap/v1.0/companies(12345)/payrollExports?$filter=inPeriod eq 2024-01-01
Authorization: Bearer <token>
Accept: application/json
```

**Beispiel Response:**
```json
{
  "value": [
    {
      "systemId": "guid-here",
      "lineNo": 1,
      "payType": "1000",
      "employeeNo": "EMP001",
      "date": "2024-01-15",
      "value": 1500.50,
      "cancelled": false,
      "inPeriod": "2024-01-01"
    }
  ]
}
```

### 2. POST - Export ausführen (Custom Action)
**URL:** `https://<bc-server>:<port>/<instance>/api/his/sap/v1.0/companies(<company-id>)/payrollExportActions(<id>)/Microsoft.NAV.ExecuteExport`

**Request Body:**
```json
{
  "AccountingUnit": "1000",
  "PeriodDate": "012024"
}
```

**Beispiel Response:**
```json
{
  "success": true,
  "recordCount": 150,
  "accountingUnit": "1000",
  "periodDate": "012024",
  "exportTimestamp": "2024-01-15T10:30:00Z",
  "payrollData": [
    {
      "payType": "1000",
      "employeeNo": "EMP001",
      "date": "20240115",
      "value": "1500.50",
      "cancelled": ""
    }
  ]
}
```

## Authentifizierung

### OAuth 2.0 (Empfohlen)
```http
Authorization: Bearer <access_token>
```

**Token abrufen:**
```http
POST https://login.microsoftonline.com/<tenant-id>/oauth2/v2.0/token
Content-Type: application/x-www-form-urlencoded

grant_type=client_credentials
&client_id=<client-id>
&client_secret=<client-secret>
&scope=https://api.businesscentral.dynamics.com/.default
```

## Fehlerbehandlung

### HTTP Status Codes
- `200 OK` - Erfolgreiche Anfrage
- `400 Bad Request` - Ungültige Parameter
- `401 Unauthorized` - Fehlende/ungültige Authentifizierung
- `403 Forbidden` - Keine Berechtigung
- `500 Internal Server Error` - Serverfehler

## Code-Beispiele

### C# Client
```csharp
var client = new HttpClient();
client.DefaultRequestHeaders.Authorization = 
    new AuthenticationHeaderValue("Bearer", accessToken);

var request = new { AccountingUnit = "1000", PeriodDate = "012024" };
var response = await client.PostAsJsonAsync(apiUrl, request);
var result = await response.Content.ReadFromJsonAsync<PayrollExportResult>();
```

### PowerShell
```powershell
$body = @{ AccountingUnit = "1000"; PeriodDate = "012024" } | ConvertTo-Json
$response = Invoke-RestMethod -Uri $apiUrl -Method Post -Headers $headers -Body $body
```

## Migration von SOAP zu API

| Aspekt | SOAP | REST API |
|--------|------|----------|
| Format | XML | JSON |
| Auth | NTLM/Basic | OAuth 2.0 |
| Fehler | SOAP Fault | HTTP Status + JSON |
