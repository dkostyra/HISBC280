codeunit 50801 "Outline Agreement Accrual Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     39           created
    //                         75           Funktion zur Automatischen Berechnung der Rückstlelung nach Änderung einer PSPZeile
    //                         153          Extend Job Status with "Lost"
    //                         535          Confirm instead Error on close job with existing Accruals


    trigger OnRun()
    begin
    end;

    var
        OutlineAgreementSetup: Record "Outline Agreement Setup";
        Job: Record Job;
        OutlineAgreement: Record "Outline Agreement";
        JobJournalTemplate: Record "Job Journal Template";
        JobJournalBatch: Record "Job Journal Batch";
        PSAJobPSPLine: Record "PSA Job PSP Line";
        C_KVS_NoAccrualWorkPackageFoundErr: Label 'In Job %1 no active PSP line has been found, which could be used for accrual postings. The used filter was %2.';
        NoSeriesMgt: Codeunit NoSeriesManagement;
        C_KVS_DeAccrualBeforeCompletingQst: Label 'For Job %1 accrual postings (%2) exist. Do you want to complete the job nonetheless?';
        C_KVS_JnlLineExistsErr: Label 'There is already a line with the accrual work package code for job %1 in the job journal. Please delete or post this line first.';
        C_KVS_OnlyAccrualsErr: Label 'You are only allowed to post on Work package %1 with g/l Account %2.';
        C_KVS_TransactionStoppedErr: Label 'Process cancelled.';

    [Scope('Internal')]
    procedure InsertAccrualForJob(JobNoPar: Code[20]): Boolean
    var
        ExistingAccrualsLoc: Decimal;
        InvoicedAmountLoc: Decimal;
        AmtToAccrualLoc: Decimal;
    begin
        if JobNoPar = '' then begin
            exit(false);
        end;

        GetAndCheckOutlineAgreementSetup;

        Job.Get(JobNoPar);
        if Job."Outline Agreement No." = '' then begin
            exit(false);
        end;

        OutlineAgreement.Get(Job."Outline Agreement No.");

        ExistingAccrualsLoc := CalcExistingAccruals;
        InvoicedAmountLoc := CalcExistingSalesAmt;
        AmtToAccrualLoc := Round(InvoicedAmountLoc * OutlineAgreement."Max. Bonus %" / 100);
        if AmtToAccrualLoc = ExistingAccrualsLoc then begin
            exit(false);
        end;

        GetFirstActiveAccrualWorkPackageLine;

        CreateJobJnlLine(AmtToAccrualLoc - ExistingAccrualsLoc);
        exit(true);
    end;

    [Scope('Internal')]
    procedure DeAccrualForJob(JobNoPar: Code[20]): Boolean
    var
        ExistingAccrualsLoc: Decimal;
    begin
        if JobNoPar = '' then begin
            exit(false);
        end;

        GetAndCheckOutlineAgreementSetup;

        Job.Get(JobNoPar);

        ExistingAccrualsLoc := CalcExistingAccruals;
        if ExistingAccrualsLoc = 0 then begin
            exit(false);
        end;

        GetFirstActiveAccrualWorkPackageLine;

        CreateJobJnlLine(-ExistingAccrualsLoc);
        exit(true);
    end;

    local procedure GetAndCheckOutlineAgreementSetup()
    begin
        OutlineAgreementSetup.Get;
        OutlineAgreementSetup.TestField("Bonus Accrual G/L Account No.");
        OutlineAgreementSetup.TestField("Work Package Accruals");
        OutlineAgreementSetup.TestField("Job Journal Template Name");
        OutlineAgreementSetup.TestField("Job Journal Batch Name");
        JobJournalTemplate.Get(OutlineAgreementSetup."Job Journal Template Name");
        JobJournalBatch.Get(OutlineAgreementSetup."Job Journal Template Name", OutlineAgreementSetup."Job Journal Batch Name");
    end;

    local procedure CalcExistingAccruals(): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetCurrentKey("Job No.", "Work Package Code");
        JobLedgerEntryLoc.SetRange("Job No.", Job."No.");
        JobLedgerEntryLoc.SetRange("Work Package Code", OutlineAgreementSetup."Work Package Accruals");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);

        JobLedgerEntryLoc.CalcSums("Total Cost (LCY)");
        exit(JobLedgerEntryLoc."Total Cost (LCY)");
    end;

    local procedure CalcExistingSalesAmt(): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetRange("Job No.", Job."No.");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);

        JobLedgerEntryLoc.CalcSums("Total Price (LCY)");
        exit(-JobLedgerEntryLoc."Total Price (LCY)");
    end;

    local procedure CreateJobJnlLine(AmtToAccrualPar: Decimal)
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        if AccrualJobJnlLineExists then begin
            Error(C_KVS_JnlLineExistsErr, Job."No.");
        end;
        with JobJournalLineLoc do begin
            Init;
            "Journal Template Name" := JobJournalTemplate.Name;
            "Journal Batch Name" := JobJournalBatch.Name;
            "Line No." := GetNextLineNo;
            Insert(true);
            if JobJournalBatch."No. Series" <> '' then begin
                Clear(NoSeriesMgt);
                "Document No." := NoSeriesMgt.TryGetNextNo(JobJournalBatch."No. Series", "Posting Date");
            end;
            "Entry Type" := "Entry Type"::Usage;
            Validate("Posting Date", WorkDate);
            Validate("Document Date", WorkDate);
            Validate("Job No.", Job."No.");
            "Work Package Code" := PSAJobPSPLine."No.";
            "Phase Code" := PSAJobPSPLine."Phase Code";
            "Task Code" := PSAJobPSPLine."Task Code";
            "Step Code" := PSAJobPSPLine."Step Code";
            Validate("Work Package Code");
            Validate(Type, Type::"G/L Account");
            Validate("No.", OutlineAgreementSetup."Bonus Accrual G/L Account No.");
            Validate(Quantity, 1);
            Validate("Direct Unit Cost (LCY)", AmtToAccrualPar);
            Validate("Unit Cost (LCY)", AmtToAccrualPar);
            "Source Code" := JobJournalTemplate."Source Code";
            "Reason Code" := JobJournalBatch."Reason Code";
            "Posting No. Series" := JobJournalBatch."Posting No. Series";
            Modify(true);
        end;
    end;

    local procedure GetNextLineNo() NextLineNoRetVal: Integer
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        with JobJournalLineLoc do begin
            Reset;
            SetRange("Journal Template Name", JobJournalTemplate.Name);
            SetRange("Journal Batch Name", JobJournalBatch.Name);
            if FindLast then begin
                NextLineNoRetVal := "Line No.";
            end;
            NextLineNoRetVal := Round(NextLineNoRetVal + 1, 10000, '>');
        end;
    end;

    local procedure GetFirstActiveAccrualWorkPackageLine()
    begin
        with PSAJobPSPLine do begin
            Reset;
            SetRange("Job No.", Job."No.");
            SetRange(Active, true);
            SetRange(Type, Type::"Work Package");
            SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
            SetRange(Status, Status::Order);
            SetRange("Work Status", "Work Status"::open, "Work Status"::"in progress");
            if not FindFirst then begin
                Error(C_KVS_NoAccrualWorkPackageFoundErr, Job."No.", GetFilters);
            end;
            TestField("Outline Agreement Performance", true);
        end;
    end;

    local procedure AccrualJobJnlLineExists(): Boolean
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        JobJournalLineLoc.Reset;
        JobJournalLineLoc.SetRange("Journal Template Name", OutlineAgreementSetup."Job Journal Template Name");
        JobJournalLineLoc.SetRange("Journal Batch Name", OutlineAgreementSetup."Job Journal Batch Name");
        JobJournalLineLoc.SetRange("Job No.", Job."No.");
        JobJournalLineLoc.SetRange("Work Package Code", OutlineAgreementSetup."Work Package Accruals");
        exit(not JobJournalLineLoc.IsEmpty);
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'Status', false, false)]
    local procedure CheckExistingAccrualsBeforeFinishingJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        ExistingAccrualsLoc: Decimal;
    begin
        if Rec.Status in [Rec.Status::Completed, Rec.Status::Lost] then begin
            Job := Rec;
            GetAndCheckOutlineAgreementSetup;
            ExistingAccrualsLoc := CalcExistingAccruals;
            if ExistingAccrualsLoc <> 0 then begin
                if not Confirm(C_KVS_DeAccrualBeforeCompletingQst, false, Rec."No.", ExistingAccrualsLoc) then begin
                    Error(C_KVS_TransactionStoppedErr);
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure OpenJobJnl()
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        OutlineAgreementSetup.Get;
        JobJournalLineLoc.FilterGroup := 2;
        JobJournalLineLoc.SetRange("Journal Template Name", OutlineAgreementSetup."Job Journal Template Name");
        JobJournalLineLoc.FilterGroup := 0;
        JobJournalLineLoc."Journal Template Name" := '';
        JobJournalLineLoc."Journal Batch Name" := OutlineAgreementSetup."Job Journal Batch Name";
        PAGE.Run(PAGE::"Job Journal", JobJournalLineLoc);
    end;

    [Scope('Internal')]
    procedure CheckJobJnlLineAccrualWPPosting(var JobJournalLineVar: Record "Job Journal Line")
    begin
        OutlineAgreementSetup.Get;
        if (OutlineAgreementSetup."Bonus Accrual G/L Account No." = '') or
           (OutlineAgreementSetup."Work Package Accruals" = '')
        then begin
            exit;
        end;

        if OutlineAgreementSetup."Work Package Accruals" <> JobJournalLineVar."Work Package Code" then begin
            exit;
        end;

        if (JobJournalLineVar.Type = JobJournalLineVar.Type::"G/L Account") and
           (OutlineAgreementSetup."Bonus Accrual G/L Account No." = JobJournalLineVar."No.")
        then begin
            exit;
        end;

        Error(C_KVS_OnlyAccrualsErr, OutlineAgreementSetup."Work Package Accruals", OutlineAgreementSetup."Bonus Accrual G/L Account No.");
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnAfterModifyEvent', '', false, false)]
    local procedure UpdateOutlineAgreementBonusBudgetAfterModifyPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        UpdateOutlineAgreementBonus(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnAfterModifyEvent', '', false, false)]
    local procedure UpdateOutlineAgreementBonusBudgetAfterDeletePSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        UpdateOutlineAgreementBonus(Rec);
    end;

    local procedure UpdateOutlineAgreementBonus(var PSAJobPSPLineVar: Record "PSA Job PSP Line")
    var
        OutlineAgreementLoc: Record "Outline Agreement";
        JobLoc: Record Job;
        BonusPSAJobPSPLineLoc: Record "PSA Job PSP Line";
        SalesAmtForOutlineAgreementLoc: Decimal;
        BonusAmtLoc: Decimal;
    begin
        if not OutlineAgreementSetup.Get then begin
            exit;
        end;

        if OutlineAgreementSetup."Work Package Accruals" = '' then begin
            exit;
        end;

        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        if JobLoc."Outline Agreement No." = '' then begin
            exit;
        end;

        OutlineAgreementLoc.Get(JobLoc."Outline Agreement No.");
        if OutlineAgreementLoc."Max. Bonus %" = 0 then begin
            exit;
        end;

        SalesAmtForOutlineAgreementLoc := GetSalesAmtForOutlineAgreement(PSAJobPSPLineVar);

        BonusAmtLoc := Round(SalesAmtForOutlineAgreementLoc * OutlineAgreementLoc."Max. Bonus %" / 100);

        if not GetBonusLine(PSAJobPSPLineVar, BonusPSAJobPSPLineLoc) then begin
            exit;
        end;

        if PSAJobPSPLineVar."Line No." = BonusPSAJobPSPLineLoc."Line No." then begin
            exit;
        end;

        if BonusPSAJobPSPLineLoc."Total Price (ICY)" = -BonusAmtLoc then begin
            exit;
        end;
        BonusPSAJobPSPLineLoc.Validate("Invoicing Quantity", 1);
        BonusPSAJobPSPLineLoc.Validate("Unit Price (ICY)", -BonusAmtLoc);
        BonusPSAJobPSPLineLoc.UpdateSalesPriceLCY;
        BonusPSAJobPSPLineLoc.Validate("Unit Price (LCY)");
        BonusPSAJobPSPLineLoc.Modify(false);
    end;

    local procedure GetSalesAmtForOutlineAgreement(var PSAJobPSPLineVar: Record "PSA Job PSP Line"): Decimal
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        with PSAJobPSPLineLoc do begin
            Reset;
            SetRange("Job No.", PSAJobPSPLineVar."Job No.");
            SetRange("Version No.", PSAJobPSPLineVar."Version No.");
            SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
            SetRange("Outline Agreement Performance", true);
            SetRange(Type, Type::"Work Package");
            SetFilter("No.", '<>%1', OutlineAgreementSetup."Work Package Accruals");
            CalcSums("Total Price (ICY)");
            exit("Total Price (ICY)");
        end;
    end;

    local procedure GetBonusLine(var SourcePSAJobPSPLineVar: Record "PSA Job PSP Line"; var BonusPSAJobPSPLineVar: Record "PSA Job PSP Line"): Boolean
    begin
        with BonusPSAJobPSPLineVar do begin
            Reset;
            SetRange("Job No.", SourcePSAJobPSPLineVar."Job No.");
            SetRange("Version No.", SourcePSAJobPSPLineVar."Version No.");
            SetRange("Job Budget Name", SourcePSAJobPSPLineVar."Job Budget Name");
            SetRange(Type, Type::"Work Package");
            SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
            exit(FindFirst);
        end;
    end;
}

