table 50001 "HISFA Posting Type Dimensions"
{
    Caption = 'FA Posting Type Dimensions';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(2; "Dimension Value Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));

            trigger OnValidate()
            begin
                if DimensionValue.Get("Dimension Code", "Dimension Value Code") then
                    Name := DimensionValue.Name;
            end;
        }
        field(3; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(5; "FA Posting Type"; Enum "Gen. Journal Line FA Posting Type")
        {
            Caption = 'Anlagenbuchungsart';
        }
        field(6; "FA Reclassification Entry"; Boolean)
        {
            Caption = 'FA Reclassification Entry';
        }
        field(7; "FA Disposal"; Boolean)
        {
            Caption = 'FA Disposal';
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Dimension Value Code")
        {
            Clustered = true;
        }
        key(Key2; "FA Posting Type", "FA Reclassification Entry", "FA Disposal") { }
    }

    var
        DimensionValue: Record "Dimension Value";

    internal procedure AssignFAPostingDim(FaPostingType: Enum "Gen. Journal Line FA Posting Type"; FaReclassEntry: Boolean; var ActualDimSetID: Integer)
    var
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        DimSetEntry: Record "Dimension Set Entry";
        FaPostingTypeDimension: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimSetEntry.SetRange("Dimension Set ID", ActualDimSetID);
        if DimSetEntry.FindSet() then
            repeat
                if TempDimensionSetEntry.Get(0, DimSetEntry."Dimension Code") then
                    TempDimensionSetEntry.Delete();
                TempDimensionSetEntry := DimSetEntry;
                TempDimensionSetEntry."Dimension Set ID" := 0;
                TempDimensionSetEntry.Insert();
            until DimSetEntry.Next() = 0;

        FaPostingTypeDimension.SetCurrentKey("FA Posting Type", "FA Reclassification Entry");
        FaPostingTypeDimension.SetRange("FA Posting Type", FaPostingType);
        FaPostingTypeDimension.SetRange("FA Reclassification Entry", FaReclassEntry);
        if FaPostingTypeDimension.FindFirst() then begin
            if TempDimensionSetEntry.Get(0, FaPostingTypeDimension."Dimension Code") then
                TempDimensionSetEntry.Delete();
            TempDimensionSetEntry.Init();
            TempDimensionSetEntry."Dimension Set ID" := 0;
            TempDimensionSetEntry.Validate("Dimension Code", FaPostingTypeDimension."Dimension Code");
            TempDimensionSetEntry.Validate("Dimension Value Code", FaPostingTypeDimension."Dimension Value Code");
            TempDimensionSetEntry.Insert();
            ActualDimSetID := DimensionManagement.GetDimensionSetID(TempDimensionSetEntry);
        end;
    end;
}
