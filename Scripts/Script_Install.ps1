import-module "C:\VS_Projects\BC14_to_BC23\HIS_BC14_to_BC23\Scripts\NavAdminTool.ps1"
$Instance = "BCTest02"
 
 
$AppPathFile = "C:\Users\kumavision\.....app"
 
 
 
$AppName  = $AppPatHFile.Split("_")[$parts.Length - 2]
 
$version = $AppPathFile -replace '.*_(.*)\.app','$1'
 
 
$ImportLicense = $false
 
$DevLicenseFile = "C:\Users\kumavision\....bclicense"
 
$CustomerLicenseFile = "C:\Users\kumavision\....bclicense"
 
 
if ($ImportLicense)
 
{
 
Import-NAVServerLicense -LicenseFile $DevLicenseFile -ServerInstance $Instance
 
Write-Output "DEVLizenz aktiv"
 
}
 
 
Publish-NavApp -ServerInstance $Instance -Path $AppPathFile -SkipVerification
 
$TimeStamp = Get-Date
 
Write-Output ($TimeStamp.ToString() + " " + "Publish erfolgreich")
 
Sync-NAVApp -ServerInstance $Instance -Name $AppName -Version $version -Mode add # Force to  update to 448 or later from 445 or earlier.
 
$TimeStamp = Get-Date
 
Write-Output ($TimeStamp.ToString() + " " + "Sync erfolgreich")
 
Start-NAVAppDataUpgrade -ServerInstance $Instance -Name $AppName -Version $version
 
$TimeStamp = Get-Date
 
Write-Output ($TimeStamp.ToString() + " " + "Data-Upgrade erfolgreich")
 
 
 
if ($ImportLicense)
 
{
 
Import-NAVServerLicense -LicenseFile $CustomerLicenseFile -ServerInstance $Instance
 
$TimeStamp = Get-Date
 
Write-Output ($TimeStamp.ToString() + " " +"Kundenlizenz aktiv")
 
}