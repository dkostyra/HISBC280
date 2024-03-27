tableextension 50058 HISProductionBOMHeader extends "Production BOM Header"
{
    fields
    {
        field(50000; HISTotalCostAmount; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Production BOM Line"."HISCost Amount" WHERE("Production BOM No." = FIELD("No.")));
            Caption = 'Total Cost Amount';
            Editable = false;
            AutoFormatType = 1;
        }
        field(50001; HISTotalWeight; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Production BOM Line"."HISTotal Gross Weight" WHERE("Production BOM No." = FIELD("No.")));
            Caption = 'Total Weight';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
    }

    internal procedure UpdateUnitPriceAndWeightInBOMLine()
    begin
        UpdateItemBOMLines(false, true);
    end;

    internal procedure UpdateDescriptionInBOMLine()
    begin
        UpdateItemBOMLines(true, false);
    end;

    local procedure UpdateItemBOMLines(UpdateDescription: Boolean; UpdateWeight: Boolean)
    var
        Item: Record Item;
        ProductionBOMLine: Record "Production BOM Line";
        VersionManagement: Codeunit VersionManagement;
        ActiveVersionCode: Code[20];
    begin
        if Rec.Status in [Enum::"BOM Status"::Certified, Enum::"BOM Status"::Closed] then
            Rec.TestField(Status, Enum::"BOM Status"::"Under Development");

        ActiveVersionCode := VersionManagement.GetBOMVersion(Rec."No.", WorkDate(), true);

        ProductionBOMLine.SetRange("Production BOM No.", Rec."No.");
        ProductionBOMLine.SetRange("Version Code", ActiveVersionCode);
        ProductionBOMLine.Setrange(Type, Enum::"Production BOM Line Type"::Item);
        ProductionBOMLine.SetFilter("No.", '<>%1', '');
        if not ProductionBOMLine.FindSet() then
            exit;

        repeat
            Item.Get(ProductionBOMLine."No.");
            if UpdateDescription then
                ProductionBOMLine.Description := Item.Description;

            if UpdateWeight then begin
                ProductionBOMLine.Validate("HISNet Weight", Item."Net Weight");
                ProductionBOMLine.Validate("HISUnit Cost", Item."Unit Cost");
                ProductionBOMLine.Validate("HISGross Weight", Item."Gross Weight");
            end;
            ProductionBOMLine.Modify();
        until ProductionBOMLine.Next() = 0;

        Rec.Calcfields(HISTotalCostAmount, HISTotalWeight);
    end;
}