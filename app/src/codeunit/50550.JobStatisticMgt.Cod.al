codeunit 50550 "HISJob Statistic Mgt."
{
    var
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        HasGotOutlineAgreementSetup: Boolean;

    internal procedure CalcActualOrderValue(JobPar: Record Job; DateFilterPar: Text; WithOutlineMgtAccrualsPar: Boolean): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // Used in Rep. 50610
        if not WithOutlineMgtAccrualsPar then
            GetOutLineAgreementSetup();
        JobLedgerEntryLoc.Reset();
        JobLedgerEntryLoc.SetRange("Job No.", JobPar."No.");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);
        JobLedgerEntryLoc.SetFilter("Posting Date", DateFilterPar);
        if not WithOutlineMgtAccrualsPar then
            if OutlineAgreementSetup."Work Package Accruals" <> '' then
                JobLedgerEntryLoc.SetFilter("KVSPSAWork Package Code", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        JobLedgerEntryLoc.CalcSums("Total Price (LCY)");
        exit(JobLedgerEntryLoc."Total Price (LCY)" + CalcActualOrderValueAdvance(JobPar, DateFilterPar, WithOutlineMgtAccrualsPar));
    end;

    internal procedure CalcActualOrderValueAdvance(JobPar: Record Job; DateFilterPar: Text; WithOutlineMgtAccrualsPar: Boolean): Decimal
    var
        AdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
    begin
        // Used in Rep. 50610
        if not WithOutlineMgtAccrualsPar then
            GetOutLineAgreementSetup();
        AdvanceJobLedgerEntry.Reset();
        AdvanceJobLedgerEntry.SetRange("Job No.", JobPar."No.");
        AdvanceJobLedgerEntry.SetRange("Account Type", AdvanceJobLedgerEntry."Account Type"::Customer);
        AdvanceJobLedgerEntry.SetFilter("Posting Date", DateFilterPar);
        if not WithOutlineMgtAccrualsPar then
            if OutlineAgreementSetup."Work Package Accruals" <> '' then
                AdvanceJobLedgerEntry.SetFilter("KVSPSAADVWork Package Code", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        AdvanceJobLedgerEntry.CalcSums("Total Price (LCY)");
        exit(AdvanceJobLedgerEntry."Total Price (LCY)");
    end;

    internal procedure CalcOrderValueLCY(JobPar: Record Job; AmountTypePar: Enum HISOrderValueAmountType; DateFilterPar: Text): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        // Used in Rep. 50610 and 50600
        GetOutLineAgreementSetup();
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", JobPar."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        case AmountTypePar of
            HISOrderValueAmountType::Base:
                KVSPSAJobPSPLine.SetRange(HISAddendum, false);
            HISOrderValueAmountType::Addendum:
                KVSPSAJobPSPLine.SetRange(HISAddendum, true);
        end;
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        if DateFilterPar <> '' then
            KVSPSAJobPSPLine.SetFilter("Starting Date", DateFilterPar);
        if OutlineAgreementSetup."Work Package Accruals" <> '' then
            KVSPSAJobPSPLine.SetFilter("No.", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        KVSPSAJobPSPLine.CalcSums("Total Price (LCY)");
        exit(KVSPSAJobPSPLine."Total Price (LCY)");
    end;

    local procedure GetOutLineAgreementSetup()
    begin
        if HasGotOutlineAgreementSetup then
            exit;

        OutlineAgreementSetup.Get();
        HasGotOutlineAgreementSetup := true;
    end;
}
