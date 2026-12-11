<#
.SYNOPSIS
    Holt neue Aenderungen aus dem BC25-Repository und mergt sie auf einem Sync-Branch ins BC29-Repository.

.DESCRIPTION
    Voraussetzung: Im BC29-Repo existiert der Remote 'bc25' (Push gesperrt), der auf das BC25-Repo zeigt.

    Ablauf:
      1. 'bc25' holen und neue Commits zaehlen (BC25-Repo wird nur gelesen).
      2. Branch sync/bc25-<Datum> anlegen (optional in eigenem Worktree).
      3. 'bc25/develop' mergen (ohne Commit, damit vor dem Commit gebaut werden kann).
      4. Standardkonflikte loesen:
         - *.g.xlf        : BC29-Stand (wird vom Compiler neu erzeugt)
         - app.json       : nur wenn ausschliesslich die Zeile "version" kollidiert -> BC29-Version
      5. Uebrige Konflikte auflisten.

    Das Skript pusht nie und committet nie. Build, Commit und PR macht der Entwickler.

.PARAMETER StatusOnly
    Nur 'bc25' holen und die Anzahl neuer Commits melden. Aendert nichts. Gedacht fuer den Session-Start-Hook.

.PARAMETER Threshold
    Nur mit -StatusOnly: Ausgabe nur, wenn mindestens so viele neue Commits vorliegen. 0 = immer ausgeben.

.PARAMETER UseWorktree
    Merge in einem separaten Worktree (<Repo>_sync neben dem Repo). Noetig, wenn das Arbeitsverzeichnis
    uncommittete Aenderungen enthaelt.

.EXAMPLE
    .\Sync-BC25.ps1 -StatusOnly
.EXAMPLE
    .\Sync-BC25.ps1 -WhatIf
.EXAMPLE
    .\Sync-BC25.ps1 -UseWorktree
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$RemoteName = 'bc25',
    [string]$RemoteBranch = 'develop',
    [string]$BaseBranch = 'main',
    [switch]$UseWorktree,
    [switch]$StatusOnly,
    [int]$Threshold = 0
)

$ErrorActionPreference = 'Stop'

# Git liefert UTF-8 (Umlaute in Dateipfaden). Ohne diese Einstellung werden Pfade falsch gelesen.
try {
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [Console]::OutputEncoding = $utf8
    $OutputEncoding = $utf8
}
catch { }

function Invoke-Git {
    param(
        [Parameter(Mandatory)][string]$Dir,
        [Parameter(Mandatory)][string[]]$GitArgs,
        [switch]$AllowFail
    )
    # Native stderr-Ausgabe darf in Windows PowerShell 5.1 keinen Abbruch ausloesen
    $ErrorActionPreference = 'Continue'
    $out = & git -C $Dir -c core.quotepath=false @GitArgs 2>&1 | ForEach-Object { "$_" }
    $script:GitExit = $LASTEXITCODE
    if ($script:GitExit -ne 0 -and -not $AllowFail) {
        throw "git $($GitArgs -join ' ') fehlgeschlagen (Exit $script:GitExit): $($out -join ' | ')"
    }
    return @($out)
}

# Konfliktbloecke, die ausschliesslich die Zeile "version" betreffen, durch die BC29-Seite (HEAD) ersetzen.
# Gibt $null zurueck, wenn ein Block auch andere Zeilen betrifft.
function Resolve-VersionOnlyConflict {
    param([string]$Text)
    $rx = [regex]'(?ms)^<<<<<<< [^\r\n]*\r?\n(?<ours>.*?)^=======\r?\n(?<theirs>.*?)^>>>>>>> [^\r\n]*\r?\n'
    $matches = $rx.Matches($Text)
    if ($matches.Count -eq 0) { return $null }
    foreach ($m in $matches) {
        foreach ($side in @($m.Groups['ours'].Value, $m.Groups['theirs'].Value)) {
            foreach ($line in ($side -split '\r?\n')) {
                if ($line.Trim() -ne '' -and $line -notmatch '^\s*"version"\s*:') { return $null }
            }
        }
    }
    return $rx.Replace($Text, { param($m) $m.Groups['ours'].Value })
}

$repo = (Invoke-Git -Dir $PSScriptRoot -GitArgs @('rev-parse', '--show-toplevel') | Select-Object -First 1)
$remoteRef = "$RemoteName/$RemoteBranch"

if ((Invoke-Git -Dir $repo -GitArgs @('remote')) -notcontains $RemoteName) {
    throw "Remote '$RemoteName' existiert nicht. Einrichten: git remote add $RemoteName <Pfad zum BC25-Repo>; git remote set-url --push $RemoteName DISABLED"
}

# 1. BC25 holen (veraendert nur Remote-Referenzen, das BC25-Repo wird nur gelesen)
Invoke-Git -Dir $repo -GitArgs @('fetch', $RemoteName) | Out-Null
$count = [int](Invoke-Git -Dir $repo -GitArgs @('rev-list', '--count', '--no-merges', "$BaseBranch..$remoteRef") | Select-Object -First 1)

if ($StatusOnly) {
    if ($count -eq 0) {
        if ($Threshold -eq 0) { Write-Output "BC25-Sync: keine neuen Commits in $remoteRef." }
    }
    elseif ($count -ge $Threshold) {
        Write-Output "BC25-Sync: $count neue Commits in $remoteRef noch nicht in $BaseBranch (Schwelle $Threshold). Zum Synchronisieren: 'BC25 Sync'."
    }
    return
}

