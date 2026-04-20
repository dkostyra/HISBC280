# ============================================================================
# BC OnPrem API Setup und Test Skript
# ============================================================================
# Dieses Skript hilft bei der Konfiguration und dem Testing der API auf OnPrem
# ============================================================================

param(
    [Parameter(Mandatory=$false)]
    [string]$ServerInstance = "BCTest",
    
    [Parameter(Mandatory=$false)]
    [int]$ApiPort = 7086,
    
    [Parameter(Mandatory=$false)]
    [string]$BCServer = "ad-hac.eu/hgsv0410",
    
    [Parameter(Mandatory=$false)]
    [string]$CompanyName = "Hörmann Warnsysteme"
)

# Korrekte Objektnummern
#$CodeunitNumber = 69480
#$PageNumber1 = 69480
#$PageNumber2 = 69481

# ============================================================================
# 1. BC Server Konfiguration prüfen
# ============================================================================

Write-Host "=== BC Server Konfiguration ===" -ForegroundColor Cyan

function Test-BCApiConfiguration {
    Write-Host "Prüfe API-Konfiguration..." -ForegroundColor Yellow
    
    $apiEnabled = Get-NAVServerConfiguration $ServerInstance -KeyName ApiServicesEnabled
    $odataEnabled = Get-NAVServerConfiguration $ServerInstance -KeyName ODataServicesEnabled
    $apiPort = Get-NAVServerConfiguration $ServerInstance -KeyName ApiServicesPort
    $credType = Get-NAVServerConfiguration $ServerInstance -KeyName ClientServicesCredentialType
    
    Write-Host "API Services Enabled: $($apiEnabled.Value)" -ForegroundColor $(if($apiEnabled.Value -eq "true"){"Green"}else{"Red"})
    Write-Host "OData Services Enabled: $($odataEnabled.Value)" -ForegroundColor $(if($odataEnabled.Value -eq "true"){"Green"}else{"Red"})
    Write-Host "API Port: $($apiPort.Value)" -ForegroundColor Green
    Write-Host "Credential Type: $($credType.Value)" -ForegroundColor Green
    
    if($apiEnabled.Value -ne "true") {
        Write-Host "API Services sind nicht aktiviert!" -ForegroundColor Red
        Write-Host "Führen Sie aus: Set-NAVServerConfiguration $ServerInstance -KeyName ApiServicesEnabled -KeyValue true" -ForegroundColor Yellow
        return $false
    }
    
    return $true
}

# ============================================================================
# 2. Firewall-Regeln prüfen/erstellen
# ============================================================================

function Test-FirewallRule {
    param([int]$Port)
    
    $rule = Get-NetFirewallRule -DisplayName "BC API Port $Port" -ErrorAction SilentlyContinue
    return $null -ne $rule
}

