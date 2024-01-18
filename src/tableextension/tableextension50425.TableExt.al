tableextension 50425 HIStableextension50425 extends "ES Restore Point Company"
{
    Caption = 'Restore Point Company';
    fields
    {
        modify(Name)
        {
            Caption = 'Name';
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

