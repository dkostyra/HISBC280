tableextension 50414 HIStableextension50414 extends "ES Windows Login"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'User (ES)';
    Description = 'KVS TableCaption Unique';
    fields
    {
        modify(SID)
        {
            Caption = 'User Security ID';
        }
        modify(ID)
        {
            Caption = 'User Name';
        }
        modify("User Name")
        {
            Caption = 'Full Name';
        }
        modify(State)
        {
            Caption = 'State';
            OptionCaption = 'Enabled,Disabled';
        }
        modify("Expiry Date")
        {
            Caption = 'Expiry Date';
        }
        modify("Windows Security ID")
        {
            Caption = 'Windows Security ID';
        }
        modify("Change Password")
        {
            Caption = 'Change Password';
        }
        modify("License Type")
        {
            Caption = 'License Type';
            OptionCaption = 'Full User,Limited User,Device Only User,Windows Group,External User';
        }
        modify("User ID")
        {
            Caption = 'User ID';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify("Summary Permissions")
        {
            Caption = 'Summary Permissions';
        }
        modify("Full Name")
        {
            Caption = 'Full Name';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 records were updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 Datensätze wurden aktualisiert.;ENU=%1 records were updated.;
    //Variable type has not been exported.
}

