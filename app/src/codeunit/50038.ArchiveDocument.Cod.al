codeunit 50038 HISArchiveDocument
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforeAutoArchivePurchDocument, '', false, false)]
    local procedure ArchivePurchaseInvoice(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
    begin
        if PurchaseHeader."Document Type" <> Enum::"Purchase Document Type"::Invoice then
            exit;

        PurchasesPayablesSetup.Get();
        if PurchasesPayablesSetup."HISArchiving Purchase Invoice" then
            ArchiveManagement.ArchPurchDocumentNoConfirm(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnAfterPurchHeaderArchiveInsert, '', false, false)]
    local procedure SetInvoiceDeletionAfterArchivingInvoice(PurchaseHeader: Record "Purchase Header"; var PurchaseHeaderArchive: Record "Purchase Header Archive")
    begin
        if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Invoice then
            exit;

        if PurchaseHeaderArchive."Last Posting No." = '' then
            PurchaseHeaderArchive."HISInvoice Deleted By" := Enum::HISInvoiceDeletion::Deletion
        else
            PurchaseHeaderArchive."HISInvoice Deleted By" := Enum::HISInvoiceDeletion::Posting;
        PurchaseHeaderArchive.Modify();
    end;
}