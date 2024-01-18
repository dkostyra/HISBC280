tableextension 50436 HIStableextension50436 extends "ES Login Access Control"
{
    Caption = 'Login Access Control';
    fields
    {
        modify("Login Type")
        {
            Caption = 'Login Type';
            OptionCaption = ' ,Database,Windows';
        }
        modify("Login User ID")
        {
            Caption = 'Login User ID';
        }
        modify("Role Type")
        {
            Caption = 'Permission Set Type';
            OptionCaption = 'Permission Set,Group';
        }
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify("User Name")
        {
            Caption = 'User Name';
        }
        modify("Company Group ID")
        {
            Caption = 'Company Group ID';
        }
        modify("Company Group Name")
        {
            Caption = 'Company Group Name';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("No Permissions")
        {
            Caption = 'No Permissions';
        }
        modify("Expiry Date")
        {
            Caption = 'Expiry Date';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Inserted %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 %3 %4 %5 %6 wurde eingefügt;ENU=Inserted %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Permission Set exists with no Company.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Zugriffsrechtsatz existiert ohne Mandant.;ENU=Permission Set exists with no Company.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Modified %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 %2 %3 %4 %5 %6 wurde geändert;ENU=Modified %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Deleted %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=%1 %2 %3 %4 %5 %6 wurde gelöscht;ENU=Deleted %1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=%1 must be filtered.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=%1 muss gefiltert werden.;ENU=%1 must be filtered.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Filter on %1 must be a simple filter.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Filter auf %1 muss ein einfacher Filter sein.;ENU=Filter on %1 must be a simple filter.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1240520010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=%1 Login Access Controls already exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=%1 Anmeldungszugriffssteuerungen existieren bereits.;ENU=%1 Login Access Controls already exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1240520011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=Create %1 new Login Access Controls? %2 already exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=%1 neue Anmeldungszugriffssteuerungen erstellen? %2 existieren bereits.;ENU=Create %1 new Login Access Controls? %2 already exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1240520012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Nothing has been copied.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Es wurde nichts kopiert.;ENU=Nothing has been copied.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1240520013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=%1 new Login Access Controls have been added, %2 already existed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=%1 Neue Anmeldungszugriffssteuerungen wurden hinzugefügt, %2 existierten bereits.;ENU=%1 new Login Access Controls have been added, %2 already existed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1240520015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Insert Permission for the "Blank" Company Group?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=Zugriffsrecht für die "leere" Mandantengruppe einfügen?;ENU=Insert Permission for the "Blank" Company Group?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1240520014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=%1 must be entered;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=%1 muss eingegeben werden;ENU=%1 must be entered;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=%1 records were updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=%1 Datensätze wurden aktualisiert.;ENU=%1 records were updated.;
    //Variable type has not been exported.
}

