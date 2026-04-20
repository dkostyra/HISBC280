# Payroll Export API - Migration von SOAP zu REST

## Übersicht

Diese Implementierung ersetzt den SOAP Webservice (Codeunit 50203) durch eine moderne REST API für den Payroll Export zu SAP.

## Neue Objekte

| Objekt | Typ | Beschreibung |
|--------|-----|--------------|
| 50210 | Codeunit | HISPayroll Export Management - Business Logik |
| 50210 | Page | HISPayroll Export API - Daten-Endpoint |
| 50211 | Page | HISPayroll Export Action API - Action-Endpoint |

## Schnellstart

### 1. API URL ermitteln

```
https://<server>:<port>/<instance>/api/his/sap/v1.0/companies(<company-id>)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport
```

Company ID ermitteln:
```http
GET https://<server>:<port>/<instance>/api/v2.0/companies
```

### 2. OAuth Token abrufen

```bash
curl -X POST https://login.microsoftonline.com/<tenant-id>/oauth2/v2.0/token \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "grant_type=client_credentials" \
  -d "client_id=<client-id>" \
  -d "client_secret=<client-secret>" \
  -d "scope=https://api.businesscentral.dynamics.com/.default"
```

### 3. Export ausführen

```bash
curl -X POST "https://<server>/api/his/sap/v1.0/companies(<id>)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport" \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{"AccountingUnit":"1000","PeriodDate":"012024"}'
```

## Hauptunterschiede SOAP vs API

### Request Format

**SOAP (alt):**
```xml
<soap:Envelope>
  <soap:Body>
    <ExportPayrollData>
      <AccUnitPar>1000</AccUnitPar>
      <DatePar>012024</DatePar>
    </ExportPayrollData>
  </soap:Body>
</soap:Envelope>
```

**REST API (neu):**
```json
{
  "AccountingUnit": "1000",
  "PeriodDate": "012024"
}
```

### Response Format

**SOAP (alt):**
```xml
<Root>
  <PayrollDataBuff>
    <PayType>1000</PayType>
    <EmplNo>EMP001</EmplNo>
    <Date>20240115</Date>
    <Value>1500.50</Value>
  </PayrollDataBuff>
</Root>
```

**REST API (neu):**
```json
{
  "success": true,
  "recordCount": 1,
  "accountingUnit": "1000",
  "periodDate": "012024",
  "payrollData": [
    {
      "payType": "1000",
      "employeeNo": "EMP001",
      "date": "20240115",
      "value": "1500.50"
    }
  ]
}
```

## Berechtigungen

### Business Central
- User Setup: "SAP Interface Administrator" = true
- Permission Set mit Zugriff auf:
  - Codeunit 50210
  - Table 50202 (Payroll Data Buffer)
  - Table 50200 (SAP Interface Setup)

### Azure AD (für OAuth)
1. App Registration erstellen
2. API Permissions: `Financials.ReadWrite.All`
3. Client Secret generieren

## Testing mit Postman

1. Collection importieren (siehe `postman_collection.json`)
2. Environment Variables setzen:
   - `bc_url`: BC Server URL
   - `tenant_id`: Azure AD Tenant ID
   - `client_id`: App Registration Client ID
   - `client_secret`: App Secret
   - `company_id`: BC Company GUID

3. Request "Get OAuth Token" ausführen
4. Request "Execute Payroll Export" ausführen

## Fehlerbehandlung

| HTTP Code | Bedeutung | Lösung |
|-----------|-----------|--------|
| 200 | Erfolg | - |
| 400 | Ungültige Parameter | Parameter prüfen (Format MMYYYY) |
| 401 | Nicht authentifiziert | Token erneuern |
| 403 | Keine Berechtigung | User Setup prüfen |
| 404 | Endpoint nicht gefunden | URL prüfen |
| 500 | Serverfehler | BC Event Log prüfen |

## Migration Roadmap

### Phase 1: Parallel-Betrieb (Woche 1-4)
- ✅ Neue API deployen
- ✅ OAuth konfigurieren
- ✅ API testen
- ⏳ SOAP bleibt aktiv

### Phase 2: Client Migration (Woche 5-8)
- ⏳ SAP-Schnittstelle auf API umstellen
- ⏳ Andere Clients migrieren
- ⏳ Monitoring einrichten

### Phase 3: Cleanup (Woche 9-10)
- ⏳ SOAP Webservice deaktivieren
- ⏳ Alte Codeunit als obsolete markieren
- ⏳ XMLPort entfernen

## Support

Bei Fragen oder Problemen:
1. Dokumentation prüfen (`PayrollExportAPI_Documentation.md`)
2. Vergleichsdatei ansehen (`SOAP_to_API_Migration_Comparison.al`)
3. BC Event Log prüfen
4. API Response analysieren

## Weitere Ressourcen

- [Microsoft Docs: Business Central API](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/api-reference/v2.0/)
- [OAuth 2.0 Setup](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/administration/automation-apis-using-s2s-authentication)
- [Custom API Pages](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/developer/devenv-develop-custom-api)
