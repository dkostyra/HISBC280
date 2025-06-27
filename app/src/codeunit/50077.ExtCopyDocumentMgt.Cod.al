codeunit 50077 "HISExt. Copy Document Mgt."
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry, '', false, false)]
    local procedure ClearECMCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry(var ToPurchaseHeader: Record "Purchase Header"; FromDocType: Option; FromDocNo: Code[20])
    begin
        ToPurchaseHeader.HISBarcode := '';
        ToPurchaseHeader."HISArchived ECM" := false;
        ToPurchaseHeader.HISFinishEntry := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry, '', false, false)]
    local procedure CopyPurchDocUpdateHeaderOnBeforeUpdateCustLedgerEntry(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20])
    begin
        ToSalesHeader."HISFinish Entry" := false;
    end;
}
