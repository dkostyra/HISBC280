codeunit 50038 HISArchiveDocument
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforeAutoArchivePurchDocument, '', false, false)]
    local procedure ArchivePurchaseInvoice(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: codeunit ArchiveManagement;
    begin
        if PurchaseHeader."Document Type" <> enum::"Purchase document type"::Invoice then
            exit;

        PurchasesPayablesSetup.Get();
        IF PurchasesPayablesSetup."HISArchiving Purchase Invoice" then
            ArchiveManagement.ArchPurchDocumentNoConfirm(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterPurchHeaderArchiveInsert, '', false, false)]
    local procedure SetInvoiceDeletionAfterArchivingInvoice(PurchaseHeader: Record "Purchase Header"; var PurchaseHeaderArchive: Record "Purchase Header Archive")
    begin
        IF PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Invoice THEN
            exit;

        IF PurchaseHeaderArchive."Last Posting No." = '' THEN
            PurchaseHeaderArchive."HISInvoice Deleted By" := Enum::HISInvoiceDeletion::Deletion
        ELSE
            PurchaseHeaderArchive."HISInvoice Deleted By" := Enum::HISInvoiceDeletion::Posting;
        PurchaseHeaderArchive.MODIFY;
    end;
}