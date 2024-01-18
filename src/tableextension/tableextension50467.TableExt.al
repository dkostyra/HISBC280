tableextension 50467 HIStableextension50467 extends "ES Table Permission Buffer"
{
    Caption = 'Table Permission Buffer';
    fields
    {
        modify("Session ID")
        {
            Caption = 'Session ID';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'Table Data,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Object Name")
        {
            Caption = 'Object Name';
        }
        modify("Read Permission")
        {
            Caption = 'Read Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Insert Permission")
        {
            Caption = 'Insert Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Modify Permission")
        {
            Caption = 'Modify Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Delete Permission")
        {
            Caption = 'Delete Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Execute Permission")
        {
            Caption = 'Execute Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
    }
}

