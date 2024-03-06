tableextension 50062 "HISTime Sheet Header" extends "Time Sheet Header"
{
    // #1..12
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     189          New Field 50000 - "Resource Name"
    //                         215          Start Personal Planning (tempvision)
    //                         195          New Field 90000 "Job No. Filter2" Code20
    //                         Tel. AH      Allow Creating of Time Sheets for External Users without access.
    fields
    {
        //Unsupported feature: Property Modification (CalcFormula) on "Quantity(Field 20)".

        //Unsupported feature: Code Modification on ""Resource No."(Field 5).OnValidate".

        //trigger "(Field 5)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ResourcesSetup.Get;
        if "Resource No." <> '' then begin
          Resource.Get("Resource No.");
        #4..13
          end;
          UserSetupLoc.Reset;
          UserSetupLoc.SetRange("Resource No.","Resource No.");
          if not UserSetupLoc.FindFirst then
            Error(C_PSA001,"Resource No.");
          "Owner User ID" := UserSetupLoc."User ID";
          "Approver User ID" := Resource."Time Sheet Approver User ID";
          // Stop psa01.dde
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
          // START KVS001.stw
          // IF NOT UserSetupLoc.FINDFIRST THEN
          //  ERROR(C_PSA001,"Resource No.");
          if not UserSetupLoc.FindFirst then begin
            "Owner User ID" := UserId;
          end else
          // STOP KVS001.stw
            "Owner User ID" := UserSetupLoc."User ID";
        #20..22
        */
        //end;
        // field(50000; "HISResource Name"; Text[100])
        // {
        //     CalcFormula = Lookup (Resource.Name WHERE ("No." = FIELD ("Resource No.")));
        //     Caption = 'Resource Name';
        //     Description = 'KVS001.stw';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(50001; "HISExpense Amount"; Decimal)
        {
            CalcFormula = sum("Time Sheet Detail".Quantity where("Time Sheet No." = field("No."),
                                                                  Status = field("Status Filter"),
                                                                  "Job No." = field("Job No. Filter"),
                                                                  "Job Task No." = field("Job Task No. Filter"),
                                                                  Date = field("Date Filter"),
                                                                  Posted = field("Posted Filter"),
                                                                  Type = field("Type Filter"),
                                                                  HISExpenses = const(true)));
            Caption = 'Expense Amount';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter2"; Code[20])
        {
            CalcFormula = lookup("Time Sheet Header"."No." where("No." = field("No.")));
            Caption = 'Job No. Filter (ES)';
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
        EmployeeTLoc.SetRange("Employee No. - Resource", Rec."Resource No.");
        if EmployeeTLoc.FindFirst() then begin
            EmployeePlanningTNETLoc.Def(EmployeeTLoc."No.", EmployeeTLoc."ID No.", EmployeeTLoc.Name, 0D, false);
            EmployeePlanningTNETLoc.Run();
        end;
        // STOP KVS001.stw
    end;
}
