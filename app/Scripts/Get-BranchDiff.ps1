$days = 90
$since = (Get-Date).AddDays(-$days).ToString("yyyy-MM-dd")

# Merges die in develop aber NICHT in main sind
$onlyInDevelop = git log origin/main..origin/develop --merges --pretty=format:"%ad|%s" --date=short --since="$since"

# Merges die in main aber NICHT in develop sind
$onlyInMain = git log origin/develop..origin/main --merges --pretty=format:"%ad|%s" --date=short --since="$since"

function ConvertTo-MergeObjects($lines, $branch) {
    $lines | ForEach-Object {
        if ($_ -match '^([^|]+)\|(.+)') {
            [PSCustomObject]@{
                Date        = $matches[1]
                Description = $matches[2]
                Branch      = $branch
            }
        }
    } | Sort-Object Date -Descending
}

$developData = ConvertTo-MergeObjects $onlyInDevelop "develop"
$mainData    = ConvertTo-MergeObjects $onlyInMain    "main"

Write-Host "Merges nur in [develop] (nicht in main) - letzte $days Tage:" -ForegroundColor Cyan
if ($developData) {
    $developData | ForEach-Object { Write-Host "[$($_.Date)] $($_.Description)" }
} else {
    Write-Host "  (keine)" -ForegroundColor DarkGray
}

Write-Host "`nMerges nur in [main] (nicht in develop) - letzte $days Tage:" -ForegroundColor Green
if ($mainData) {
    $mainData | ForEach-Object { Write-Host "[$($_.Date)] $($_.Description)" }
} else {
    Write-Host "  (keine)" -ForegroundColor DarkGray
}

Write-Host "`nZusammenfassung:" -ForegroundColor Yellow
Write-Host "  Nur in develop : $($developData.Count)" -ForegroundColor Cyan
Write-Host "  Nur in main    : $($mainData.Count)"    -ForegroundColor Green
