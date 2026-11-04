$days = 90
$since = (Get-Date).AddDays(-$days).ToString("yyyy-MM-dd")

# Merges die in develop aber NICHT in main sind
$onlyInDevelop = git log origin/main..origin/develop --merges --pretty=format:"%ad|%H|%s" --date=short --since="$since"

# Merges die in main aber NICHT in develop sind
$onlyInMain = git log origin/develop..origin/main --merges --pretty=format:"%ad|%H|%s" --date=short --since="$since"

$typeMap = @{
    'Tab' = 'Table'; 'TabExt' = 'TableExtension'; 'TableExt' = 'TableExtension'
    'Pag' = 'Page'; 'PagExt' = 'PageExtension'; 'PageExt' = 'PageExtension'
    'Cod' = 'Codeunit'; 'Rep' = 'Report'; 'RepExt' = 'ReportExtension'; 'ReportExt' = 'ReportExtension'
    'Enum' = 'Enum'; 'EnumExt' = 'EnumExtension'
    'Xml' = 'XmlPort'; 'Qry' = 'Query'; 'Pro' = 'Profile'; 'Per' = 'PermissionSet'
}

function Get-CommitDetails($commitHash) {
    $message = git log --pretty=format:"%s" "$commitHash^2" -1 2>$null
    $files = git diff "$commitHash^1" $commitHash --name-only 2>$null
    $objects = foreach ($file in $files) {
        $fileName = [System.IO.Path]::GetFileName($file)
        if ($fileName -match '^(\d+)\.(.+)\.([A-Za-z]+)\.al$') {
            [PSCustomObject]@{
                Type   = if ($typeMap.ContainsKey($matches[3])) { $typeMap[$matches[3]] } else { $matches[3] }
                Number = $matches[1]
                Name   = $matches[2]
            }
        } elseif ($fileName -match '^(.+)\.([A-Za-z]+)\.al$') {
            [PSCustomObject]@{
                Type   = if ($typeMap.ContainsKey($matches[2])) { $typeMap[$matches[2]] } else { $matches[2] }
                Number = ''
                Name   = $matches[1]
            }
        }
    }
    [PSCustomObject]@{ Message = $message; Objects = $objects }
}

function ConvertTo-MergeObjects($lines, $branch) {
    $lines | ForEach-Object {
        if ($_ -match '^([^|]+)\|([^|]+)\|(.+)') {
            [PSCustomObject]@{
                Date        = $matches[1]
                CommitHash  = $matches[2]
                Description = $matches[3]
                Branch      = $branch
            }
        }
    } | Sort-Object Date -Descending
}

$developData = ConvertTo-MergeObjects $onlyInDevelop "develop"
$mainData    = ConvertTo-MergeObjects $onlyInMain    "main"

Write-Host "Merges nur in [develop] (nicht in main) - letzte $days Tage:" -ForegroundColor Cyan
if ($developData) {
    $developData | ForEach-Object {
        Write-Host "[$($_.Date)] $($_.Description)" -ForegroundColor Cyan
        $details = Get-CommitDetails $_.CommitHash
        if ($details.Message) { Write-Host "         >> $($details.Message)" -ForegroundColor Gray }
        if ($details.Objects) {
            $details.Objects | ForEach-Object { Write-Host "         $($_.Type) $($_.Number) $($_.Name)" -ForegroundColor DarkCyan }
        }
    }
} else {
    Write-Host "  (keine)" -ForegroundColor DarkGray
}

Write-Host "`nMerges nur in [main] (nicht in develop) - letzte $days Tage:" -ForegroundColor Green
if ($mainData) {
    $mainData | ForEach-Object {
        Write-Host "[$($_.Date)] $($_.Description)" -ForegroundColor Green
        $details = Get-CommitDetails $_.CommitHash
        if ($details.Message) { Write-Host "         >> $($details.Message)" -ForegroundColor Gray }
        if ($details.Objects) {
            $details.Objects | ForEach-Object { Write-Host "         $($_.Type) $($_.Number) $($_.Name)" -ForegroundColor DarkGreen }
        }
    }
} else {
    Write-Host "  (keine)" -ForegroundColor DarkGray
}

Write-Host "`nZusammenfassung:" -ForegroundColor Yellow
Write-Host "  Nur in develop : $($developData.Count)" -ForegroundColor Cyan
Write-Host "  Nur in main    : $($mainData.Count)"    -ForegroundColor Green
