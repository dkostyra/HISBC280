tableextension 50091 HIStableextension50091 extends "FA Ledger Entry"
{
    // #1..20
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     272          new field: 50000 FA Posting Type Dim. Value (Code20)
    fields
    {
        field(50000; "HISFA Posting Type Dim. Value"; Code[20])
        {
            Caption = 'FA Posting Type Dim. Value';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
}

