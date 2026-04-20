// ============================================================================
// MIGRATION GUIDE: SOAP zu API
// ============================================================================
// Diese Datei zeigt den Vergleich zwischen alter SOAP-Implementierung
// und neuer API-Implementierung
// ============================================================================

// ============================================================================
// ALT: SOAP Webservice (Codeunit 50203)
// ============================================================================
/*
codeunit 50203 "HISSAP Execute Payroll Export"
{
    procedure ExportPayrollData(AccUnitPar: Code[10]; DatePar: Text; var ExportPayrollDataVar: XmlPort "HISExport Payroll Data"): Boolean
    begin
        // 1. Parameter validieren
        if (DatePar = '') or (DatePar = '000000') or (AccUnitPar = '') then
            Error(C_ParameterErr);
        
        // 2. Setup prüfen
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then
            exit(false);
        
        // 3. Daten filtern
        SAPPayrollDataExpBufferLoc.SetRange("In Period", DateLoc);
        
        // 4. XMLPort Export
        if SAPPayrollDataExpBufferLoc.FindSet(false) then begin
            ExportPayrollDataVar.SetTableView(SAPPayrollDataExpBufferLoc);
            if ExportPayrollDataVar.Export() then
                exit(true)
        end;
    end;
}

// SOAP Client Aufruf (C#):
var client = new PayrollExportServiceClient();
var xmlPort = new ExportPayrollData();
bool result = client.ExportPayrollData("1000", "012024", ref xmlPort);

// ============================================================================
// NEU: REST API (Codeunit 50210 + Page 50211)
// ============================================================================

// --- Management Codeunit ---
codeunit 50210 "HISPayroll Export Management"
{
    procedure ExecutePayrollExport(AccountingUnit: Code[10]; PeriodDate: Text; var ResultJson: JsonObject)
    begin
        // 1. Parameter validieren
        ValidateParameters(AccountingUnit, PeriodDate);
        
        // 2. Setup prüfen
        SAPInterfaceSetup.Get();
        ValidateSetup(SAPInterfaceSetup, AccountingUnit);
        
        // 3. Daten filtern
        PayrollDataBuffer.SetRange("In Period", DateLoc);
        PayrollDataBuffer.SetFilter(Value, '<>%1', 0);
        
        // 4. JSON Export
        if PayrollDataBuffer.FindSet() then begin
            repeat
                AddPayrollDataToArray(PayrollDataBuffer, PayrollDataArray);
                RecordCount += 1;
            until PayrollDataBuffer.Next() = 0;
            
            BuildJsonResponse(ResultJson, PayrollDataArray, RecordCount, AccountingUnit, PeriodDate);
        end;
    end;
}

// --- API Page ---
page 50211 "HISPayroll Export Action API"
{
    PageType = API;
    APIPublisher = 'his';
    APIGroup = 'sap';
    APIVersion = 'v1.0';
    EntityName = 'payrollExportAction';
    
    [ServiceEnabled]
    procedure ExecuteExport(AccountingUnit: Code[10]; PeriodDate: Text) ExportResult: Text
    var
        PayrollExportMgt: Codeunit "HISPayroll Export Management";
        ResultJson: JsonObject;
    begin
        PayrollExportMgt.ExecutePayrollExport(AccountingUnit, PeriodDate, ResultJson);
        ResultJson.WriteTo(ExportResult);
        exit(ExportResult);
    end;
}

// REST API Client Aufruf (C#):
/*
var client = new HttpClient();
client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

var request = new { AccountingUnit = "1000", PeriodDate = "012024" };
var response = await client.PostAsJsonAsync(apiUrl, request);
var result = await response.Content.ReadFromJsonAsync<PayrollExportResult>();
*/

// ============================================================================
// HAUPTUNTERSCHIEDE
// ============================================================================

/*
1. DATENFORMAT
   SOAP: XML mit XMLPort
   API:  JSON mit JsonObject/JsonArray

2. RÜCKGABEWERT
   SOAP: Boolean + var XMLPort Parameter
   API:  JSON String mit strukturiertem Response

3. FEHLERBEHANDLUNG
   SOAP: Error() mit direktem Abbruch
   API:  Error() wird zu HTTP 500 + JSON Error Response

4. AUTHENTIFIZIERUNG
   SOAP: NTLM / Basic Auth
   API:  OAuth 2.0 Bearer Token

5. ENDPOINT
   SOAP: /Codeunit/PayrollExport
   API:  /api/his/sap/v1.0/companies(id)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport

6. PROTOKOLL
   SOAP: HTTP POST mit SOAP Envelope
   API:  HTTP POST mit JSON Body
*/


// ============================================================================
// DATENFORMAT VERGLEICH
// ============================================================================

