codeunit 50075 "HISExt. Purch.-Quote to Order"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Quote to Order", 'OnCreatePurchHeaderOnBeforePurchOrderHeaderInsert', '', false, false)]
    local procedure x(var PurchOrderHeader: Record "Purchase Header")
    var
        JobPostingApprovalMgtLoc: Codeunit "HISJob Posting Approval Mgt.";
    begin
        // Check postings allowed
        if PurchOrderHeader."KVSPSAJob No." <> '' then
            JobPostingApprovalMgtLoc.IsJobPostingAllowed(PurchOrderHeader."KVSPSAJob No.", PurchOrderHeader."Posting Date");
    end;
}
