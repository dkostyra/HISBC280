tableextension 50125 HIStableextension50125 extends KVSPSAJobTimeLedgerEntry
{
    // #1..129
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup(KVSPSAJobTimeLedgerEntry."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
