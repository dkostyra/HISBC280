tableextension 50064 "HISTime Sheet Detail" extends "Time Sheet Detail"
{
    // #1..28
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(50000; "HISWork Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAWork Package";
        }
        field(50001; HISExpenses; Boolean)
        {
            CalcFormula = exist("KVSPSAWork Package" where(Code = field("HISWork Package Code"),
                                                      "HISGen. Prod. Posting Group" = filter(<> '')));
            Caption = 'Expenses';
            Editable = false;
            FieldClass = FlowField;
        }

    }
}
