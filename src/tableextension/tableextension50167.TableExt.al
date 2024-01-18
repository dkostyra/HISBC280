tableextension 50167 HIStableextension50167 extends "KVSPSAJob with Budget To-do"
{
    // #1..20
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob with Budget To-do"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

