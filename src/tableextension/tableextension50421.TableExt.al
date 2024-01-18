tableextension 50421 HIStableextension50421 extends "ES Restore Point Windows Login"
{
    Caption = 'Restore Point User';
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
        modify(Name)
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
        modify("Authentication Email")
        {
            Caption = 'Authentication Email';
        }
        modify("Contact Email")
        {
            Caption = 'Contact Email';
        }
        modify("Exchange Identifier")
        {
            Caption = 'Exchange Identifier';
        }
        modify("Application ID")
        {
            Caption = 'Application ID';
        }
        modify("Version Code")
        {
            Caption = 'Version Code';
        }
        modify("Exists in Live")
        {
            Caption = 'Exists in Live';
        }
        modify("Exists in Easy Security")
        {
            Caption = 'Exists in Easy Security';
        }
        modify("Full Name")
        {
            Caption = 'Full Name';
        }
    }
}

