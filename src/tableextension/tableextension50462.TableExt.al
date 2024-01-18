tableextension 50462 HIStableextension50462 extends "ES Role Recording"
{
    Caption = 'Permission Set Recording';
    fields
    {
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify("Recording Code")
        {
            Caption = 'Recording Code';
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
        modify("Recording Description")
        {
            Caption = 'Recording Description';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Role Name")
        {
            Caption = 'Permission Set Name';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Inserted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 wurde eingefügt;ENU=Inserted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Modified %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 %2 wurde geändert;ENU=Modified %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Deleted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 %2 wurde gelöscht;ENU=Deleted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.
}

