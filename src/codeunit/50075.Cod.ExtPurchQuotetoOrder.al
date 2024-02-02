codeunit 50075 "HISExt. Purch.-Quote to Order"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     540          Check posting date approval after handle posting date


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 96, 'OnCreatePurchHeaderOnBeforePurchOrderHeaderInsert', '', false, false)]
    local procedure x(var PurchOrderHeader: Record "Purchase Header"; PurchQuoteHeader: Record "Purchase Header")
    var
        JobPostingApprovalMgtLoc: Codeunit "HISJob Posting Approval Mgt.";
    begin
        // Check postings allowed
        if PurchOrderHeader."KVSPSAJob No." <> '' then begin
            JobPostingApprovalMgtLoc.IsJobPostingAllowed(PurchOrderHeader."KVSPSAJob No.", PurchOrderHeader."Posting Date");
        end;
    end;
}

