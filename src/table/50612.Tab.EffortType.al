table 50612 "HISEffort Type"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     51           created
    //                         181          New Option Travel Cost
    //                                      New Field Print Amount Only
    //                         185          Delete-Check
    //                         517          New field Use Diff. in Rem Budget Boolean

    Caption = 'Effort Type';
    DrillDownPageID = "HISEffort Types";
    LookupPageID = "HISEffort Types";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(10; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(11; "Effort Source"; Option)
        {
            Caption = 'Effort Source';
            OptionCaption = ',Internal,External,Travel Costs';
            OptionMembers = ,Internal,External,"Travel Costs";

            trigger OnValidate()
            begin
                case "Effort Source" of
                    "Effort Source"::Internal:
                        begin
                            "Print Amount Only" := false;
                            "Use Diff. in Rem Budget" := false;
                        end;
                    "Effort Source"::External:
                        begin
                            "Print Amount Only" := true;
                        end;
                    "Effort Source"::"Travel Costs":
                        begin
                            "Use Diff. in Rem Budget" := false;
                        end;
                    else begin
                        FieldError("Effort Source");
                    end;
                end;
            end;
        }
        field(12; Sequence; Integer)
        {
            Caption = 'Sequence';
            MinValue = 0;
        }
        field(20; "Print Amount Only"; Boolean)
        {
            Caption = 'Print Amount Only';

            trigger OnValidate()
            begin
                if "Print Amount Only" then begin
                    if not ("Effort Source" in ["Effort Source"::External, "Effort Source"::"Travel Costs"]) then begin
                        FieldError("Effort Source");
                    end;
                end else begin
                    if not ("Effort Source" in ["Effort Source"::Internal, "Effort Source"::"Travel Costs"]) then begin
                        FieldError("Effort Source");
                    end;
                end;
            end;
        }
        field(21; "Use Diff. in Rem Budget"; Boolean)
        {
            Caption = 'Use Difference in Remaining Budget';

            trigger OnValidate()
            begin
                if "Use Diff. in Rem Budget" then begin
                    TestField("Effort Source", "Effort Source"::External);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Effort Source", Sequence)
        {
        }
    }

    trigger OnDelete()
    var
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        PSAJobBudgetLineTemplateLoc: Record "KVSPSA Job BudgetLine Template";
    begin
        PSAJobBudgetLineLoc.Reset;
        PSAJobBudgetLineLoc.SetRange("HISEffort Type Code", Code);
        if not PSAJobBudgetLineLoc.IsEmpty then begin
            Error(C_KVS_RecordUsedErr, TableCaption, Code);
        end;

        PSAJobBudgetLineTemplateLoc.Reset;
        PSAJobBudgetLineTemplateLoc.SetRange("HISEffort Type Code", Code);
        if not PSAJobBudgetLineTemplateLoc.IsEmpty then begin
            Error(C_KVS_RecordUsedErr, TableCaption, Code);
        end;
    end;

    var
        C_KVS_RecordUsedErr: Label '%1 %2 is used and must not be deleted.';
}

