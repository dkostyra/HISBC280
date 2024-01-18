tableextension 50151 HIStableextension50151 extends "KVSPSAPosted Job Document Line"
{
    // #1..69
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         1049         Insert new field 50003 "Total Gross Weight" (Decimal)
    fields
    {
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total gross weight';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAPosted Job Document Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

