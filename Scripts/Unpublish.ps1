import-module "C:\VS_Projects\BC14_to_BC23\HIS_BC14_to_BC23\Scripts\NavAdminTool.ps1"
 
$Instance = "BCTest02"
 
$TimeStamp = Get-Date
Write-Output ($TimeStamp.ToString() + " Gestartet")
$Apps = Get-NAVAppInfo -ServerInstance $Instance |ForEach-Object{Get-NAVAppInfo -ServerInstance $Instance -Tenant default -TenantSpecificProperties -Id $_.AppId.Value -Version $_.Version}
$Apps | Where-Object{-not $_.IsInstalled}| Select-Object Name, Publisher, Version | out-gridview -OutputMode Multiple -Title 'Select Apps to Unpublish'  | ForEach-Object{Write-Host "Unpublishing $($_.Name) v$($_.Version)";Unpublish-NAVApp -ServerInstance $Instance -Name $_.Name -Version $_.Version}
$TimeStamp = Get-Date
Write-Output ($TimeStamp.ToString() + " Fertig")