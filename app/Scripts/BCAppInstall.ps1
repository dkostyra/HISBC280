import-module 'C:\VS_Projects\BC14_to_BC23\HIS_BC14_to_BC23\app\Scripts\Modules\Admin\NavAdminTool.ps1'

#>PARAMETERS ##############################################################################################
#-->Server Instance to be updated with app ------------------------------------------------------------------
$Instance = 'BCTest02' 
#$Instance = 'BC252KVS'
#$Instance= 'BCTest'
#$Instance= 'BCQS2'
#$Instance= 'BCProd2'


#<--

#--> Job Queue Instance to be restarted ----------------------------------------------------------------------
#$JQInstance = 'BCTest_JQ'
#<--

#--> Path for new License file -------------------------------------------------------------------------------
#$LicPath = 'C:\_INSTALL\Lizenz BC und andere\02052025\HÖH_BC25_250502.bclicense'
#<--


#--> Use this for app File reference ---------------------------------------------------------------------

$AppFolder = 'C:\VS_Projects\BC14_to_BC23\HIS_BC14_to_BC23\AppInstall'
$AppName = 'HIS AddOn Hörmann Gruppe'
$AppFile = 'Hörmann Informationssysteme_HIS AddOn Hörmann Gruppe_25.5.0.20250601.app'
$AppPath = $AppFolder + $AppFile
$version = $AppPath -replace '.*_(.*)\.app','$1'
#<--

#--> OR use this for app File reference ------------------------------------------------------------------

#$AppPath = 'C:\_INSTALL\BC\Appz\GSGroup AS_Handyman Field-Service Management for Dynamics 365 Business Central_2.0.0.49.app'
#$version = '2.0.0.49'
#$AppName = 'Handyman Field-Service Management for Dynamics 365 Business Central'
#$AppPath = 'C:\_INSTALL\BC\Appz\SIEVERS-GROUP_SIEVERS XRechnung_25.0.0.119.app'
#$version = '25.0.0.119'
#$AppName = 'SIEVERS XRechnung'

#<--

#<END OF PARAMETERS ########################################################################################


#>Stop Server instance for JQ -------------------------------------------------------------------------------

#Write-Output 'Stopping Job Queue Service' $JQInstance
#Stop-NAVServerInstance $JQInstance
#Write-Output 'Job Queue Service' $JQInstance 'stopped.'
#<-----------------------------------------------------------------------------------------------------------

#>Installing App --------------------------------------------------------------------------------------------
Write-Output 'Publishing ' $AppPath
Write-Output 'Publish App...' 
Publish-NavApp -ServerInstance $Instance -Path $AppPath -SkipVerification -Force
Write-Output 'Publish erfolgreich'

Write-Output 'Sync App...'
Sync-NAVApp -ServerInstance $Instance -Name $AppName -Version $version -mode add #ForceSync  #-Force #
Write-Output 'Sync erfolgreich'

Write-Output 'Data-Upgrade...'
Start-NAVAppDataUpgrade -ServerInstance $Instance -Name $AppName -Version $version #-Force #-SyncMode ForceSync
Write-Output 'Data-Upgrade erfolgreich'

Write-Output $Instance
Write-Output $AppPath
Write-Output $AppName
Write-Output $version
#<-----------------------------------------------------------------------------------------------------------

#>Import new License file -----------------------------------------------------------------------------------
#Write-Output 'Importing License file' + $LicPath + ' to ' + $Instance
#Import-NAVServerLicense -LicenseFile $LicPath -ServerInstance $Instance
#Write-Output 'License imported'
#<-----------------------------------------------------------------------------------------------------------

#> Restart target Server Instance----------------------------------------------------------------------------
#Write-Output 'Restarting Server Instance ' + $Instance
#Restart-NAVServerInstance $Instance
#Write-Output 'Server Instance ' + $Instance + ' restarted'
#<-----------------------------------------------------------------------------------------------------------

#>Start Server instance for JQ ------------------------------------------------------------------------------
#Write-Output 'Starting JQ Service ' $JQInstance
#Start-NAVServerInstance BCTest_JQ
#Write-Output 'Job Queue Instance' $JQInstance 'started.'
#<-----------------------------------------------------------------------------------------------------------

#>Unpublish App
#import-module 'C:\Program Files\Microsoft Dynamics 365 Business Central\252\Service\NavAdminTool.ps1'
#Get-NAVAppInfo -ServerInstance 'BCTest02' -Name 'HIS AddOn Hörmann Gruppe' -Version 25.5.0.20250523 | Unpublish-NAVApp
Write-Output 'Skript beendet'
