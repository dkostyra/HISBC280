tableextension 50063 HIStableextension50063 extends "Time Sheet Line"
{
    // #1..58
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     215          Start Personal Planning (tempvision)
    //                         195          New Field 90000 "Job No. Filter" Code20
    //
    //
    // HIS.DAKO  2023-03-20  New Field "Expenses"
    fields
    {
        field(50000; HISExpenses; Boolean)
        {
            CalcFormula = exist("KVSPSAWork Package" where(Code = field("KVSPSAWork Package Code"),
                                                      "HISGen. Prod. Posting Group" = filter(<> '')));
            Caption = 'Expenses';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Time Sheet Line"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    local procedure _KVSF_()
    begin
    end;

    procedure StartPersPlanningT()
    var
        EmployeeTLoc: Record EmployeeTVX;
        EmployeePlanningTNETLoc: Page EmployeePlanningTVX;
    begin
        // START KVS001.stw
        EmployeeTLoc.SetRange("Employee No. - Resource", Rec."KVSPSAResource No.");
        if EmployeeTLoc.FindFirst() then begin
            EmployeePlanningTNETLoc.Def(EmployeeTLoc."No.", EmployeeTLoc."ID No.", EmployeeTLoc.Name, 0D, false);
            EmployeePlanningTNETLoc.Run();
        end;
        // STOP KVS001.stw
    end;
}
