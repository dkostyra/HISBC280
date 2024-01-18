tableextension 50445 HIStableextension50445 extends "ES Windows Group Member"
{
    Caption = 'Windows Group Member';
    fields
    {
        modify("Group GUID")
        {
            Caption = 'Group GUID';
        }
        modify("Member GUID")
        {
            Caption = 'Member GUID';
        }
        modify("Group ID")
        {
            Caption = 'Group ID';
        }
        modify("Member ID")
        {
            Caption = 'Member ID';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Group Exists as Windows Login")
        {
            Caption = 'Group Exists as User';
        }
        modify("Member Exists as Windows Login")
        {
            Caption = 'Member Exists as User';
        }
        modify("Group SID")
        {
            Caption = 'Group User Security ID';
        }
        modify("Member SID")
        {
            Caption = 'Member User Security ID';
        }
        modify("Group Login User ID")
        {
            Caption = 'Group Login User ID';
        }
        modify("Member Login User ID")
        {
            Caption = 'Member Login User ID';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 Windows Group Members inserted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 Windows-Gruppenmitglieder wurden eingefügt.;ENU=%1 Windows Group Members inserted.;
    //Variable type has not been exported.
}

