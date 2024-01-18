codeunit 50127 "HISExt. Production BOM Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     917          Insert fields
    //                                       50000 "Unit Cost" (Decimal)
    //                                       50001 "Cost Amount" (Decimal)
    //                                       50002 "Net Weight" (Decimal)
    //                                       50003 "Total Weight" (Decimal)
    //                         KVS917       New Fields "Gross Weight", "Total Gross Weight"


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 99000772, 'OnAfterValidateEvent', 'Quantity per', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateQuantityPer(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 99000772, 'OnAfterValidateEvent', 'Unit Cost', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateUnitCost(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 99000772, 'OnAfterValidateEvent', 'Net Weight', false, false)]
    local procedure CalcCostAmountAndTotalAfterValidateNetWeight(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    begin
        CalcCostAmountAndTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 99000772, 'OnAfterValidateEvent', 'Gross Weight', false, false)]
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

