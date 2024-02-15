codeunit 50067 "HISExt. Manufacturing Lib"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     917          Transfer "Unit Cost","Net Weight" from Item to Production BOM
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS083  2020-05-14  DAKO    KVS917       Transfer "Gross Weight" from Item to Production BOM


    trigger OnRun()
    begin
    end;
    // ToDo : Missing Event OnAfterTransferAddItemFieldsToProdBOM

    // [EventSubscriber(ObjectType::Codeunit, 5048765, 'OnAfterTransferAddItemFieldsToProdBOM', '', false, false)]
    // local procedure FillCostAndWeightAfterTransferAddItemFieldsToProdBOM(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item)
    // begin
    //     ProductionBOMLine.Validate("Unit Cost", Item."Unit Cost");
    //     ProductionBOMLine.Validate("Net Weight", Item."Net Weight");
    //     ProductionBOMLine.Validate("Gross Weight", Item."Gross Weight");
    // end;
}

