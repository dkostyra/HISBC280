codeunit 50066 "HISExt. Calculate Prod. Order"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnTransferBOMProcessItemOnBeforeGetPlanningParameters', '', false, false)]
    local procedure ValidateWeightOnTransferBOMProcessItemOnBeforeGetPlanningParameters(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line")
    begin
        ProdOrderComponent.Validate(Weight, ProductionBOMLine."Net Weight");
    end;
}
