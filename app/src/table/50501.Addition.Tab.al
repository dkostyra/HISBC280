table 50501 HISAddition
{
    Caption = 'Addition';
    DataClassification = CustomerContent;
    DrillDownPageId = HISAdditions;
    LookupPageId = HISAdditions;

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(10; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(11; Level; Enum HISAdditionLevel)
        {
            Caption = 'Level';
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
        AdditionRate: Record HISAdditionRate;
        RecordInUseErr: Label '%1 %2 is been used in Setup and must not be deleted.';
    begin
        AdditionSetup.Get();
        if Code in
           [AdditionSetup.SalesOverheadAddition,
            AdditionSetup.AdministrOverheadAddition,
            AdditionSetup.RiskOverheadAddition,
            AdditionSetup.InterestOverheadAddition]
        then
            Error(RecordInUseErr, TableCaption, Code);

        AdditionRate.Reset();
        AdditionRate.SetRange(AdditionCode, Code);
        AdditionRate.DeleteAll(true);
    end;

    var
        AdditionSetup: Record HISAdditionSetup;

}
