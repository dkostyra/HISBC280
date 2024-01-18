tableextension 50106 HIStableextension50106 extends "Return Receipt Line"
{
    // #1..118
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("Return Receipt Line"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

