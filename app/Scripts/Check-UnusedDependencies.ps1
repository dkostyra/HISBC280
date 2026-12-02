# Check-UnusedDependencies.ps1
# Prueft, ob alle in app.json deklarierten Abhaengigkeiten im AL-Code referenziert werden.
#
# Methode: Sucht in allen .al-Dateien nach dem Publisher-Namen jeder Abhaengigkeit.
# Kein Treffer = WAHRSCHEINLICH keine direkte Nutzung.
# Endgueltige Gewissheit gibt nur das Entfernen der Abhaengigkeit und erneutes Kompilieren.

param(
    [string]$AppJsonPath = "$PSScriptRoot\..\app.json",
    [string]$SrcPath     = "$PSScriptRoot\..\src"
)

$appJson   = Get-Content $AppJsonPath -Raw | ConvertFrom-Json
$alFiles   = Get-ChildItem $SrcPath -Recurse -Filter "*.al" | Select-Object -ExpandProperty FullName
$allAlCode = ($alFiles | ForEach-Object { Get-Content $_ -Raw }) -join "`n"

Write-Host ""
Write-Host "Pruefe $($appJson.dependencies.Count) Abhaengigkeiten gegen $($alFiles.Count) AL-Dateien..."
Write-Host ""
Write-Host ("{0,-55} {1,-30} {2}" -f "Name", "Publisher", "Status")
Write-Host ("-" * 100)

$unused = @()

foreach ($dep in $appJson.dependencies) {
    $namePattern      = [regex]::Escape($dep.name)
    $publisherPattern = [regex]::Escape($dep.publisher)

    $foundByName      = $allAlCode -match $namePattern
    $foundByPublisher = $allAlCode -match $publisherPattern

    if ($foundByName) {
        $status = "[OK] Name gefunden"
        $color  = "Green"
    } elseif ($foundByPublisher) {
        $status = "[~]  Nur Publisher gefunden"
        $color  = "Yellow"
        $unused += $dep
    } else {
        $status = "[!!] NICHT gefunden"
        $color  = "Red"
        $unused += $dep
    }

    $shortName      = $dep.name.Substring(0, [Math]::Min(54, $dep.name.Length))
    $shortPublisher = $dep.publisher.Substring(0, [Math]::Min(29, $dep.publisher.Length))
    Write-Host ("{0,-55} {1,-30} {2}" -f $shortName, $shortPublisher, $status) -ForegroundColor $color
}

Write-Host ""
Write-Host "--- Zusammenfassung ---"
if ($unused.Count -eq 0) {
    Write-Host "Alle Abhaengigkeiten haben mindestens einen Treffer im Code." -ForegroundColor Green
} else {
    Write-Host "$($unused.Count) Abhaengigkeit(en) ohne direkten Namens-Treffer im AL-Code:" -ForegroundColor Yellow
    $unused | ForEach-Object { Write-Host "  - $($_.name) ($($_.publisher))" -ForegroundColor Yellow }
    Write-Host ""
    Write-Host "Tipp: Entferne diese aus app.json und pruefe, ob der AL-Compiler noch erfolgreich ist." -ForegroundColor Cyan
}
