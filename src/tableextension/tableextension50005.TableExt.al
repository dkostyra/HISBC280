tableextension 50005 HIStableextension50005 extends "G/L Entry"
{
    // #1..44
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-03  stw     272          New Field 50000 FA Posting Type Dim. Value Code20
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(50000; "HISFA Posting Type Dim. Value"; Code[20])
        {
            Caption = 'FA Posting Type Dim. Value';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("G/L Entry"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw (for EasySec)';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