// --- SOAP XML Output (XMLPort 50201) ---
/*
<Root>
  <PayrollDataBuff>
    <PayType>1000</PayType>
    <EmplNo>EMP001</EmplNo>
    <Date>20240115</Date>
    <Value>1500.50</Value>
    <Cancelled></Cancelled>
  </PayrollDataBuff>
  <PayrollDataBuff>
    <PayType>1100</PayType>
    <EmplNo>EMP002</EmplNo>
    <Date>20240115</Date>
    <Value>2000.00</Value>
    <Cancelled>X</Cancelled>
  </PayrollDataBuff>
</Root>
*/

// --- API JSON Output ---
/*
{
  "success": true,
  "recordCount": 2,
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
    },
    {
      "payType": "1100",
      "employeeNo": "EMP002",
      "date": "20240115",
      "value": "2000.00",
      "cancelled": "X"
    }
  ]
}
*/

// ============================================================================
// CLIENT-SEITIGE MIGRATION
// ============================================================================

// --- VORHER: SOAP Client (C#) ---
/*
using System.ServiceModel;

var binding = new BasicHttpBinding();
var endpoint = new EndpointAddress("http://bc-server:7047/BC/WS/Company/Codeunit/PayrollExport");
var client = new PayrollExportClient(binding, endpoint);

client.ClientCredentials.Windows.ClientCredential = new NetworkCredential("user", "pass");

var xmlPort = new ExportPayrollData();
bool success = client.ExportPayrollData("1000", "012024", ref xmlPort);

if (success) {
    // XML verarbeiten
    foreach (var item in xmlPort.PayrollDataBuff) {
        Console.WriteLine($"{item.EmplNo}: {item.Value}");
    }
}
*/

// --- NACHHER: REST API Client (C#) ---
/*
using System.Net.Http;
using System.Text.Json;

var client = new HttpClient();

// OAuth Token abrufen
var tokenResponse = await GetOAuthToken();
client.DefaultRequestHeaders.Authorization = 
    new AuthenticationHeaderValue("Bearer", tokenResponse.AccessToken);

// API aufrufen
var request = new { AccountingUnit = "1000", PeriodDate = "012024" };
var response = await client.PostAsJsonAsync(
    "https://bc-server/api/his/sap/v1.0/companies(guid)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport",
    request
);

if (response.IsSuccessStatusCode) {
    var result = await response.Content.ReadFromJsonAsync<PayrollExportResult>();
    
    Console.WriteLine($"Success: {result.RecordCount} records exported");
    
    foreach (var item in result.PayrollData) {
        Console.WriteLine($"{item.EmployeeNo}: {item.Value}");
    }
}
*/

// ============================================================================
// DEPLOYMENT SCHRITTE
// ============================================================================

/*
1. NEUE OBJEKTE DEPLOYEN
   - Codeunit 50210 "HISPayroll Export Management"
   - Page 50210 "HISPayroll Export API"
   - Page 50211 "HISPayroll Export Action API"

2. BERECHTIGUNGEN KONFIGURIEREN
   - Permission Set für API-Zugriff erstellen
   - Azure AD App Registration für OAuth
   - API Permissions zuweisen

3. ALTE UND NEUE PARALLEL BETREIBEN
   - SOAP Webservice (Codeunit 50203) bleibt aktiv
   - Neue API parallel verfügbar
   - Clients schrittweise migrieren

4. TESTING
   - API mit Postman/Insomnia testen
   - Client-Anwendungen gegen neue API testen
   - Performance-Tests durchführen

5. MIGRATION ABSCHLIESSEN
   - Alle Clients auf API umgestellt
   - SOAP Webservice deaktivieren
   - Alte Codeunit 50203 als obsolete markieren

6. CLEANUP
   - XMLPort 50201 entfernen (nach Übergangsphase)
   - SOAP-spezifische Konfiguration entfernen
*/

// ============================================================================
// WICHTIGE HINWEISE
// ============================================================================

/*
VORTEILE DER API:
+ Moderne REST-Architektur
+ JSON ist leichter zu verarbeiten als XML
+ OAuth 2.0 Sicherheit
+ Bessere Integration mit modernen Frameworks
+ OData-Unterstützung für Filterung
+ Automatische Swagger-Dokumentation

HERAUSFORDERUNGEN:
- Client-Anwendungen müssen angepasst werden
- OAuth 2.0 Setup erforderlich
- Andere Fehlerbehandlung
- JSON statt XML Parsing
- Asynchrone Verarbeitung empfohlen

KOMPATIBILITÄT:
- Gleiche Business-Logik
- Gleiche Validierungen
- Gleiche Protokollierung
- Gleiche Berechtigungsprüfungen
- Gleiches Datenformat (intern)
*/
