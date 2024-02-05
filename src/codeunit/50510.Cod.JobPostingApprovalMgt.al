codeunit 50510 "HISJob Posting Approval Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     540          Created
    //                         922          IsJobPostingAllowed: check User Setup
    //                         1055         new functions: IsJobDeactivated, CheckJobDeactivatedOnValidatePostingDatePurchHeader,
    //                                      CheckJobDeactivatedOnValidatePostingDateSalesHeader
    //                         1055/HF      Handle Empty JobNo.


    trigger OnRun()
    begin
    end;

    internal procedure IsJobPostingAllowed(JobNoPar: Code[20]; PostingDatePar: Date)
    var
        JobLoc: Record Job;
        C_NoPostingAllowedErr: Label 'For the job %1 no further postings after %2 are allowed.';
        UserSetup: Record "User Setup";
    begin
        // called in codeunit 86
        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" then begin
            exit;
        end;
        JobLoc.Get(JobNoPar);
        if (JobLoc."HISPostings Allowed Until" < PostingDatePar) and
           (JobLoc."HISPostings Allowed Until" <> 0D)
        then begin
            Error(C_NoPostingAllowedErr, JobNoPar, JobLoc."HISPostings Allowed Until");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnAfterValidateEvent', 'Posting Date', false, false)]
    local procedure CheckPostingDateApprovalOnValidatePostingDateOnPurchHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseLineLoc: Record "Purchase Line";
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        if Rec."KVSPSAJob No." <> '' then begin
            IsJobPostingAllowed(Rec."KVSPSAJob No.", Rec."Posting Date");
        end else begin
            PurchaseLineLoc.SetRange("Document Type", Rec."Document Type");
            PurchaseLineLoc.SetRange("Document No.", Rec."No.");
            PurchaseLineLoc.SetFilter("Job No.", '<>%1', '');
            if PurchaseLineLoc.FINDSET(FALSE) then begin
                repeat
                    IsJobPostingAllowed(PurchaseLineLoc."Job No.", Rec."Posting Date");
                until PurchaseLineLoc.Next = 0;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure CheckPostingDateApprovalOnValidateJobNoOnPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseHeaderLoc: Record "Purchase Header";
    begin
        if Rec.IsTemporary or
           (Rec."Job No." = '')
        then begin
            exit;
        end;
        PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
        IsJobPostingAllowed(Rec."Job No.", PurchaseHeaderLoc."Posting Date");
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Job No./Customer', false, false)]
    local procedure CheckPostingDateApprovalAfterValidateJobNoOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '')
        then begin
            exit;
        end;

        if Rec."Departure Date" <> 0D then begin
            IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");
        end;
        if Rec."Arrival Date" <> 0D then begin
            IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Arrival Date', false, false)]
    local procedure CheckPostingDateApprovalAfterValidateArrivalDateOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '') or
           (Rec."Arrival Date" = 0D)
        then begin
            exit;
        end;

        IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Departure Date', false, false)]
    local procedure CheckPostingDateApprovalAfterValidateDepatureDateOnTEPartAccLine(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Job No./Customer" = '') or
           (Rec."Departure Date" = 0D)
        then begin
            exit;
        end;

        IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");
    end;

    internal procedure IsJobDeactivated(JobNoPar: Code[20])
    var
        UserSetup: Record "User Setup";
        JobLoc: Record Job;
        C_JobIsDeactivatedMsg: Label 'For Job %1 a deactivation was already posted.';
    begin
        JobLoc.Get(JobNoPar);
        if not JobLoc."HISDeactivated with Cl Invoice" then begin
            exit;
        end;

        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" or UserSetup."HISEdit Job Sales Correction" then begin
            Message(C_JobIsDeactivatedMsg, JobNoPar);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnAfterValidateEvent', 'Posting Date', false, false)]
    local procedure CheckJobDeactivatedOnValidatePostingDatePurchHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Posting Date" = 0D) or
           (Rec."KVSPSAJob No." = '')
        then begin
            exit;
        end;

        IsJobDeactivated(Rec."KVSPSAJob No.");
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnAfterValidateEvent', 'Posting Date', false, false)]
    local procedure CheckJobDeactivatedOnValidatePostingDateSalesHeader(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or
           (Rec."Posting Date" = 0D) or
           (Rec."KVSPSAJob No." = '')
        then begin
            exit;
        end;

        IsJobDeactivated(Rec."KVSPSAJob No.");
    end;
}

