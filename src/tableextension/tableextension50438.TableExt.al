tableextension 50438 HIStableextension50438 extends "ES Company Group"
{
    Caption = 'Company Group';
    fields
    {
        modify("Group ID")
        {
            Caption = 'Group ID';
        }
        modify(Name)
        {
            Caption = 'Name';
        }
        modify("Login Access Controls")
        {
            Caption = 'Login Access Controls';
        }
        modify(Companies)
        {
            Caption = 'Companies';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=1 Company;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=1 Mandant;ENU=1 Company;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=%1 Companies;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 Mandanten;ENU=%1 Companies;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=, Incomplete list;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=,Unvollständige Liste;ENU=, Incomplete list;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Get New Companies;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Neue Mandanten holen;ENU=Get New Companies;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=%1 Company Groups have been created.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=%1 Mandantengruppen wurden erstellt.;ENU=%1 Company Groups have been created.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Inserted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 wurde eingefügt;ENU=Inserted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Modified %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=%1 %2 wurde geändert;ENU=Modified %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Deleted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=%1 %2 wurde gelöscht;ENU=Deleted %1 %2;
    //Variable type has not been exported.
}

