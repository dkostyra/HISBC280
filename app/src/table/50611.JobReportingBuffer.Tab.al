table 50611 HISJobReportingBuffer
{
    Caption = 'Job Reporting Buffer';
    DataClassification = SystemMetadata;
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(10; "Effort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            TableRelation = HISEffortType;

            trigger OnValidate()
            var
                EffortType: Record HISEffortType;
            begin
                if Rec."Effort Type Code" <> '' then begin
                    EffortType.Get(Rec."Effort Type Code");
                    case EffortType."Effort Source" of
                        Enum::HISEffortSourceType::Internal:
                            Rec.Type := Enum::HISPerformanceType::InHouseEffort;
                        Enum::HISEffortSourceType::External:
                            Rec.Type := Enum::HISPerformanceType::ExternalEffort;
                        Enum::HISEffortSourceType::TravelCost:
                            Rec.Type := Enum::HISPerformanceType::TravelCost;
                        else
                            EffortType.TestField("Effort Source");
                    end;
                    Rec.Description := EffortType.Description;
                    Rec.Sequence := EffortType.Sequence;
                end;


            end;
        }
        field(11; "Effort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            TableRelation = HISEffortRange;

            trigger OnValidate()
            var
                EffortRange: Record HISEffortRange;
            begin
                if Rec."Effort Range Code" <> '' then begin
                    EffortRange.Get(Rec."Effort Range Code");
                    Rec.Type := Enum::HISPerformanceType::SectionOfPerformance;
                    Rec.Description := EffortRange.Description;
                    Rec.Sequence := EffortRange.Sequence;
                end;
            end;
        }
        field(15; Type; Enum HISPerformanceType)
        {
            Caption = 'Type';
            Editable = false;
        }
        field(16; Description; Text[50])
        {
            Caption = 'Description';
            Editable = false;
        }
        field(17; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
        field(20; "Plan Qty."; Decimal)
        {
            Caption = 'Plan Qty.';
            DecimalPlaces = 0 : 2;
        }
        field(21; "Plan Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Plan Unit Cost (LCY)';
        }
        field(22; "Plan Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Plan Total Cost (LCY)';
        }
        field(30; "Actual Qty."; Decimal)
        {
            Caption = 'Actual Qty.';
            DecimalPlaces = 0 : 2;
        }
        field(31; "Actual Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Actual Unit Cost (LCY)';
        }
        field(32; "Actual Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Actual Total Cost (LCY)';
        }
        field(40; "Forecast Qty."; Decimal)
        {
            Caption = 'Forecast Qty.';
            DecimalPlaces = 0 : 2;
        }
        field(41; "Forecast Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Forecast Unit Cost (LCY)';
        }
        field(42; "Forecast Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Forecast Total Cost (LCY)';
        }
        field(50; "Difference (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Difference (LCY)';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; Type, Sequence) { }
    }
}