function New-BCFirewallRule {
    param([int]$Port)
    
    Write-Host "Erstelle Firewall-Regel für Port $Port..." -ForegroundColor Yellow
    
    try {
        New-NetFirewallRule -DisplayName "BC API Port $Port" `
            -Direction Inbound `
            -LocalPort $Port `
            -Protocol TCP `
            -Action Allow `
            -ErrorAction Stop
        
        Write-Host "✓ Firewall-Regel erstellt" -ForegroundColor Green
    }
    catch {
        Write-Host "✗ Fehler beim Erstellen der Firewall-Regel: $_" -ForegroundColor Red
    }
}

Write-Host "Prüfe Firewall-Regeln..." -ForegroundColor Yellow
if(-not (Test-FirewallRule -Port $ApiPort)) {
    $response = Read-Host "Firewall-Regel für Port $ApiPort fehlt. Erstellen? (J/N)"
    if($response -eq "J") {
        New-BCFirewallRule -Port $ApiPort
    }
}
else {
    Write-Host "✓ Firewall-Regel existiert" -ForegroundColor Green
}

# ============================================================================
# 3. Company ID ermitteln
# ============================================================================

function Get-BCCompanyId {
    param(
        [string]$Server,
        [int]$Port,
        [string]$Instance,
        [string]$CompanyName,
        [PSCredential]$Credential
    )
    
    Write-Host "Ermittle Company ID..." -ForegroundColor Yellow
    
    $url = "http://${Server}:${Port}/${Instance}/api/v2.0/companies"
    
    try {
        if($Credential) {
            $response = Invoke-RestMethod -Uri $url -Method Get -Credential $Credential
        }
        else {
            $response = Invoke-RestMethod -Uri $url -Method Get -UseDefaultCredentials
        }
        
        if($CompanyName) {
            $company = $response.value | Where-Object { $_.name -eq $CompanyName }
        }
        else {
            $company = $response.value | Select-Object -First 1
        }
        
        if($company) {
            Write-Host "✓ Company gefunden: $($company.name)" -ForegroundColor Green
            Write-Host "  ID: $($company.id)" -ForegroundColor Gray
            return $company.id
        }
        else {
            Write-Host "✗ Company nicht gefunden" -ForegroundColor Red
            return $null
        }
    }
    catch {
        Write-Host "✗ Fehler beim Abrufen der Company: $_" -ForegroundColor Red
        return $null
    }
}

# ============================================================================
# 4. API Endpoint testen
# ============================================================================

function Test-PayrollExportAPI {
    param(
        [string]$Server,
        [int]$Port,
        [string]$Instance,
        [string]$CompanyId,
        [string]$AccountingUnit,
        [string]$PeriodDate,
        [PSCredential]$Credential
    )
    
    Write-Host "=== API Test ===" -ForegroundColor Cyan
    
    $url = "http://${Server}:${Port}/${Instance}/api/his/sap/v1.0/companies(${CompanyId})/payrollExportActions(0)/Microsoft.NAV.ExecuteExport"
    
    Write-Host "URL: $url" -ForegroundColor Gray
    
    $body = @{
        AccountingUnit = $AccountingUnit
        PeriodDate = $PeriodDate
    } | ConvertTo-Json
    
    Write-Host "Request Body:" -ForegroundColor Gray
    Write-Host $body -ForegroundColor Gray
    
    try {
        $headers = @{
            "Content-Type" = "application/json"
        }
        
        if($Credential) {
            $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -Headers $headers -Credential $Credential
        }
        else {
            $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -Headers $headers -UseDefaultCredentials
        }
        
        Write-Host "✓ API-Aufruf erfolgreich!" -ForegroundColor Green
        Write-Host "Response:" -ForegroundColor Gray
        Write-Host ($response | ConvertTo-Json -Depth 10) -ForegroundColor Gray
        
        return $true
    }
    catch {
        Write-Host "✗ API-Aufruf fehlgeschlagen!" -ForegroundColor Red
        Write-Host "Fehler: $_" -ForegroundColor Red
        
        if($_.Exception.Response) {
            $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
            $responseBody = $reader.ReadToEnd()
            Write-Host "Response Body: $responseBody" -ForegroundColor Red
        }
        
        return $false
    }
}

# ============================================================================
# 5. GET Endpoint testen (Daten abrufen)
# ============================================================================

function Test-PayrollDataAPI {
    param(
        [string]$Server,
        [int]$Port,
        [string]$Instance,
        [string]$CompanyId,
        [PSCredential]$Credential
    )
    
    Write-Host "=== GET API Test ===" -ForegroundColor Cyan
    
    $url = "http://${Server}:${Port}/${Instance}/api/his/sap/v1.0/companies(${CompanyId})/payrollExports"
    
    Write-Host "URL: $url" -ForegroundColor Gray
    
    try {
        if($Credential) {
            $response = Invoke-RestMethod -Uri $url -Method Get -Credential $Credential
        }
        else {
            $response = Invoke-RestMethod -Uri $url -Method Get -UseDefaultCredentials
        }
        
        Write-Host "✓ GET-Aufruf erfolgreich!" -ForegroundColor Green
        Write-Host "Anzahl Datensätze: $($response.value.Count)" -ForegroundColor Gray
        
        if($response.value.Count -gt 0) {
            Write-Host "Erster Datensatz:" -ForegroundColor Gray
            Write-Host ($response.value[0] | ConvertTo-Json) -ForegroundColor Gray
        }
        
        return $true
    }
    catch {
        Write-Host "✗ GET-Aufruf fehlgeschlagen!" -ForegroundColor Red
        Write-Host "Fehler: $_" -ForegroundColor Red
        return $false
    }
}

# ============================================================================
# Hauptprogramm
# ============================================================================

Write-Host @"
╔════════════════════════════════════════════════════════════════╗
║  BC OnPrem API Setup und Test                                  ║
║  Payroll Export API                                            ║
╚════════════════════════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

# Konfiguration prüfen
$configOk = Test-BCApiConfiguration

if(-not $configOk) {
    Write-Host "Bitte BC Server Konfiguration korrigieren und Skript erneut ausführen" -ForegroundColor Yellow
    exit
}

# Credentials abfragen
Write-Host "=== Authentifizierung ===" -ForegroundColor Cyan
$useDefaultCreds = Read-Host "Windows Default Credentials verwenden? (J/N)"

$credential = $null
if($useDefaultCreds -ne "J") {
    $credential = Get-Credential -Message "BC Benutzer-Credentials eingeben"
}

# Company ID ermitteln
$companyId = Get-BCCompanyId -Server $BCServer -Port $ApiPort -Instance $ServerInstance -CompanyName $CompanyName -Credential $credential

if(-not $companyId) {
    Write-Host "Konnte Company ID nicht ermitteln" -ForegroundColor Yellow
    exit
}

# Test-Parameter abfragen
Write-Host "=== Test-Parameter ===" -ForegroundColor Cyan
$accountingUnit = Read-Host "Accounting Unit (z.B. 1000)"
$periodDate = Read-Host "Period Date (Format: MMYYYY, z.B. 012024)"

# GET API testen
Test-PayrollDataAPI -Server $BCServer -Port $ApiPort -Instance $ServerInstance -CompanyId $companyId -Credential $credential

# POST API testen
if($accountingUnit -and $periodDate) {
    Test-PayrollExportAPI -Server $BCServer -Port $ApiPort -Instance $ServerInstance -CompanyId $companyId -AccountingUnit $accountingUnit -PeriodDate $periodDate -Credential $credential
}

Write-Host "=== Test abgeschlossen ===" -ForegroundColor Cyan
