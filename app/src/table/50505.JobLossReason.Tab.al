table 50505 HISJobLossReason
{
    Caption = 'Job Loss Reason';
    DataClassification = CustomerContent;
    DrillDownPageId = HISJobLossReasons;
    LookupPageId = HISJobLossReasons;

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
        Job: Record Job;
        ReasonUsedErr: Label '%1 %2 is in use and must not be deleted.';
    begin
        Job.Reset();
        Job.SetRange("HISJob Loss Reason Code", Code);
        if not Job.IsEmpty then
            Error(ReasonUsedErr, TableCaption, Code);
    end;
}
