tableextension 50478 HIStableextension50478 extends "ES Security Buffer"
{
    Caption = 'Security Buffer';
    fields
    {
        modify("Source Table ID")
        {
            Caption = 'Source Table ID';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify(Type)
        {
            Caption = 'Type';
        }
        modify(ID)
        {
            Caption = 'ID';
        }
        modify("Object")
        {
            Caption = 'Object';
        }
        modify(Visible)
        {
            Caption = 'Visible';
        }
        modify(Editable)
        {
            Caption = 'Editable';
        }
    }
}

