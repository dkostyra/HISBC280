table 50613 "HISEffort Range"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     51,185       created

    Caption = 'Effort Range';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEffort Ranges";
    LookupPageId = "HISEffort Ranges";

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
        fieldgroup(DropDown; "Code", Description, Sequence)
        {
        }
    }

    trigger OnDelete()
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange("HISEffort Range Code", Code);
        if not PSAJobPSPLineLoc.IsEmpty then
            Error(C_KVS_RecordUsedErr, TableCaption, Code);
    end;

    var
        C_KVS_RecordUsedErr: Label '%1 %2 is used and must not be deleted.';
}
