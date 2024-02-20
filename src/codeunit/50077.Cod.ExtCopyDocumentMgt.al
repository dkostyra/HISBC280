codeunit 50077 "HISExt. Copy Document Mgt."
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry', '', false, false)]
    local procedure ClearECMCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry(var ToPurchaseHeader: Record "Purchase Header"; FromDocType: Option; FromDocNo: Code[20])
    begin
        // START ECM001.stw
        ToPurchaseHeader.HISBarcode := '';
        ToPurchaseHeader."HISArchived ECM" := false;
        // STOP ECM001.stw
    end;
}
