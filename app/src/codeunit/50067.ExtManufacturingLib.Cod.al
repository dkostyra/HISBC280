codeunit 50067 HISExtProductionBOMLine
{
    [EventSubscriber(ObjectType::table, database::"Production BOM Line", OnValidateNoOnAfterAssignItemFields, '', false, false)]
    local procedure FillCostAndWeightAfterTransferAddItemFieldsToProdBOM(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item)
    begin
        ProductionBOMLine.Validate("HISUnit Cost", Item."Unit Cost");
        ProductionBOMLine.Validate("HISNet Weight", Item."Net Weight");
        ProductionBOMLine.Validate("HISGross Weight", Item."Gross Weight");
    end;
}
