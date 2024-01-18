table 50505 "HISJob Loss Reason"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     153          Created

    Caption = 'Job Loss Reason';
    DrillDownPageID = "Job Loss Reasons";
    LookupPageID = "Job Loss Reasons";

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
    }

    trigger OnDelete()
    var
        JobLoc: Record Job;
    begin
        JobLoc.Reset;
        JobLoc.SetRange("Job Loss Reason Code", Code);
        if not JobLoc.IsEmpty then begin
            Error(C_KVS_ReasonUsedErr, TableCaption, Code);
        end;
    end;

    var
        C_KVS_ReasonUsedErr: Label '%1 %2 is in use and must not be deleted.';
}

