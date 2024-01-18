tableextension 50416 HIStableextension50416 extends "ES Role"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Permission Set (ES)';
    Description = 'KVS Tablecaption Unique';
    fields
    {
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify(Name)
        {
            Caption = 'Name';
        }
        modify("TableData Role Permissions")
        {
            Caption = 'TableData Permissions';
        }
        modify("Table Role Permissions")
        {
            Caption = 'Table Permissions';
        }
        modify("Report Role Permissions")
        {
            Caption = 'Report Permissions';
        }
        modify("Codeunit Role Permissions")
        {
            Caption = 'Codeunit Permissions';
        }
        modify("XMLPort Role Permissions")
        {
            Caption = 'XMLPort Permissions';
        }
        modify("MenuSuite Role Permissions")
        {
            Caption = 'MenuSuite Permissions';
        }
        modify("Page Role Permissions")
        {
            Caption = 'Page Permissions';
        }
        modify("System Role Permissions")
        {
            Caption = 'System Permissions';
        }
        modify("Role Permissions")
        {
            Caption = 'Permissions';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify("Login Access Controls")
        {
            Caption = 'Login Access Controls';
        }
        modify("Role Groups")
        {
            Caption = 'Permission Groups';
        }
        modify("Role Detail Exists")
        {
            Caption = 'Permission Set Detail Exists';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Role Builder Permissions")
        {
            Caption = 'Builder Permissions';
        }
        modify("Role Recordings")
        {
            Caption = 'Permission Set Recordings';
        }
        modify("No Permissions")
        {
            Caption = 'No Permissions';
        }
        modify("Remove ALL Permissions")
        {
            Caption = 'Remove ALL Permissions';
        }
        modify("Remove BASIC Permissions")
        {
            Caption = 'Remove BASIC Permissions';
        }
        modify("Summary Permissions")
        {
            Caption = 'Summary Permissions';
        }
        modify("Query Role Permissions")
        {
            Caption = 'Query Permissions';
        }
        modify("Parent Role ID")
        {
            Caption = 'Parent Permission Set ID';
        }
        modify("Not in Parent Role Permissions")
        {
            Caption = 'Not in Parent Permissions';
        }
        modify("Object Role Permissions")
        {
            Caption = 'Object Permissions';
        }
        modify("Summary Results")
        {
            Caption = 'Summary Results';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Only %1 existing permissions selected.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Nur %1 existierende Zugriffsrechte ausgewählt.;ENU=Only %1 existing permissions selected.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Add %1 permissions to Permission Set %2?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 Zugriffsrechte in Zugriffsrechtsatz %2 hinzufügen?;ENU=Add %1 permissions to Permission Set %2?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Nothing added.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=Es wurde nichts hinzugefügt.;ENU=Nothing added.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=%1 records added.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=%1 Datensätze wurden hinzugefügt.;ENU=%1 records added.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Nothing copied.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Es wurde nichts kopiert.;ENU=Nothing copied.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=%1 Permissions added and %2 modified. %3 already existed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=%1 Zugriffsrechte wurden hinzugefügt und %2 wurden geändert. %3 existierten bereits.;ENU=%1 Permissions added and %2 modified. %3 already existed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1240520011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Get New Object Information;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Neue Objektinformationen vom Live holen;ENU=Get New Object Information;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1240520012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Permission Set %1 is maintained with the Permission Set Builder.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Zugriffsrechtsatz %1 wird mit dem Zugriffsrechtsatz Builder gewartet.;ENU=Permission Set %1 is maintained with the Permission Set Builder.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=%1 updated in %2 %3.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=%1 wurde in %2 %3 aktualisiert.;ENU=%1 updated in %2 %3.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Update Permission Set?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Zugriffsrechtsatz aktualisieren?;ENU=Update Permission Set?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=%1 records were updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=%1 Datensätze wurden aktualisiert.;ENU=%1 records were updated.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Inserted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=%1 %2 wurde eingefügt;ENU=Inserted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Modified %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=%1 %2 wurde geändert;ENU=Modified %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=Deleted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 %2 wurde gelöscht;ENU=Deleted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text015(Variable 1013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text015 : ENU=Renamed %1 %2 to %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text015 : DEU=Umbennant %1 %2 in %3;ENU=Renamed %1 %2 to %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text016(Variable 1014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text016 : ENU=Updated in Live with Direct Integration.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text016 : DEU=Wurden im Live mit der direkten Integration aktualisiert.;ENU=Updated in Live with Direct Integration.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text017(Variable 1015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text017 : ENU=Get New Data from Live;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text017 : DEU=Neue Daten vom Live übernehmen;ENU=Get New Data from Live;
    //Variable type has not been exported.
}

