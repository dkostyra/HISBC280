tableextension 50426 HIStableextension50426 extends "ES Restore Point Object"
{
    Caption = 'Restore Point Object';
    fields
    {
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify(ID)
        {
            Caption = 'ID';
        }
        modify(Name)
        {
            Caption = 'Name';
        }
        modify(Modified)
        {
            Caption = 'Modified';
        }
        modify(Compiled)
        {
            Caption = 'Compiled';
        }
        modify("BLOB Size")
        {
            Caption = 'BLOB Size';
        }
        modify("DBM Table No.")
        {
            Caption = 'DBM Table No.';
        }
        modify(Date)
        {
            Caption = 'Date';
        }
        modify(Time)
        {
            Caption = 'Time';
        }
        modify("Version List")
        {
            Caption = 'Version List';
        }
        modify(Caption)
        {
            Caption = 'Caption';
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

