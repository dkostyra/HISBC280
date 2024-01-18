tableextension 50422 HIStableextension50422 extends "ES Rest Point Windows Acc Ctrl"
{
    Caption = 'Restore Point User Access Control';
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
    }
}

