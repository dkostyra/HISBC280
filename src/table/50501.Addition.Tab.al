table 50501 HISAddition
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     54, 156      created

    Caption = 'Addition';
    DataClassification = CustomerContent;
    DrillDownPageId = HISAdditions;
    LookupPageId = HISAdditions;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(10; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(11; Level; Option)
        {
            Caption = 'Level';
            OptionCaption = 'Level 1,Level 2';
            OptionMembers = "Level 1","Level 2";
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
        fieldgroup(DropDown; "Code", Description, Level)
        {
        }
    }

    trigger OnDelete()
    var
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        AdditionSetup.Get();
        if Code in
           [AdditionSetup."HISSales Overhead Addition",
            AdditionSetup."Administr. Overhead Addition",
            AdditionSetup."Risk Overhead Addition",
            AdditionSetup."Interest Overhead Addition"]
        then
            Error(C_KVS_RecordInUseErr, TableCaption, Code);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Addition Code", Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    var
        AdditionSetup: Record "HISAddition Setup";
        C_KVS_RecordInUseErr: Label '%1 %2 is been used in Setup and must not be deleted.';
}
