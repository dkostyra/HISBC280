tableextension 50419 HIStableextension50419 extends "ES Object"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Object (ES)';
    Description = 'KVS Tablecaption Unique';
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
    }
}

