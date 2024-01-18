codeunit 50066 "HISExt. Calculate Prod. Order"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS090  2020-06-16  DAKO    KVS1218      Validate Net Weight


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 99000773, 'OnTransferBOMProcessItemOnBeforeGetPlanningParameters', '', false, false)]
    local procedure ValidateWeightOnTransferBOMProcessItemOnBeforeGetPlanningParameters(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line")
    begin
        ProdOrderComponent.Validate(Weight, ProductionBOMLine."Net Weight");
    end;
}

