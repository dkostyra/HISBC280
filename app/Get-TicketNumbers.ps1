$since = (Get-Date).AddDays(-28).ToString("yyyy-MM-dd")
$commits = git log --since="$since" --pretty=format:"%s%n%b"

$tickets = $commits | Select-String -Pattern '\b\d{6,}\b' -AllMatches | 
    ForEach-Object { $_.Matches.Value } | 
    Sort-Object -Unique

Write-Host "Ticketnummern der letzten 4 Wochen:" -ForegroundColor Green
$tickets | ForEach-Object { Write-Host $_ }
Write-Host "`nAnzahl: $($tickets.Count)" -ForegroundColor Cyan
