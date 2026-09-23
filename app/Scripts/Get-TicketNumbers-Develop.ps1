$days = 30
$since = (Get-Date).AddDays(-$days).ToString("yyyy-MM-dd")
$commits = git log origin/develop --since="$since" --no-merges --pretty=format:"%ad|%H|%s" --date=short
$merges = git log origin/develop --since="$since" --merges --pretty=format:"%ad|%s" --date=short

$prData = $commits | Where-Object { $_ -match '\b(\d{6,}|HOER\S*)\b' } | ForEach-Object {
    if ($_ -match '^([^|]+)\|([^|]+)\|(.+)') {
        $date = $matches[1]
        $hash = $matches[2]
        $subject = $matches[3]
        if ($subject -match '\b(\d{6,}|HOER\S*)\b') {
            $inMain = (git branch --contains $hash -r | Select-String 'origin/main') -ne $null
            [PSCustomObject]@{
                Date = $date
                Ticket = $matches[1]
                Description = $subject
                InMain = $inMain
            }
        }
    }
} | Sort-Object Date -Descending

$prWithoutTicket = $commits | Where-Object { $_ -notmatch '\b(\d{6,}|HOER\S*)\b' } | ForEach-Object {
    if ($_ -match '^([^|]+)\|([^|]+)\|(.+)') {
        $hash = $matches[2]
        $inMain = (git branch --contains $hash -r | Select-String 'origin/main') -ne $null
        [PSCustomObject]@{
            Date = $matches[1]
            Description = $matches[3]
            InMain = $inMain
        }
    }
} | Sort-Object Date -Descending

$mergeData = $merges | ForEach-Object {
    if ($_ -match '^([^|]+)\|(.+)') {
        [PSCustomObject]@{
            Date = $matches[1]
            Description = $matches[2]
        }
    }
} | Sort-Object Date -Descending

$tickets = $prData.Ticket | Sort-Object -Unique

Write-Host "Pull-Requests in [develop] der letzten $days Tage:" -ForegroundColor Cyan
$prData | ForEach-Object { 
    $status = if ($_.InMain) { "[Main]" } else { "" }
    Write-Host "[$($_.Date)] $status `"Ticket#$($_.Ticket) $($_.Description)`""
}

Write-Host "`nPull-Requests ohne Ticket/HOER:" -ForegroundColor Yellow
$prWithoutTicket | ForEach-Object {
    $status = if ($_.InMain) { "[Main]" } else { "" }
    Write-Host "[$($_.Date)] $status `"$($_.Description)`""
}

Write-Host "`nMerges:" -ForegroundColor Magenta
$mergeData | ForEach-Object {
    Write-Host "[$($_.Date)] `"$($_.Description)`""
}

Write-Host "`nEindeutige Ticketnummern:" -ForegroundColor Yellow
$tickets | ForEach-Object { Write-Host $_ }
Write-Host "`nAnzahl: $($tickets.Count)" -ForegroundColor Cyan
