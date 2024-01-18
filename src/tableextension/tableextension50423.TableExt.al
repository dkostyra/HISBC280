tableextension 50423 HIStableextension50423 extends "ES Restore Point Role"
{
    Caption = 'Restore Point Permission Set';
    fields
    {
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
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

