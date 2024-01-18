tableextension 50415 HIStableextension50415 extends "ES Windows Access Control"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'User Access Control (ES)';
    Description = 'KVS Table Caption Unique';
    fields
    {
        modify("Login SID")
        {
            Caption = 'User Security ID';
        }
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify("Login ID")
        {
            Caption = 'Login ID';
        }
        modify("Role Name")
        {
            Caption = 'Permission Set Name';
        }
        modify("User ID")
        {
            Caption = 'User ID';
        }
        modify("Windows Login Exists")
        {
            Caption = 'User Exists';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.
}

