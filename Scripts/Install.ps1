
#import-module "C:\Program Files\Microsoft Dynamics 365 Business Central\252\Service\NavAdminTool.ps1"

#Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\Kumavision AG_GAEB Interface and Calculation_25.5.261.0.app' #-SkipVerification -Scope Tenant -Force
#Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\Kumavision AG_KUMAVISION project GAEB Bridge_25.5.295.0.app' #-SkipVerification -Scope Tenant -Force
#Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\Kumavision AG_KUMAVISION Core_25.5.702.0.app' #-SkipVerification -Scope Tenant -Force
#Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\Kumavision AG_KUMAVISION project_25.5.3292.0.app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Core\Core 25.2.0.350853 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Delivery Network\CDN 25.2.0.350855 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Connector App\CCA 25.2.0.350865 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Business Foundation\CBF 25.2.0.350854 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Document Capture\DC 25.2.1.357462 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Document Capture\DC on-premises 25.2.1.357462 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\New\DC25.02.01+EM25.02-Base-APP\App\BC 25.2 (BC 2024 Wave 2 CU2)\Expense Management\EM 25.2.0.351247 - 25.2 (BC 2024 Wave 2 CU2).app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\Install\Kumavision\TechnicalUpdateDir\Setup\BC\applications\DataSearch\app\Microsoft_Data Search.app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\Install\Kumavision\TechnicalUpdateDir\Apps\Kumavision AG_DMS and ECM Interface_25.5.664.0.app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\Install\Kumavision\TechnicalUpdateDir\Apps\Kumavision AG_Advance Payment_25.5.1334.0.app'
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\Install\Kumavision\TechnicalUpdateDir\Apps\Hörmann Informationssysteme_HIS AddOn Agiles_25.5.0.20250404-runtime2505-UNSIGNED.app' -SkipVerification
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\_INSTALL\BC\Appz\GSGroup AS_Handyman Field-Service Management for Dynamics 365 Business Central_2.0.0.20.app' -SkipVerification
Publish-NavApp -ServerInstance BCTest02 -Path 'C:\Install\Kumavision\TechnicalUpdateDir\Apps\Hörmann Informationssysteme_HIS AddOn Hörmann Gruppe_25.5.0.20250416.app' -SkipVerification

Write-Output "Publish erfolgreich" 

# Synchronisiert die DAtenstrukturen und Installiert die App. eine alte Version muss dabei nicht vorher deinstalliert werden


#Sync-NAVApp -ServerInstance BCTest02 -Name 'KUMAVISION Core' -Version '25.5.702.0' -Mode Add
#Sync-NAVApp -ServerInstance BCTest02 -Name 'KUMAVISION project GAEB Bridge' -Version '25.5.295.0' -Mode ForceSync
#Sync-NAVApp -ServerInstance BCTest02 -Name 'GAEB Interface and Calculation' -Version '25.5.261.0' -Mode Add
#Sync-NAVApp -ServerInstance BCTest02 -Name 'KUMAVISION project' -Version '25.5.3292.0' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Core' -Version '25.2.0.350853' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Delivery Network' -Version '25.2.0.350855' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Connector App' -Version '25.2.0.350865' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Business Foundation' -Version '25.2.0.350854' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Document Capture' -Version '25.2.1.357462' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Document Capture OnPremise' -Version '25.2.1.357462' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Continia Expense Management' -Version '25.2.0.351247' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'DMS and ECM Interface' -Version '25.5.664.0' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Advance Payment' -Version '25.5.1334.0' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'HIS AddOn Agiles' -Version '25.5.0.20250404' -Mode Add
Sync-NAVApp -ServerInstance BCTest02 -Name 'Handyman Field-Service Management for Dynamics 365 Business Central' -Mode Force
Sync-NAVApp -ServerInstance BCTest02 -Name 'HIS AddOn Hörmann Gruppe'-Version '25.5.0.20250416' 


#-Mode Development

Write-Output "Sync erfolgreich"

#Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'GAEB Interface and Calculation' -Version '25.5.261.0'
#Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'KUMAVISION Core' -Version '25.5.702.0'
#Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'KUMAVISION project GAEB Bridge' -Version '25.5.295.0'
#Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'KUMAVISION project' -Version '25.5.3292.0'
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Core' -Version '25.2.0.350853' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Delivery Network' -Version '25.2.0.350855' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Connector App' -Version '25.2.0.350865' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Business Foundation' -Version '25.2.0.350854'
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Document Capture' -Version '25.2.1.357462' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Document Capture OnPremise' -Version '25.2.1.357462' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Continia Expense Management' -Version '25.2.0.351247' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'DMS and ECM Interface' -Version '25.5.664.0'
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Advance Payment' -Version '25.5.1334.0'
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'HIS AddOn Agiles' -Version '25.5.0.20250404' 
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'Handyman Field-Service Management for Dynamics 365 Business Central'
Start-NAVAppDataUpgrade -ServerInstance BCTest02 -Name 'HIS AddOn Hörmann Gruppe'-Version '25.5.0.20250416'
#Install-NAVApp -ServerInstance BCTest -Name 'DMS and ECM Interface' -Version '25.3.625.0'
Write-Output "Data Upgrade erfolgreich"
#Unpublish-NAVApp -ServerInstance BCTest02 -Name 'Handyman Field-Service Management for Dynamics 365 Business Central'
