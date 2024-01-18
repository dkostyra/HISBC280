tableextension 50429 HIStableextension50429 extends "ES Security Setup"
{
    Caption = 'Security Setup';
    fields
    {
        modify("Primary Key")
        {
            Caption = 'Primary Key';
        }
        modify("Table Level Security")
        {
            Caption = 'Table Level Security';
        }
        modify("Form Level Security")
        {
            Caption = 'Form Level Security';
        }
        modify("Report Level Security")
        {
            Caption = 'Report Level Security';
        }
        modify("Dataport Level Security")
        {
            Caption = 'Dataport Level Security';
        }
        modify("Codeunit Level Security")
        {
            Caption = 'Codeunit Level Security';
        }
        modify("XMLPort Level Security")
        {
            Caption = 'XMLPort Level Security';
        }
        modify("Page Level Security")
        {
            Caption = 'Page Level Security';
        }
        modify("All Free Tables Role ID")
        {
            Caption = 'All Free Tables Permission Set ID';
        }
        modify("All Free Forms Role ID")
        {
            Caption = 'All Free Forms Permission Set ID';
        }
        modify("All Free Reports Role ID")
        {
            Caption = 'All Free Reports Permission Set ID';
        }
        modify("All Free Dataports Role ID")
        {
            Caption = 'All Free Dataports Permission Set ID';
        }
        modify("All Free Codeunits Role ID")
        {
            Caption = 'All Free Codeunits Permission Set ID';
        }
        modify("All Free XMLPorts Role ID")
        {
            Caption = 'All Free XMLPorts Permission Set ID';
        }
        modify("All Free Pages Role ID")
        {
            Caption = 'All Free Pages Permission Set ID';
        }
        modify("ALL Role ID")
        {
            Caption = 'ALL Permission Set ID';
        }
        modify("SUPER Role ID")
        {
            Caption = 'SUPER Permission Set ID';
        }
        modify("SUPER (DATA) Role ID")
        {
            Caption = 'SUPER (DATA) Permission Set ID';
        }
        modify("Source Code File Name")
        {
            Caption = 'Source Code File Name';
        }
        modify("Test Mode")
        {
            Caption = 'Test Mode';
        }
        modify("Import Source Code")
        {
            Caption = 'Import Source Code';
        }
        modify("Restore Point Nos.")
        {
            Caption = 'Restore Point Nos.';
        }
        modify("Recording Nos.")
        {
            Caption = 'Recording Nos.';
        }
        modify("All Limited Tables Role ID")
        {
            Caption = 'All Limited Tables Permission Set ID';
        }
        modify("All Limited Forms Role ID")
        {
            Caption = 'All Limited Forms Permission Set ID';
        }
        modify("All Limited Reports Role ID")
        {
            Caption = 'All Limited Reports Permission Set ID';
        }
        modify("All Limited Dataports Role ID")
        {
            Caption = 'All Limited Dataports Permission Set ID';
        }
        modify("All Limited Codeunits Role ID")
        {
            Caption = 'All Limited Codeunits Permission Set ID';
        }
        modify("All Limited XMLPorts Role ID")
        {
            Caption = 'All Limited XMLPorts Permission Set ID';
        }
        modify("All Limited Pages Role ID")
        {
            Caption = 'All Limited Pages Permission Set ID';
        }
        modify("BASIC Role ID")
        {
            Caption = 'BASIC Permission Set ID';
        }
        modify("Default Restore Point FileName")
        {
            Caption = 'Default Restore Point File Name';
        }
        modify("Default Recording File Name")
        {
            Caption = 'Default Recording File Name';
        }
        modify("Default Role Detail File Name")
        {
            Caption = 'Default Permission Set Detail File Name';
        }
        modify("Extend Insert Permissions")
        {
            Caption = 'Extend Insert Permissions';
        }
        modify("Add Related Permissions")
        {
            Caption = 'Add Related Permissions';
        }
        modify("Role for Both Clients")
        {
            Caption = 'Permission Set for Both Clients';
        }
        modify("Object Range Filter")
        {
            Caption = 'Object Range Filter';
        }
        modify("Demo in CRONUS")
        {
            Caption = 'Demo in CRONUS';
        }
        modify("Source Code Analyzer Licensed")
        {
            Caption = 'Source Code Analyzer Licensed';
        }
        modify("Permission Recorder Licensed")
        {
            Caption = 'Permission Recorder Licensed';
        }
        modify("Include All Summary Perms.")
        {
            Caption = 'Include All Summary Permissions';
        }
        modify("TableData Read Perm. Default")
        {
            Caption = 'TableData Read Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("TableData Insert Perm. Default")
        {
            Caption = 'TableData Insert Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("TableData Modify Perm. Default")
        {
            Caption = 'TableData Modify Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("TableData Delete Perm. Default")
        {
            Caption = 'TableData Delete Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("TableData Execute Perm Default")
        {
            Caption = 'TableData Execute Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Object Read Perm. Default")
        {
            Caption = 'Object Read Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Object Insert Perm. Default")
        {
            Caption = 'Object Insert Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Object Modify Perm. Default")
        {
            Caption = 'Object Modify Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Object Delete Perm. Default")
        {
            Caption = 'Object Delete Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Object Execute Perm. Default")
        {
            Caption = 'Object Execute Perm. Default';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Use Indirect for FlowFields")
        {
            Caption = 'Use Indirect for FlowFields';
        }
        modify("Lines to Match in Compare")
        {
            Caption = 'Lines to Match in Compare';
        }
        modify("Lines to Include in Log")
        {
            Caption = 'Lines to Include in Log';
        }
        modify("Include Objs. in Restore Point")
        {
            Caption = 'Include Objects in Restore Point';
        }
        modify("Timer Update Interval")
        {
            Caption = 'Timer Update Interval';
        }
        modify("Add All Role Builder Perms.")
        {
            Caption = 'Add All Builder Permissions';
        }
        modify("Add All Recording Permissions")
        {
            Caption = 'Add All Recording Permissions';
        }
        modify("Limit All Tables")
        {
            Caption = 'Limit All Tables';
        }
        modify("Limit All Forms")
        {
            Caption = 'Limit All Forms';
        }
        modify("Limit All Reports")
        {
            Caption = 'Limit All Reports';
        }
        modify("Limit All Dataports")
        {
            Caption = 'Limit All Dataports';
        }
        modify("Limit All Codeunits")
        {
            Caption = 'Limit All Codeunits';
        }
        modify("Limit All XMLPorts")
        {
            Caption = 'Limit All XMLPorts';
        }
        modify("Limit All Pages")
        {
            Caption = 'Limit All Pages';
        }
        modify("SUPER (NAVIPANE) Role ID")
        {
            Caption = 'SUPER (NAVIPANE) Permission Set ID';
        }
        modify("Special 1 Role ID")
        {
            Caption = 'Special 1 Permission Set ID';
        }
        modify("Special 2 Role ID")
        {
            Caption = 'Special 2 Permission Set ID';
        }
        modify("Special 3 Role ID")
        {
            Caption = 'Special 3 Permission Set ID';
        }
        modify("Add History and Security Perm.")
        {
            Caption = 'Add History and Security Permissions';
        }
        modify("Extend Insert to Delete")
        {
            Caption = 'Extend Insert to Delete';
        }
        modify("Extend Insert on Limited Lic.")
        {
            Caption = 'Extend Insert on Limited Lic.';
        }
        modify("Publish Allowed")
        {
            Caption = 'Publish Allowed';
        }
        modify("ALL Role Exists")
        {
            Caption = 'ALL Permission Set Exists';
        }
        modify("SUPER Role Exists")
        {
            Caption = 'SUPER Permission Set Exists';
        }
        modify("SUPER (DATA) Role Exists")
        {
            Caption = 'SUPER (DATA) Permission Set Exists';
        }
        modify("BASIC Role Exists")
        {
            Caption = 'BASIC Permission Set Exists';
        }
        modify("SUPER (NAVIPANE) Role Exists")
        {
            Caption = 'SUPER (NAVIPANE) Permission Set Exists';
        }
        modify("Special 1 Role Exists")
        {
            Caption = 'Special 1 Permission Set Exists';
        }
        modify("Special 2 Role Exists")
        {
            Caption = 'Special 2 Permission Set Exists';
        }
        modify("Special 3 Role Exists")
        {
            Caption = 'Special 3 Permission Set Exists';
        }
        modify("Only Recording Allowed")
        {
            Caption = 'Only Recording Allowed';
        }
        modify("Use Limited License Permission")
        {
            Caption = 'Use Limited License Permission';
        }
        modify("Create Variables")
        {
            Caption = 'Create Variables';
        }
        modify("Allow 0 Permission")
        {
            Caption = 'Allow 0 Permission';
        }
        modify("Allow Blank Company")
        {
            Caption = 'Allow Blank Company';
        }
        modify("Maximum Lines to Search")
        {
            Caption = 'Maximum Lines to Search';
        }
        modify("Add Execute to FactBox on Page")
        {
            Caption = 'Add Execute to FactBox on Page';
        }
        modify("Publish Allowed Company Name")
        {
            Caption = 'Publish Allowed Company Name';
        }
        modify("Recording Company Identifier")
        {
            Caption = 'Recording Company Identifier';
        }
        modify("Keep Imported SQL Trace Data")
        {
            Caption = 'Keep Imported SQL Trace Data';
        }
        modify("Manual Update of Summary Perm.")
        {
            Caption = 'Manual Update of Summary Permissions';
        }
        modify("Query Level Security")
        {
            Caption = 'Query Level Security';
        }
        modify("All Free Queries Role ID")
        {
            Caption = 'All Free Queries Permission Set ID';
        }
        modify("All Limited Queries Role ID")
        {
            Caption = 'All Limited Queries Permission Set ID';
        }
        modify("Limit All Queries")
        {
            Caption = 'Limit All Queries';
        }
        modify("Update Security Setup")
        {
            Caption = 'Update Security Setup';
        }
        modify("Create No. Series")
        {
            Caption = 'Create No. Series';
        }
        modify("Create Profile")
        {
            Caption = 'Create Profile';
        }
        modify("Create Rest Point Live2EasySec")
        {
            Caption = 'Create Restore Point of Live -> Easy Security';
        }
        modify("Create Company Groups")
        {
            Caption = 'Create Company Groups';
        }
        modify("Update Logins")
        {
            Caption = 'Update Logins';
        }
        modify("Update Limited License Perms.")
        {
            Caption = 'Update Limited License Permissions';
        }
        modify("Get Relations from Source Code")
        {
            Caption = 'Get Relations from Source Code';
        }
        modify("Create Role Det from All Roles")
        {
            Caption = 'Create Permission Set Details from All Permission Sets';
        }
        modify("Test for <blank> records")
        {
            Caption = 'Test for <blank> records';
        }
        modify("Test for UnrelDatabaseAccCtrls")
        {
            Caption = 'Test for Unrelated Database Access Controls';
        }
        modify("Test for Unrel.WindowsAccCtrls")
        {
            Caption = 'Test for Unrelated User Access Controls';
        }
        modify("Test for Unrelated Role Perms")
        {
            Caption = 'Test for Unrelated Permissions';
        }
        modify("Test for Old Object Perms")
        {
            Caption = 'Test for Old Object Permissions';
        }
        modify("Setup Not Complete")
        {
            Caption = 'Setup Not Complete';
        }
        modify("Last Restore Point No.")
        {
            Caption = 'Last Restore Point No.';
        }
        modify("Last Recording No.")
        {
            Caption = 'Last Recording No.';
        }
        modify("No Parent Perm. in Restore Pnt")
        {
            Caption = 'No Parent Permissions in Restore Point';
        }
        modify("Create SQL Object Names")
        {
            Caption = 'Create SQL Object Names';
        }
        modify("No. of Restore Points to Keep")
        {
            Caption = 'No. of Restore Points to Keep';
        }
        modify("Optimized Publishing")
        {
            Caption = 'Optimized Publishing';
        }
        modify("Default Role Group File Name")
        {
            Caption = 'Default Permission Group File Name';
        }
        modify("Do Not Compress if SUPER")
        {
            Caption = 'Do Not Compress if SUPER';
        }
        modify("Use Complete User ID")
        {
            Caption = 'Use Complete User ID';
        }
        modify("Job Queue Code")
        {
            Caption = 'Job Queue Code';
        }
        modify("Data Role ID (Quick Security)")
        {
            Caption = 'Data Permission Set ID (Quick Security)';
        }
        modify("Data Read Role ID (Quick Sec.)")
        {
            Caption = 'Data Read Permission Set ID (Quick Security)';
        }
        modify("Data Super Role ID (Quick Sec)")
        {
            Caption = 'Data Super Permission Set ID (Quick Security)';
        }
        modify("Object Role ID (Quick Sec.)")
        {
            Caption = 'Object Permission Set ID (Quick Security)';
        }
        modify("Login Role ID (Quick Security)")
        {
            Caption = 'Login Permission Set ID (Quick Security)';
        }
        modify("All Free Objects Role ID")
        {
            Caption = 'All Free Objects Permission Set ID';
        }
        modify("Use User Name instead of SID")
        {
            Caption = 'Use User Name instead of User Security ID';
        }
        modify("Remove Specific Table Perm.")
        {
            Caption = 'Remove Specific Table Permissions';
        }
        modify("Direct Login Integration")
        {
            Caption = 'Direct Login Integration';
        }
        modify("Direct Role Integration")
        {
            Caption = 'Direct Permission Set Integration';
        }
        modify("Direct Int. No Restore Point")
        {
            Caption = 'Direct Int. No Restore Point';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("No Sec. Filter in Summary Perm")
        {
            Caption = 'No Security Filter in Summary Permissions';
        }
        modify("Summary Result Company Filter")
        {
            Caption = 'Summary Result Company Filter';
        }
        modify("Detailed Comments")
        {
            Caption = 'Detailed Comments';
        }
        modify("Always Add Missing from Fields")
        {
            Caption = 'Always Add Missing Relations from Fields';
        }
        modify("Always Add Miss. from Metadata")
        {
            Caption = 'Always Add Missing from Table Relations Metadata';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Updating All Free Permission Set\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Alle freie Zugriffsrechtsatz wird aktualisiert\;ENU=Updating All Free Permission Set\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Process #1################################################;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Prozess #1################################################;ENU=Process #1################################################;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Free Objects;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Freie Objekte;ENU=Free Objects;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Limited Objects;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Eingeschränkte Objekte;ENU=Limited Objects;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=Permission Set %1 is used as a All Permission Set and cannot be modified manually.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=Zugriffsrechtsatz %1 wird als Alle Zugriffsrechtsatz verwendet und kann nicht manuell verändert werden.;ENU=Permission Set %1 is used as a All Permission Set and cannot be modified manually.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Adding License Limited Objects\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Lizenzeingeschränkte Objekte werden hinzugefügt\;ENU=Adding License Limited Objects\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text016(Variable 1016)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text016 : ENU=%1 objects inserted %2 modified.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text016 : DEU=%1 Objekte wurden eingefügt und %2 wurden geändert.;ENU=%1 objects inserted %2 modified.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text017(Variable 1017)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text017 : ENU=Permission Set ID %1 is restricted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text017 : DEU=Zugriffsrechtsatz-ID %1 ist eingeschränkt.;ENU=Permission Set ID %1 is restricted.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text019(Variable 1019)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text019 : ENU=%1 0 permission found in other Permission Sets must be deleted manually.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text019 : DEU=%1 0 Zugriffsrechte wurden in anderen Zugriffsrechtsätze gefunden. Zugriffsrechte müssen manuell gelöscht werden.;ENU=%1 0 permission found in other Permission Sets must be deleted manually.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text020(Variable 1020)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text020 : ENU=%1 0 permission found in Builder Permissions.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text020 : DEU=%1 0 Zugriffsrechte wurden in Builder Zugriffsrechte gefunden.;ENU=%1 0 permission found in Builder Permissions.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text021(Variable 1021)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text021 : ENU=%1 0 permission found in Recording Permissions.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text021 : DEU=%1 0 Zugriffsrechte wurden in Aufzeichnungszugriffsrechten gefunden.;ENU=%1 0 permission found in Recording Permissions.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text022(Variable 1022)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text022 : ENU=%1 0 permission must be added manually in ALL and BASIC Permission Sets.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text022 : DEU=%1 0 Zugriffsrechte müssen manuell in den Zugriffsrechtsätzen ALL und BASIC gesetzt werden.;ENU=%1 0 permission must be added manually in ALL and BASIC Permission Sets.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text023(Variable 1023)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text023 : ENU=Easy Security must be purchased and is only fully functional in a non-CRONUS company.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text023 : DEU=Easy Security muss gekauft werden und ist nur in einem Nicht-CRONUS Mandanten voll funktionsfähig.;ENU=Easy Security must be purchased and is only fully functional in a non-CRONUS company.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text024(Variable 1024)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text024 : ENU=When using a CRONUS company some functions are limited.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text024 : DEU=Wenn Sie eine CRONUS Mandant verwenden, sind einige Funktionen eingeschränkt.;ENU=When using a CRONUS company some functions are limited.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text025(Variable 1025)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text025 : ENU=All Free Permission Set updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text025 : DEU=Alle freien Zugriffsrechtsatz aktualisieren.;ENU=All Free Permission Set updated.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text026(Variable 1026)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text026 : ENU=File %1 does not exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text026 : DEU=Datei %1 existiert nicht.;ENU=File %1 does not exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text027(Variable 1240520009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text027 : ENU=Process #1################################################\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text027 : DEU=Prozess #1################################################\;ENU=Process #1################################################\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text028(Variable 1240520008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text028 : ENU=Object  #2################################################;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text028 : DEU=Objekt  #2################################################;ENU=Object  #2################################################;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text029(Variable 1027)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text029 : ENU=Initialize Setup;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text029 : DEU=Einrichtung initialisieren;ENU=Initialize Setup;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=NAV Easy Security %1\%2 objects, %3 modified.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=NAV Easy Security %1\%2 Objekte, %3 geändert.;ENU=NAV Easy Security %1\%2 objects, %3 modified.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text030(Variable 1240520010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text030 : ENU=Live Permission Set %1 in %2 does not exist.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text030 : DEU=Live Zugriffsrechtsatz %1 in %2 existiert nicht.;ENU=Live Permission Set %1 in %2 does not exist.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text031(Variable 1028)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text031 : ENU=%1 is set in company %2. Only one company can be used for publish of permissions.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text031 : DEU=%1 wird in Mandant %2 eingesetzt. Es kann nur ein Mandant für die Veröffentlichung von Zugriffsrechten verwendet werden.;ENU=%1 is set in company %2. Only one company can be used for publish of permissions.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text032(Variable 1029)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text032 : ENU=%1 should contain a %2 to ensure unique file names.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text032 : DEU=%1 sollte ein %2 enthalten, damit eindeutige Dateinamen gewährleistet sind.;ENU=%1 should contain a %2 to ensure unique file names.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text033(Variable 1030)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text033 : ENU=License does not have permissions for this granule, Continue?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text033 : DEU="Lizenz hat keine Zugriffsrechte auf diese Granularität, möchten Sie fortfahren? ";ENU=License does not have permissions for this granule, Continue?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text034(Variable 1031)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text034 : ENU=Nothing changed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text034 : DEU=Es wurde nichts geändert.;ENU=Nothing changed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text035(Variable 1032)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text035 : ENU=%1 %2 exists without a parent.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text035 : DEU=%1 %2 existiert ohne Übergeordneten.;ENU=%1 %2 exists without a parent.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text036(Variable 1033)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text036 : ENU=These records will cause problems during publish of permissions. Delete the records?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text036 : DEU=Diese Datensätze werden während der Veröffentlichung der Zugriffsrechte Probleme verursachen. Möchten Sie diese Datensätze löschen?;ENU=These records will cause problems during publish of permissions. Delete the records?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text037(Variable 1034)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text037 : ENU=No unrelated %1 found.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text037 : DEU=Kein unverbundenes %1 gefunden.;ENU=No unrelated %1 found.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text038(Variable 1240520011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text038 : ENU=User %1 (User Security ID %2 and %3) is not unique when mapped in Easy Security. Please setup a %4 for this login.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text038 : DEU=Benutzer %1 (Benutzersichertheits-ID %2 und %3) sind nicht eindeutig wenn sie Easy Security zugeordnet sind. Bitte richten Sie ein %4 für diese Anmeldung ein.;ENU=User %1 (User Security ID %2 and %3) is not unique when mapped in Easy Security. Please setup a %4 for this login.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text039(Variable 1035)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text039 : ENU=Set Up completed in %1 seconds.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text039 : DEU="Einrichtung wurde in %1 Sekunden abgeschlossen. ";ENU=Set Up completed in %1 seconds.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text040(Variable 1240520013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text040 : ENU=%1 %2 exists without an object.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text040 : DEU=%1 %2 existiert ohne Objekt.;ENU=%1 %2 exists without an object.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text041(Variable 1240520012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text041 : ENU=No %1 found without an object.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text041 : DEU=Kein %1 ohne Objekt gefunden.;ENU=No %1 found without an object.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Initialize Complete Setup,Initialize Recording Only Setup;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=Komplette Einrichtung initialisieren,Einrichtung nur zur Aufzeichnung initialisieren;ENU=Initialize Complete Setup,Initialize Recording Only Setup;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text018(Variable 1018)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text018 : ENU=The <blank> %1 exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text018 : DEU=Der <leere> %1 existiert.;ENU=The <blank> %1 exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text042(Variable 1240520001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text042 : ENU="Start: ";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text042 : DEU="Start: ";ENU="Start: ";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text043(Variable 1240520002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text043 : ENU="Finish: ";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text043 : DEU="Ende: ";ENU="Finish: ";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text044(Variable 1036)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text044 : ENU=Set Up Easy Security;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text044 : DEU=Easy Security einrichten;ENU=Set Up Easy Security;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text045(Variable 1037)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text045 : ENU=Create Profile;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text045 : DEU=Profil erstellen;ENU=Create Profile;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text046(Variable 1038)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text046 : ENU=Create Restore Point of Live -> Easy Security;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text046 : DEU=Wiederherstellungspunkt von Live -> Easy Security;ENU=Create Restore Point of Live -> Easy Security;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text047(Variable 1039)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text047 : ENU=Create Company Groups;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text047 : DEU=Mandantengruppen erstellen;ENU=Create Company Groups;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text048(Variable 1040)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text048 : ENU=Update Logins;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text048 : DEU=Anmeldungen aktualisieren;ENU=Update Logins;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text049(Variable 1041)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text049 : ENU=Update Limited License Permissions;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text049 : DEU=Eingeschränkte Lizenzzugriffsrechte aktualisieren;ENU=Update Limited License Permissions;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text050(Variable 1042)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text050 : ENU=Get Relations from Source Code;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text050 : DEU=Relationen vom Quellcode holen;ENU=Get Relations from Source Code;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text051(Variable 1043)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text051 : ENU=Create Permission Set Details from All Permission Sets;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text051 : DEU=Zugriffsrechtsatzdetails aus allen Zugriffsrechtsätzen erstellen;ENU=Create Permission Set Details from All Permission Sets;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text052(Variable 1044)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text052 : ENU=Test for <blank> records;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text052 : DEU=Test für <leere> Datensätze;ENU=Test for <blank> records;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text053(Variable 1045)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text053 : ENU=Test for Unrelated Database Access Controls;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text053 : DEU=Test für nicht zugeordnete Datenbankzugriffssteuerungen;ENU=Test for Unrelated Database Access Controls;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text054(Variable 1046)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text054 : ENU=Test for Unrelated User Access Controls;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text054 : DEU=Test für Benutzer Zugriffssteuerungen ohne Beziehung;ENU=Test for Unrelated User Access Controls;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text056(Variable 1048)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text056 : ENU=Test for Old Object Permissions;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text056 : DEU=Test für alte Objektzugriffsrechte;ENU=Test for Old Object Permissions;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text057(Variable 1240520003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text057 : ENU=SQL Object Names;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text057 : DEU=SQL Objektnamen;ENU=SQL Object Names;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Set Up Easy Security;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Easy Security einrichten;ENU=Set Up Easy Security;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Updating Quick Security Permission Set\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Aktualisieren Quick Zugriffsrecht Zugriffsrechtsatz\;ENU=Updating Quick Security Permission Set\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text058(Variable 1049)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text058 : ENU=Quick Security (No Setup);
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text058 : DEU=Quick Sicherheit (Keine Einrichtung);ENU=Quick Security (No Setup);
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text059(Variable 1050)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text059 : ENU=Quick Security Permission Sets have been updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text059 : DEU=Quick Sicherheit Zugriffsrechtsätze wurden aktualisiert.;ENU=Quick Security Permission Sets have been updated.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text060(Variable 1051)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text060 : ENU=Quick Security Login;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text060 : DEU=Quick Sicherheit Anmeldung;ENU=Quick Security Login;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text061(Variable 1052)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text061 : ENU=Quick Security Login Permission Set has been updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text061 : DEU=Quick Sicherheit Anmeldungszugriffsrechtsatz wurde aktualisiert.;ENU=Quick Security Login Permission Set has been updated.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text062(Variable 1053)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text062 : ENU=Quick Security (Read-only);
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text062 : DEU=Quick Sicherheit (Schreibgeschützt);ENU=Quick Security (Read-only);
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text063(Variable 1054)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text063 : ENU=Quick Security (SUPER);
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text063 : DEU=Quick Sicherheit (SUPER);ENU=Quick Security (SUPER);
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text064(Variable 1055)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text064 : ENU=Quick Security (Objects);
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text064 : DEU=Quick Sicherheit (Objekte);ENU=Quick Security (Objects);
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text065(Variable 1056)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text065 : ENU="NAV Easy Security must be set up before opening this screen. ";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text065 : DEU="Vor Anzeigens dieses Bildschirmes muss NAV Easy Security zuerst eingerichtet werden. ";ENU="NAV Easy Security must be set up before opening this screen. ";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text066(Variable 1057)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text066 : ENU="If the database has already been set up the company with Published Allowed=Yes must be opened.";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text066 : DEU="Wenn die Datenbank bereits eingerichtet wurde, muss der Mandant mit Publizieren erlaubt =Ja geöffnet werden.";ENU="If the database has already been set up the company with Published Allowed=Yes must be opened.";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text067(Variable 1240520004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text067 : ENU=Existing %1 setup is not consistent.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text067 : DEU=Existierende %1 Einrichtung ist nicht konsistent.;ENU=Existing %1 setup is not consistent.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text068(Variable 1058)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text068 : ENU=Enable %1?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text068 : DEU=Aktivieren %1?;ENU=Enable %1?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text069(Variable 1059)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text069 : ENU="Set %1 = 20?";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text069 : DEU="%1 = 20 setzen?";ENU="Set %1 = 20?";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=Add Default Segregation of Duties Objects;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=Standard Aufgabentrennung Objekte hinzufügen;ENU=Add Default Segregation of Duties Objects;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Change Log Activated;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=Änderungsprotokoll aktiviert;ENU=Change Log Activated;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Inserted %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=%1 wurde eingefügt;ENU=Inserted %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=Modified %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 wurde geändert;ENU=Modified %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text015(Variable 1015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text015 : ENU=Deleted %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text015 : DEU=%1 wurde gelöscht;ENU=Deleted %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text101(Variable 1000)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text101 : ENU=%1 already exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text101 : DEU=%1 ist schon vorhanden.;ENU=%1 already exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text102(Variable 1047)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text102 : ENU=Uploading file.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text102 : DEU=Datei wird hochgeladen.;ENU=Uploading file.;
    //Variable type has not been exported.
}

