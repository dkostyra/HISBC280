table 50505 "HISJob Loss Reason"
{
    Caption = 'Job Loss Reason';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISJob Loss Reasons";
    LookupPageId = "HISJob Loss Reasons";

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

    trigger OnDelete()
    var
        JobLoc: Record Job;
    begin
        JobLoc.Reset();
        JobLoc.SetRange("HISJob Loss Reason Code", Code);
        if not JobLoc.IsEmpty then
            Error(C_KVS_ReasonUsedErr, TableCaption, Code);
    end;

    var
        C_KVS_ReasonUsedErr: Label '%1 %2 is in use and must not be deleted.';
}
