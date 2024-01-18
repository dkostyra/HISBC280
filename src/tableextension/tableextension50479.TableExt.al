tableextension 50479 HIStableextension50479 extends "ES Security Code Buffer"
{
    Caption = 'Security Code Buffer';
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
        modify("Field Level Security")
        {
            Caption = 'Field Level Security';
        }
        modify("Field Level Security Code")
        {
            Caption = 'Field Level Security Code';
        }
        modify("Data Security Code")
        {
            Caption = 'Data Security Code';
        }
    }
}

