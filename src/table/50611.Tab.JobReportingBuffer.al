table 50611 "HISJob Reporting Buffer"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     51, 181, 517 created

    Caption = 'Job Reporting Buffer';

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
            TableRelation = "HISEffort Type";

            trigger OnValidate()
            var
                EffortTypeLoc: Record "HISEffort Type";
            begin
                if "Effort Type Code" <> '' then begin
                    EffortTypeLoc.Get("Effort Type Code");
                    case EffortTypeLoc."Effort Source" of
                        EffortTypeLoc."Effort Source"::Internal:
                            Type := Type::"In House Effort";
                        EffortTypeLoc."Effort Source"::External:
                            Type := Type::"External Effort";
                        // START KVS001.stw
                        EffortTypeLoc."Effort Source"::"Travel Costs":
                            Type := Type::"Travel Costs";
                        // STOP KVS001.stw
                        else
                            EffortTypeLoc.TestField("Effort Source");
                    end;
                    Description := EffortTypeLoc.Description;
                    Sequence := EffortTypeLoc.Sequence;
                end;
            end;
        }
        field(11; "Effort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            TableRelation = "HISEffort Range";

            trigger OnValidate()
            var
                EffortRangeLoc: Record "HISEffort Range";
            begin
                if "Effort Range Code" <> '' then begin
                    EffortRangeLoc.Get("Effort Range Code");
                    Type := Type::"Section Of Performance";
                    Description := EffortRangeLoc.Description;
                    Sequence := EffortRangeLoc.Sequence;
                end;
            end;
        }
        field(15; Type; Option)
        {
            Caption = 'Type';
            Editable = false;
            OptionCaption = 'Section Of Performance,In House Effort,External Effort,Travel Costs';
            OptionMembers = "Section Of Performance","In House Effort","External Effort","Travel Costs";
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
        key(Key2; Type, Sequence)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if not IsTemporary then begin
            Error(C_KVS_MustBeusedTemporary);
        end;
    end;

    var
        C_KVS_MustBeusedTemporary: Label 'Buffer Table must be used temporary.';
}

