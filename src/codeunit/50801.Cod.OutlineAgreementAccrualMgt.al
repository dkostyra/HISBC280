codeunit 50801 "Outline Agreement Accrual Mgt."
{
    var
        OutlineAgreement: Record "HISOutline Agreement";
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        Job: Record Job;
        JobJournalBatch: Record "Job Journal Batch";
        JobJournalTemplate: Record "Job Journal Template";
        PSAJobPSPLine: Record KVSPSAJobPSPLine;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        C_KVS_DeAccrualBeforeCompletingQst: Label 'For Job %1 accrual postings (%2) exist. Do you want to complete the job nonetheless?';
        C_KVS_JnlLineExistsErr: Label 'There is already a line with the accrual work package code for job %1 in the job journal. Please delete or post this line first.';
        C_KVS_NoAccrualWorkPackageFoundErr: Label 'In Job %1 no active PSP line has been found, which could be used for accrual postings. The used filter was %2.';
        C_KVS_OnlyAccrualsErr: Label 'You are only allowed to post on Work package %1 with g/l Account %2.';
        C_KVS_TransactionStoppedErr: Label 'Process cancelled.';

    internal procedure InsertAccrualForJob(JobNoPar: Code[20]): Boolean
    var
        AmtToAccrualLoc: Decimal;
        ExistingAccrualsLoc: Decimal;
        InvoicedAmountLoc: Decimal;
    begin
        if JobNoPar = '' then
            exit(false);

        GetAndCheckOutlineAgreementSetup();

        Job.Get(JobNoPar);
        if Job."HISOutline Agreement No." = '' then
            exit(false);

        OutlineAgreement.Get(Job."HISOutline Agreement No.");

        ExistingAccrualsLoc := CalcExistingAccruals();
        InvoicedAmountLoc := CalcExistingSalesAmt();
        AmtToAccrualLoc := Round(InvoicedAmountLoc * OutlineAgreement."Max. Bonus %" / 100);
        if AmtToAccrualLoc = ExistingAccrualsLoc then
            exit(false);

        GetFirstActiveAccrualWorkPackageLine();

        CreateJobJnlLine(AmtToAccrualLoc - ExistingAccrualsLoc);
        exit(true);
    end;

    internal procedure DeAccrualForJob(JobNoPar: Code[20]): Boolean
    var
        ExistingAccrualsLoc: Decimal;
    begin
        if JobNoPar = '' then
            exit(false);

        GetAndCheckOutlineAgreementSetup();

        Job.Get(JobNoPar);

        ExistingAccrualsLoc := CalcExistingAccruals();
        if ExistingAccrualsLoc = 0 then
            exit(false);

        GetFirstActiveAccrualWorkPackageLine();

        CreateJobJnlLine(-ExistingAccrualsLoc);
        exit(true);
    end;

    local procedure GetAndCheckOutlineAgreementSetup()
    begin
        OutlineAgreementSetup.Get();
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
        JobLedgerEntryLoc.Reset();
        JobLedgerEntryLoc.SetCurrentKey("Job No.", "KVSPSAWork Package Code");
        JobLedgerEntryLoc.SetRange("Job No.", Job."No.");
        JobLedgerEntryLoc.SetRange("KVSPSAWork Package Code", OutlineAgreementSetup."Work Package Accruals");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);

        JobLedgerEntryLoc.CalcSums("Total Cost (LCY)");
        exit(JobLedgerEntryLoc."Total Cost (LCY)");
    end;

    local procedure CalcExistingSalesAmt(): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        JobLedgerEntryLoc.Reset();
        JobLedgerEntryLoc.SetRange("Job No.", Job."No.");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);

        JobLedgerEntryLoc.CalcSums("Total Price (LCY)");
        exit(-JobLedgerEntryLoc."Total Price (LCY)");
    end;

    local procedure CreateJobJnlLine(AmtToAccrualPar: Decimal)
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        if AccrualJobJnlLineExists() then
            Error(C_KVS_JnlLineExistsErr, Job."No.");
        JobJournalLineLoc.Init();
        JobJournalLineLoc."Journal Template Name" := JobJournalTemplate.Name;
        JobJournalLineLoc."Journal Batch Name" := JobJournalBatch.Name;
        JobJournalLineLoc."Line No." := GetNextLineNo();
        JobJournalLineLoc.Insert(true);
        if JobJournalBatch."No. Series" <> '' then begin
            Clear(NoSeriesMgt);
            JobJournalLineLoc."Document No." := NoSeriesMgt.TryGetNextNo(JobJournalBatch."No. Series", JobJournalLineLoc."Posting Date");
        end;
        JobJournalLineLoc."Entry Type" := JobJournalLineLoc."Entry Type"::Usage;
        JobJournalLineLoc.Validate(JobJournalLineLoc."Posting Date", WorkDate());
        JobJournalLineLoc.Validate(JobJournalLineLoc."Document Date", WorkDate());
        JobJournalLineLoc.Validate(JobJournalLineLoc."Job No.", Job."No.");
        JobJournalLineLoc."KVSPSAWork Package Code" := PSAJobPSPLine."No.";
        JobJournalLineLoc."KVSPSAPhase Code" := PSAJobPSPLine."Phase Code";
        JobJournalLineLoc."KVSPSATask Code" := PSAJobPSPLine."Task Code";
        JobJournalLineLoc."KVSPSAStep Code" := PSAJobPSPLine."Step Code";
        JobJournalLineLoc.Validate(JobJournalLineLoc."KVSPSAWork Package Code");
        JobJournalLineLoc.Validate(JobJournalLineLoc.Type, JobJournalLineLoc.Type::"G/L Account");
        JobJournalLineLoc.Validate(JobJournalLineLoc."No.", OutlineAgreementSetup."Bonus Accrual G/L Account No.");
        JobJournalLineLoc.Validate(JobJournalLineLoc.Quantity, 1);
        JobJournalLineLoc.Validate(JobJournalLineLoc."Direct Unit Cost (LCY)", AmtToAccrualPar);
        JobJournalLineLoc.Validate(JobJournalLineLoc."Unit Cost (LCY)", AmtToAccrualPar);
        JobJournalLineLoc."Source Code" := JobJournalTemplate."Source Code";
        JobJournalLineLoc."Reason Code" := JobJournalBatch."Reason Code";
        JobJournalLineLoc."Posting No. Series" := JobJournalBatch."Posting No. Series";
        JobJournalLineLoc.Modify(true);
    end;

    local procedure GetNextLineNo() NextLineNoRetVal: Integer
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        JobJournalLineLoc.Reset();
        JobJournalLineLoc.SetRange(JobJournalLineLoc."Journal Template Name", JobJournalTemplate.Name);
        JobJournalLineLoc.SetRange(JobJournalLineLoc."Journal Batch Name", JobJournalBatch.Name);
        if JobJournalLineLoc.FindLast() then
            NextLineNoRetVal := JobJournalLineLoc."Line No.";
        NextLineNoRetVal := Round(NextLineNoRetVal + 1, 10000, '>');
    end;

    local procedure GetFirstActiveAccrualWorkPackageLine()
    begin
        PSAJobPSPLine.Reset();
        PSAJobPSPLine.SetRange(PSAJobPSPLine."Job No.", Job."No.");
        PSAJobPSPLine.SetRange(PSAJobPSPLine.Active, true);
        PSAJobPSPLine.SetRange(PSAJobPSPLine.Type, PSAJobPSPLine.Type::"Work Package");
        PSAJobPSPLine.SetRange(PSAJobPSPLine."No.", OutlineAgreementSetup."Work Package Accruals");
        PSAJobPSPLine.SetRange(PSAJobPSPLine.PSPStatus, PSAJobPSPLine.PSPStatus::Open);
        PSAJobPSPLine.SetRange(PSAJobPSPLine."Work Status", PSAJobPSPLine."Work Status"::open, PSAJobPSPLine."Work Status"::"in progress");
        if not PSAJobPSPLine.FindFirst() then
            Error(C_KVS_NoAccrualWorkPackageFoundErr, Job."No.", PSAJobPSPLine.GetFilters);
        PSAJobPSPLine.TestField(PSAJobPSPLine.HISOutlineAgreementPerformance, true);
    end;

    local procedure AccrualJobJnlLineExists(): Boolean
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        JobJournalLineLoc.Reset();
        JobJournalLineLoc.SetRange("Journal Template Name", OutlineAgreementSetup."Job Journal Template Name");
        JobJournalLineLoc.SetRange("Journal Batch Name", OutlineAgreementSetup."Job Journal Batch Name");
        JobJournalLineLoc.SetRange("Job No.", Job."No.");
        JobJournalLineLoc.SetRange("KVSPSAWork Package Code", OutlineAgreementSetup."Work Package Accruals");
        exit(not JobJournalLineLoc.IsEmpty);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, 'OnBeforeValidateEvent', 'Status', false, false)]
    local procedure CheckExistingAccrualsBeforeFinishingJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        ExistingAccrualsLoc: Decimal;
    begin
        if Rec.Status in [Rec.Status::Completed, Rec.Status::Lost] then begin
            Job := Rec;
            GetAndCheckOutlineAgreementSetup();
            ExistingAccrualsLoc := CalcExistingAccruals();
            if ExistingAccrualsLoc <> 0 then
                if not Confirm(C_KVS_DeAccrualBeforeCompletingQst, false, Rec."No.", ExistingAccrualsLoc) then
                    Error(C_KVS_TransactionStoppedErr);
        end;
    end;

    internal procedure OpenJobJnl()
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        OutlineAgreementSetup.Get();
        JobJournalLineLoc.FilterGroup := 2;
        JobJournalLineLoc.SetRange("Journal Template Name", OutlineAgreementSetup."Job Journal Template Name");
        JobJournalLineLoc.FilterGroup := 0;
        JobJournalLineLoc."Journal Template Name" := '';
        JobJournalLineLoc."Journal Batch Name" := OutlineAgreementSetup."Job Journal Batch Name";
        Page.Run(Page::"Job Journal", JobJournalLineLoc);
    end;

    internal procedure CheckJobJnlLineAccrualWPPosting(var JobJournalLineVar: Record "Job Journal Line")
    begin
        OutlineAgreementSetup.Get();
        if (OutlineAgreementSetup."Bonus Accrual G/L Account No." = '') or
           (OutlineAgreementSetup."Work Package Accruals" = '')
        then
            exit;

        if OutlineAgreementSetup."Work Package Accruals" <> JobJournalLineVar."KVSPSAWork Package Code" then
            exit;

        if (JobJournalLineVar.Type = JobJournalLineVar.Type::"G/L Account") and
           (OutlineAgreementSetup."Bonus Accrual G/L Account No." = JobJournalLineVar."No.")
        then
            exit;

        Error(C_KVS_OnlyAccrualsErr, OutlineAgreementSetup."Work Package Accruals", OutlineAgreementSetup."Bonus Accrual G/L Account No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnAfterModifyEvent', '', false, false)]
    local procedure UpdateOutlineAgreementBonusBudgetAfterModifyPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        UpdateOutlineAgreementBonus(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnAfterModifyEvent', '', false, false)]
    local procedure UpdateOutlineAgreementBonusBudgetAfterDeletePSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;
        UpdateOutlineAgreementBonus(Rec);
    end;

    local procedure UpdateOutlineAgreementBonus(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        OutlineAgreementLoc: Record "HISOutline Agreement";
        JobLoc: Record Job;
        BonusPSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
        BonusAmtLoc: Decimal;
        SalesAmtForOutlineAgreementLoc: Decimal;
    begin
        if not OutlineAgreementSetup.Get() then
            exit;

        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit;

        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        if JobLoc."HISOutline Agreement No." = '' then
            exit;

        OutlineAgreementLoc.Get(JobLoc."HISOutline Agreement No.");
        if OutlineAgreementLoc."Max. Bonus %" = 0 then
            exit;

        SalesAmtForOutlineAgreementLoc := GetSalesAmtForOutlineAgreement(PSAJobPSPLineVar);

        BonusAmtLoc := Round(SalesAmtForOutlineAgreementLoc * OutlineAgreementLoc."Max. Bonus %" / 100);

        if not GetBonusLine(PSAJobPSPLineVar, BonusPSAJobPSPLineLoc) then
            exit;

        if PSAJobPSPLineVar."Line No." = BonusPSAJobPSPLineLoc."Line No." then
            exit;

        if BonusPSAJobPSPLineLoc."Total Price (ICY)" = -BonusAmtLoc then
            exit;
        BonusPSAJobPSPLineLoc.Validate("Invoicing Quantity", 1);
        BonusPSAJobPSPLineLoc.Validate("Unit Price (ICY)", -BonusAmtLoc);
        BonusPSAJobPSPLineLoc.UpdateSalesPriceLCY();
        BonusPSAJobPSPLineLoc.Validate("Unit Price (LCY)");
        BonusPSAJobPSPLineLoc.Modify(false);
    end;

    local procedure GetSalesAmtForOutlineAgreement(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Decimal
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange(PSAJobPSPLineLoc."Job No.", PSAJobPSPLineVar."Job No.");
        PSAJobPSPLineLoc.SetRange(PSAJobPSPLineLoc."Version No.", PSAJobPSPLineVar."Version No.");
        PSAJobPSPLineLoc.SetRange(PSAJobPSPLineLoc."Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        PSAJobPSPLineLoc.SetRange(PSAJobPSPLineLoc.HISOutlineAgreementPerformance, true);
        PSAJobPSPLineLoc.SetRange(PSAJobPSPLineLoc.Type, PSAJobPSPLineLoc.Type::"Work Package");
        PSAJobPSPLineLoc.SetFilter(PSAJobPSPLineLoc."No.", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        PSAJobPSPLineLoc.CalcSums(PSAJobPSPLineLoc."Total Price (ICY)");
        exit(PSAJobPSPLineLoc."Total Price (ICY)");
    end;

    local procedure GetBonusLine(var SourcePSAJobPSPLineVar: Record KVSPSAJobPSPLine; var BonusPSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    begin
        BonusPSAJobPSPLineVar.Reset();
        BonusPSAJobPSPLineVar.SetRange(BonusPSAJobPSPLineVar."Job No.", SourcePSAJobPSPLineVar."Job No.");
        BonusPSAJobPSPLineVar.SetRange(BonusPSAJobPSPLineVar."Version No.", SourcePSAJobPSPLineVar."Version No.");
        BonusPSAJobPSPLineVar.SetRange(BonusPSAJobPSPLineVar."Job Budget Name", SourcePSAJobPSPLineVar."Job Budget Name");
        BonusPSAJobPSPLineVar.SetRange(BonusPSAJobPSPLineVar.Type, BonusPSAJobPSPLineVar.Type::"Work Package");
        BonusPSAJobPSPLineVar.SetRange(BonusPSAJobPSPLineVar."No.", OutlineAgreementSetup."Work Package Accruals");
        exit(BonusPSAJobPSPLineVar.FindFirst());
    end;
}
