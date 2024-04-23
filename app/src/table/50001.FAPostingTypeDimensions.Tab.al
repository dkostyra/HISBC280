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
        field(3; Name; Text[30])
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
        key(Key2; "FA Posting Type", "FA Reclassification Entry", "FA Disposal")
        {
        }
    }

    var
        DimensionValue: Record "Dimension Value";

    internal procedure AssignFAPostingDim(FaPostingType: Enum "Gen. Journal Line FA Posting Type"; FaReclassEntry: Boolean; var ActualDimSetID: Integer)
    var
        DimSetEntry: Record "Dimension Set Entry";
        DimensionSetEntryTemp: Record "Dimension Set Entry" temporary;
        FaPostingTypeDimension: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimSetEntry.SetRange("Dimension Set ID", ActualDimSetID);
        if DimSetEntry.FindFirst() then
            repeat
                if DimensionSetEntryTemp.Get(0, DimSetEntry."Dimension Code") then
                    DimensionSetEntryTemp.Delete();
                DimensionSetEntryTemp := DimSetEntry;
                DimensionSetEntryTemp."Dimension Set ID" := 0;
                DimensionSetEntryTemp.Insert();
            until DimSetEntry.Next() = 0;

        FaPostingTypeDimension.SetCurrentKey("FA Posting Type", "FA Reclassification Entry");
        FaPostingTypeDimension.SetRange("FA Posting Type", FaPostingType);
        FaPostingTypeDimension.SetRange("FA Reclassification Entry", FaReclassEntry);
        if FaPostingTypeDimension.FindFirst() then begin
            if DimensionSetEntryTemp.Get(0, FaPostingTypeDimension."Dimension Code") then
                DimensionSetEntryTemp.Delete();
            DimensionSetEntryTemp.Init();
            DimensionSetEntryTemp."Dimension Set ID" := 0;
            DimensionSetEntryTemp.Validate("Dimension Code", FaPostingTypeDimension."Dimension Code");
            DimensionSetEntryTemp.Validate("Dimension Value Code", FaPostingTypeDimension."Dimension Value Code");
            DimensionSetEntryTemp.Insert();
            ActualDimSetID := DimensionManagement.GetDimensionSetID(DimensionSetEntryTemp);
        end;
    end;
}
