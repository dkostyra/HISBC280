// TODO HIS Prüfen, ob diese Events wirklich benötigt werden, JobDeactivated, JobPostingAllowed
codeunit 50510 "HISJob Posting Approval Mgt."
{
    internal procedure IsJobDeactivated(JobNoPar: Code[20])
    var
        JobLoc: Record Job;
        UserSetup: Record "User Setup";
        C_JobIsDeactivatedMsg: Label 'For Job %1 a deactivation was already posted.';
    begin
        JobLoc.Get(JobNoPar);
        if not JobLoc."HISDeactivated with Cl Invoice" then
            exit;

        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" or UserSetup."HISEdit Job Sales Correction" then
            Message(C_JobIsDeactivatedMsg, JobNoPar);
    end;

    internal procedure IsJobPostingAllowed(JobNoPar: Code[20]; PostingDatePar: Date)
    var
        JobLoc: Record Job;
        UserSetup: Record "User Setup";
        C_NoPostingAllowedErr: Label 'For the job %1 no further postings after %2 are allowed.';
    begin
        // called in codeunit 86
        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" then
            exit;
        JobLoc.Get(JobNoPar);
        if (JobLoc."HISPostings Allowed Until" < PostingDatePar) and
           (JobLoc."HISPostings Allowed Until" <> 0D)
        then
            Error(C_NoPostingAllowedErr, JobNoPar, JobLoc."HISPostings Allowed Until");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Posting Date", false, false)]
    local procedure CheckJobDeactivatedOnValidatePostingDatePurchHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Posting Date" = 0D) or
           (Rec."KVSPSAJob No." = '')
        then
            exit;

        IsJobDeactivated(Rec."KVSPSAJob No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Posting Date", false, false)]
    local procedure CheckJobDeactivatedOnValidatePostingDateSalesHeader(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Posting Date" = 0D) or
           (Rec."KVSPSAJob No." = '')
        then
            exit;

        IsJobDeactivated(Rec."KVSPSAJob No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Arrival Date", false, false)]
    local procedure CheckPostingDateApprovalAfterValidateArrivalDateOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '') or
           (Rec."Arrival Date" = 0D)
        then
            exit;

        IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Departure Date", false, false)]
    local procedure CheckPostingDateApprovalAfterValidateDepatureDateOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '') or
           (Rec."Departure Date" = 0D)
        then
            exit;

        IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Job No./Customer", false, false)]
    local procedure CheckPostingDateApprovalAfterValidateJobNoOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '')
        then
            exit;

        if Rec."Departure Date" <> 0D then
            IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");
        if Rec."Arrival Date" <> 0D then
            IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Job No.", false, false)]
    local procedure CheckPostingDateApprovalOnValidateJobNoOnPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseHeaderLoc: Record "Purchase Header";
    begin
        if Rec.IsTemporary or
           (Rec."Job No." = '')
        then
            exit;
        PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
        IsJobPostingAllowed(Rec."Job No.", PurchaseHeaderLoc."Posting Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Posting Date", false, false)]
    local procedure CheckPostingDateApprovalOnValidatePostingDateOnPurchHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseLineLoc: Record "Purchase Line";
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."KVSPSAJob No." <> '' then
            IsJobPostingAllowed(Rec."KVSPSAJob No.", Rec."Posting Date")
        else begin
            PurchaseLineLoc.SetRange("Document Type", Rec."Document Type");
            PurchaseLineLoc.SetRange("Document No.", Rec."No.");
            PurchaseLineLoc.SetFilter("Job No.", '<>%1', '');
            if PurchaseLineLoc.FindSet(false) then
                repeat
                    IsJobPostingAllowed(PurchaseLineLoc."Job No.", Rec."Posting Date");
                until PurchaseLineLoc.Next() = 0;
        end;
    end;
}
