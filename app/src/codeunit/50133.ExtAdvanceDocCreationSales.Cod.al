codeunit 50133 HISExtAdvanceDocCreationSales
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSADVAdvanceDocCreationSales, OnAfterTransferAdvPlanToDocumentHeaderAfterModify, '', false, false)]
    local procedure CopyLinksOnAfterTransferAdvPlanToDocumentHeaderAfterModify(var DocumentHeader: Record "Sales Header"; AdvPlanLine: Record "KVSADVAdvance Planning Entry")
    var
        HISManagement: Codeunit HISManagement;
    begin
        HISManagement.CopyLinkfromAdvToSalesInvoice(AdvPlanLine, DocumentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSADVAdvanceDocCreationSales, OnAfterTransferAdvPlanToDocumentHeader, '', false, false)]
    local procedure SetEfficiencyPeriodOnAfterTransferAdvPlanToDocumentHeader(var DocumentHeader: Record "Sales Header"; AdvPlanLine: Record "KVSADVAdvance Planning Entry")
    begin
        DocumentHeader."KVSPSAEfficiency Period" := Format(AdvPlanLine."Date of Invoice");
        if AdvPlanLine."HISCustomer Reference No." <> '' then
            DocumentHeader."Your Reference" := AdvPlanLine."HISCustomer Reference No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSADVAdvanceDocCreationSales, OnAfterTransferAdvancePlanToDocumentLine, '', false, false)]
    local procedure TransferAddFieldsOnAfterTransferAdvancePlanToDocumentLine(var DocumentLine: Record "Sales Line"; AdvPlanLine: Record "KVSADVAdvance Planning Entry")
    begin
        DocumentLine."Description 2" := AdvPlanLine."Description 2";
        DocumentLine."HISCustomer Reference" := AdvPlanLine."HISCustomer Reference No.";
    end;
}