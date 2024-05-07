codeunit 50075 "HISExt. Purch.-Quote to Order"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Quote to Order (Yes/No)", OnBeforePurchQuoteToOrder, '', false, false)]
    local procedure CheckDummyVendor(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        CreateQuoteWithDummyVendorQst: Label 'This is a dummy vendor. Do you really want to convert the quote to an order nevertheless?';
    begin
        PurchasesPayablesSetup.Get();
        if PurchasesPayablesSetup."HISDummy Vendor No." = '' then
            exit;

        if not (PurchasesPayablesSetup."HISDummy Vendor No." in [PurchaseHeader."Buy-from Vendor No.", PurchaseHeader."Pay-to Vendor No."]) then
            exit;

        if not Confirm(CreateQuoteWithDummyVendorQst, false) then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Quote to Order", OnCreatePurchHeaderOnBeforePurchOrderHeaderInsert, '', false, false)]
    local procedure IsJobPostingAllowedCreatePurchHeaderOnBeforePurchOrderHeaderInsert(var PurchOrderHeader: Record "Purchase Header")
    var
        JobPostingApprovalMgtLoc: Codeunit "HISJob Posting Approval Mgt.";
    begin
        // Check postings allowed
        if PurchOrderHeader."KVSPSAJob No." <> '' then
            JobPostingApprovalMgtLoc.IsJobPostingAllowed(PurchOrderHeader."KVSPSAJob No.", PurchOrderHeader."Posting Date");
    end;
}
