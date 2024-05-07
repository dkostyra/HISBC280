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
        exit(JobLedgerEntryLoc."Total Price (LCY)");
    end;

    internal procedure CalcOrderValueLCY(JobPar: Record Job; AmountTypePar: Option Base,Addendum,Both; DateFilterPar: Text): Decimal
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        // Used in Rep. 50610 and 50600
        GetOutLineAgreementSetup();
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        case AmountTypePar of
            AmountTypePar::Base:
                PSAJobPSPLineLoc.SetRange(HISAddendum, false);
            AmountTypePar::Addendum:
                PSAJobPSPLineLoc.SetRange(HISAddendum, true);
        end;
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        if DateFilterPar <> '' then
            PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterPar);
        if OutlineAgreementSetup."Work Package Accruals" <> '' then
            PSAJobPSPLineLoc.SetFilter("No.", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        PSAJobPSPLineLoc.CalcSums("Total Price (LCY)");
        exit(PSAJobPSPLineLoc."Total Price (LCY)");
    end;

    local procedure GetOutLineAgreementSetup()
    begin
        if HasGotOutlineAgreementSetup then
            exit;

        OutlineAgreementSetup.Get();
        HasGotOutlineAgreementSetup := true;
    end;
}
