tableextension 50064 HIStableextension50064 extends "Time Sheet Detail"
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
            DataClassification = ToBeClassified;
            TableRelation = "KVSPSAWork Package";

            trigger OnValidate()
            var
                WorkPackageLoc: Record "KVSPSAWork Package";
            begin
            end;
        }
        field(50001; HISExpenses; Boolean)
        {
            CalcFormula = Exist("KVSPSAWork Package" WHERE(Code = FIELD("HISWork Package Code"),
                                                      "HISGen. Prod. Posting Group" = FILTER(<> '')));
            Caption = 'Expenses';
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Time Sheet Detail"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

