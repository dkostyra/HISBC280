codeunit 50127 "HISExt. Production BOM Line"
{
    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", 'OnAfterValidateEvent', 'Quantity per', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateQuantityPer(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", 'OnAfterValidateEvent', 'Unit Cost', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateUnitCost(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", 'OnAfterValidateEvent', 'Net Weight', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateNetWeight(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", 'OnAfterValidateEvent', 'Gross Weight', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateGrossWeight(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    local procedure CalcCostAmountAndTotalWeight(var ProductionBOMLineVar: Record "Production BOM Line")
    begin
        ProductionBOMLineVar."Cost Amount" := ProductionBOMLineVar."Unit Cost" * ProductionBOMLineVar."Quantity per";
        ProductionBOMLineVar."Total Weight" := ProductionBOMLineVar."Net Weight" * ProductionBOMLineVar."Quantity per";
        ProductionBOMLineVar."Total Gross Weight" := ProductionBOMLineVar."Gross Weight" * ProductionBOMLineVar."Quantity per";
    end;
}