if ($count -eq 0) {
    Write-Host "Keine neuen Commits in $remoteRef. Nichts zu tun." -ForegroundColor Green
    return
}

Write-Host "$count neue Commits in $remoteRef (ohne Merge-Commits):" -ForegroundColor Cyan
Invoke-Git -Dir $repo -GitArgs @('log', "$BaseBranch..$remoteRef", '--no-merges', '--format=  %h %ad %s', '--date=short') | ForEach-Object { Write-Host $_ }

# Voraussetzungen pruefen
Invoke-Git -Dir $repo -GitArgs @('fetch', 'origin') | Out-Null
$behind = [int](Invoke-Git -Dir $repo -GitArgs @('rev-list', '--count', "$BaseBranch..origin/$BaseBranch") | Select-Object -First 1)
if ($behind -gt 0) {
    throw "$BaseBranch liegt $behind Commits hinter origin/$BaseBranch. Bitte zuerst: git switch $BaseBranch; git pull origin $BaseBranch"
}
if (-not $UseWorktree) {
    $dirty = Invoke-Git -Dir $repo -GitArgs @('status', '--short', '--untracked-files=no')
    if ($dirty.Count -gt 0) {
        throw "Das Arbeitsverzeichnis hat uncommittete Aenderungen. Erst committen/stashen oder mit -UseWorktree starten."
    }
}

# Branchname
$branch = 'sync/bc25-' + (Get-Date -Format 'yyyy-MM-dd')
$n = 2
while ((Invoke-Git -Dir $repo -GitArgs @('rev-parse', '--verify', '--quiet', "refs/heads/$branch") -AllowFail).Count -gt 0) {
    $branch = 'sync/bc25-' + (Get-Date -Format 'yyyy-MM-dd') + "-$n"
    $n++
}
$workDir = $repo
if ($UseWorktree) { $workDir = Join-Path (Split-Path $repo -Parent) ((Split-Path $repo -Leaf) + '_sync') }

if (-not $PSCmdlet.ShouldProcess($workDir, "Branch '$branch' von $BaseBranch anlegen und $remoteRef mergen (ohne Commit)")) { return }

# 2. Branch anlegen
if ($UseWorktree) {
    Invoke-Git -Dir $repo -GitArgs @('worktree', 'add', '-b', $branch, $workDir, $BaseBranch) | Out-Null
}
else {
    Invoke-Git -Dir $repo -GitArgs @('switch', '-c', $branch, $BaseBranch) | Out-Null
}
Write-Host "Branch '$branch' angelegt in $workDir" -ForegroundColor Cyan

# 3. Merge ohne Commit
Invoke-Git -Dir $workDir -GitArgs @('merge', '--no-ff', '--no-commit', $remoteRef) -AllowFail | Out-Null
$mergeExit = $script:GitExit

# 4. Standardkonflikte
$unmerged = @(Invoke-Git -Dir $workDir -GitArgs @('diff', '--name-only', '--diff-filter=U'))
foreach ($f in $unmerged) {
    if ($f -match '\.g\.xlf$') {
        Invoke-Git -Dir $workDir -GitArgs @('checkout', '--ours', '--', $f) | Out-Null
        Invoke-Git -Dir $workDir -GitArgs @('add', '--', $f) | Out-Null
        Write-Host "  geloest (BC29-Stand, nach Build neu erzeugt): $f" -ForegroundColor Green
    }
    elseif ($f -match '(^|/)app\.json$') {
        $path = Join-Path $workDir $f
        $bytes = [System.IO.File]::ReadAllBytes($path)
        $hasBom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
        $text = (New-Object System.Text.UTF8Encoding($false)).GetString($bytes)
        if ($hasBom) { $text = $text.TrimStart([char]0xFEFF) }
        $resolved = Resolve-VersionOnlyConflict -Text $text
        if ($null -ne $resolved) {
            [System.IO.File]::WriteAllText($path, $resolved, (New-Object System.Text.UTF8Encoding($hasBom)))
            Invoke-Git -Dir $workDir -GitArgs @('add', '--', $f) | Out-Null
            Write-Host "  geloest (nur Version, BC29-Wert): $f" -ForegroundColor Green
        }
        else {
            Write-Host "  MANUELL: $f (Konflikt betrifft mehr als die Version)" -ForegroundColor Yellow
        }
    }
}

# 5. Ergebnis
$left = @(Invoke-Git -Dir $workDir -GitArgs @('diff', '--name-only', '--diff-filter=U'))
Write-Host ''
if ($left.Count -gt 0) {
    Write-Host "Offene Konflikte ($($left.Count)):" -ForegroundColor Yellow
    $left | ForEach-Object { Write-Host "  $_" }
}
else {
    Write-Host 'Keine offenen Konflikte.' -ForegroundColor Green
}
Write-Host ''
Write-Host 'Naechste Schritte:' -ForegroundColor Cyan
Write-Host "  1. Offene Konflikte loesen und mit 'git add' markieren"
Write-Host "  2. app.json pruefen: git diff --cached app/app.json (Abhaengigkeiten/Versionen aus BC25 nicht blind uebernehmen)"
Write-Host '  3. In VS Code bauen (Strg+Shift+B), Fehler beheben'
Write-Host "  4. Erst danach: git commit, git push -u origin $branch, PR nach $BaseBranch"
Write-Host "  Abbrechen: git merge --abort"
if ($UseWorktree) { Write-Host "  Aufraeumen nach dem PR: git worktree remove `"$workDir`"" }
