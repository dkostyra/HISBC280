param(
    [Parameter(Mandatory)][string]$XmlFilePath,
    [Parameter(Mandatory)][string]$BcServer,       # z.B. http://bcserver:7048
    [Parameter(Mandatory)][string]$BcInstance,     # z.B. BC250
    [Parameter(Mandatory)][string]$CompanyName,    # z.B. CRONUS AG
    [Parameter(Mandatory)][string]$BcUser,
    [Parameter(Mandatory)][string]$BcPassword,
    [string]$LogPath = (Join-Path (Split-Path $XmlFilePath) "Import-$(Get-Date -f 'yyyyMMdd_HHmmss').log")
)

# --- Logging ---
$script:logEntries = [System.Collections.Generic.List[string]]::new()

function Write-Log {
    param([string]$Message, [ValidateSet('INFO','WARN','ERROR')]$Level = 'INFO')
    $line = "$(Get-Date -f 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    $script:logEntries.Add($line)
    switch ($Level) {
        'INFO'  { Write-Host   $line -ForegroundColor Cyan }
        'WARN'  { Write-Host   $line -ForegroundColor Yellow }
        'ERROR' { Write-Host   $line -ForegroundColor Red }
    }
}

function Save-Log {
    $script:logEntries | Set-Content -Path $LogPath -Encoding UTF8
    Write-Host "`nLogdatei: $LogPath" -ForegroundColor DarkGray
}

$baseUrl  = "$BcServer/$BcInstance/api/v2.0/companies(name='$CompanyName')"
$headers  = @{
    Authorization  = "Basic " + [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${BcUser}:${BcPassword}"))
    "Content-Type" = "application/json"
    Accept         = "application/json"
}

# --- XML einlesen (ISO-8859-1) ---
$xmlContent = [System.IO.File]::ReadAllText($XmlFilePath, [System.Text.Encoding]::GetEncoding("ISO-8859-1"))
$xml        = [xml]$xmlContent

# Namespace-Manager für OpenTrans + BMEcat
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("ot",     "http://www.opentrans.org/XMLSchema/2.1")
$ns.AddNamespace("bmecat","http://www.bmecat.org/bmecat/2005")

# --- Hilfsfunktion: XPath mit Namespace ---
function xval([xml]$doc, [System.Xml.XmlNamespaceManager]$nsm, [string]$xpath) {
    $node = $doc.SelectSingleNode($xpath, $nsm)
    if ($node) { return $node.InnerText.Trim() }
    return $null
}

# --- Kopfdaten lesen ---
$supplierOrderId = xval $xml $ns "//ot:ORDERRESPONSE_INFO/ot:SUPPLIER_ORDER_ID"
$orderDate       = (xval $xml $ns "//ot:ORDERRESPONSE_INFO/ot:ORDER_DATE") -replace 'T.*',''

# Lieferant: PARTY_ROLE = supplier → PARTY_ID
$supplierNode = $xml.SelectSingleNode(
    "//ot:PARTY[ot:PARTY_ROLE='supplier']/bmecat:PARTY_ID", $ns)
$vendorNo = if ($supplierNode) { $supplierNode.InnerText.Trim() } else { $null }

if (-not $vendorNo) {
    Write-Log "Kein Lieferant (PARTY_ROLE=supplier) in der XML gefunden." ERROR
    Save-Log
    exit 1
}

Write-Log "Starte Import: XML=$XmlFilePath"
Write-Log "Lege Bestellung an: Lieferant=$vendorNo, Datum=$orderDate, LieferantenBestellNr=$supplierOrderId"

# --- Bestellkopf anlegen ---
$orderBody = @{
    vendorNumber        = $vendorNo
    orderDate           = $orderDate
    vendorOrderNo       = $supplierOrderId
} | ConvertTo-Json

try {
    $newOrder = Invoke-RestMethod -Uri "$baseUrl/purchaseOrders" `
                                  -Method Post -Headers $headers -Body $orderBody
} catch {
    $bcError = $null
    try { $bcError = ($_.ErrorDetails.Message | ConvertFrom-Json).error.message } catch {}
    Write-Log "Fehler beim Anlegen des Bestellkopfs: $($bcError ?? $_)" ERROR
    Save-Log
    exit 1
}

$orderId = $newOrder.id
Write-Log "Bestellkopf angelegt: Nr=$($newOrder.number), Id=$orderId"

# --- Bestellzeilen anlegen ---
$items = $xml.SelectNodes("//ot:ORDERRESPONSE_ITEM", $ns)

foreach ($item in $items) {
    $lineNo      = $item.SelectSingleNode("ot:LINE_ITEM_ID",                    $ns)?.InnerText.Trim()
    $supplierPid = $item.SelectSingleNode("ot:PRODUCT_ID/bmecat:SUPPLIER_PID",  $ns)?.InnerText.Trim()
    $description = $item.SelectSingleNode("ot:PRODUCT_ID/bmecat:DESCRIPTION_SHORT", $ns)?.InnerText.Trim()
    $quantity    = [decimal]($item.SelectSingleNode("ot:QUANTITY",              $ns)?.InnerText.Trim())
    $unitPrice   = [decimal]($item.SelectSingleNode("ot:PRODUCT_PRICE_FIX/bmecat:PRICE_AMOUNT", $ns)?.InnerText.Trim())

    $lineBody = @{
        documentId          = $orderId
        lineType            = "Item"
        lineObjectNumber    = $supplierPid   # Artikelnummer aus SUPPLIER_PID
        description         = $description
        quantity            = $quantity
        directUnitCost      = $unitPrice
    } | ConvertTo-Json

    try {
        $newLine = Invoke-RestMethod `
            -Uri "$baseUrl/purchaseOrders($orderId)/purchaseOrderLines" `
            -Method Post -Headers $headers -Body $lineBody
        Write-Log "Zeile $lineNo angelegt: $supplierPid | $description | Menge=$quantity | EP=$unitPrice"
    } catch {
        $bcError = $null
        try { $bcError = ($_.ErrorDetails.Message | ConvertFrom-Json).error.message } catch {}
        Write-Log "Fehler bei Zeile $lineNo ($supplierPid): $($bcError ?? $_)" WARN
    }
}

$errorCount = ($script:logEntries | Where-Object { $_ -match '\[ERROR\]|\[WARN\]' }).Count
Write-Log "Import abgeschlossen. Bestellung: $($newOrder.number) | Zeilen gesamt: $($items.Count) | Warnungen/Fehler: $errorCount"
Save-Log
