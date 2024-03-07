tableextension 50065 "HISTime Sheet Header Archive" extends "Time Sheet Header Archive"
{
    // #1..12
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(90000; "HISJob No. Filter2"; Code[20])
        {
            CalcFormula = lookup("Time Sheet Header Archive"."No." where("No." = field("No.")));
            Caption = 'Job No. Filter (ES)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
