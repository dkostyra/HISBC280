table 50613 HISEffortRange
{
    Caption = 'Effort Range';
    DataClassification = CustomerContent;
    DrillDownPageId = HISEffortRanges;
    LookupPageId = HISEffortRanges;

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
        field(12; Sequence; Integer)
        {
            Caption = 'Sequence';
            MinValue = 0;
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
        fieldgroup(DropDown; "Code", Description, Sequence) { }
    }

    trigger OnDelete()
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
        RecordUsedErr: Label '%1 %2 is used and must not be deleted.';
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("HISEffort Range Code", Code);
        if not KVSPSAJobPSPLine.IsEmpty then
            Error(RecordUsedErr, TableCaption, Code);
    end;
}
