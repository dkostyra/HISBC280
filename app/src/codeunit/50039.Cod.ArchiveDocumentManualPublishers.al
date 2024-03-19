codeunit 50039 HISArchiveDocumentManualSubcr
{
    EventSubscriberInstance = Manual;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnBeforeArchivePurchDocument, '', false, false)]
    local procedure SkipConfirmation(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        ArchiveManagement: codeunit ArchiveManagement;
    begin
        IsHandled := true;
        ArchiveManagement.StorePurchDocument(PurchaseHeader, false);
    end;

    // TODO NEW KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAArchiveManagement, KVSKBAOnBeforePurchHeaderArchiveInsert, '', false, false)]
    local procedure SkipStructureCheck(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

}