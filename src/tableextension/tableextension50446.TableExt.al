tableextension 50446 HIStableextension50446 extends "ES Windows Object"
{
    Caption = 'Windows Object';
    fields
    {
        modify(GUID)
        {
            Caption = 'GUID';
        }
        modify(ID)
        {
            Caption = 'ID';
        }
        modify(Name)
        {
            Caption = 'Name';
        }
        modify(Type)
        {
            Caption = 'Type';
        }
        modify(SID)
        {
            Caption = 'User Security ID';
        }
        modify("Distinguished Name")
        {
            Caption = 'Distinguished Name';
        }
    }
}

