table 50612 HISEffortType
{
    Caption = 'Effort Type';
    DataClassification = CustomerContent;
    DrillDownPageId = HISEffortTypes;
    LookupPageId = HISEffortTypes;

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
        field(11; EffortSource; Enum HISEffortSourceType)
        {
            Caption = 'Effort Source';

            trigger OnValidate()
            begin
                case Rec.EffortSource of
                    Enum::HISEffortSourceType::Internal:
                        begin
                            Rec."Print Amount Only" := false;
                            Rec."Use Diff. in Rem Budget" := false;
                        end;
                    Enum::HISEffortSourceType::External:

                        Rec."Print Amount Only" := true;
                    Enum::HISEffortSourceType::TravelCost:

                        Rec."Use Diff. in Rem Budget" := false;
                    else
                        Rec.FieldError(EffortSource);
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
                if Rec."Print Amount Only" then begin
                    if not (Rec.EffortSource in [Enum::HISEffortSourceType::External, Enum::HISEffortSourceType::TravelCost]) then
                        Rec.FieldError(EffortSource);
                end else
                    if not (Rec.EffortSource in [Enum::HISEffortSourceType::Internal, Enum::HISEffortSourceType::TravelCost]) then
                        Rec.FieldError(EffortSource);
            end;
        }
        field(21; "Use Diff. in Rem Budget"; Boolean)
        {
            Caption = 'Use Difference in Remaining Budget';

            trigger OnValidate()
            begin
                if Rec."Use Diff. in Rem Budget" then
                    Rec.TestField(EffortSource, Enum::HISEffortSourceType::External);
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
        fieldgroup(DropDown; "Code", Description, EffortSource, Sequence) { }
    }

    trigger OnDelete()
    var
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        KVSPSAJobBudgetLineTemplate: Record "KVSPSA Job BudgetLine Template";
        RecordUsedErr: Label '%1 %2 is used and must not be deleted.';
    begin
        KVSPSAJobBudgetLine.Reset();
        KVSPSAJobBudgetLine.SetRange(HISEffortTypeCode, Rec.Code);
        if not KVSPSAJobBudgetLine.IsEmpty then
            Error(RecordUsedErr, TableCaption, Code);

        KVSPSAJobBudgetLineTemplate.Reset();
        KVSPSAJobBudgetLineTemplate.SetRange(HISEffortTypeCode, Rec.Code);
        if not KVSPSAJobBudgetLineTemplate.IsEmpty then
            Error(RecordUsedErr, TableCaption, Code);
    end;
}
