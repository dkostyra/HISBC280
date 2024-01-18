codeunit 50550 "HISJob Statistic Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     154          Created


    trigger OnRun()
    begin
    end;

    var
        OutlineAgreementSetup: Record "Outline Agreement Setup";
        HasGotOutlineAgreementSetup: Boolean;

    [Scope('Internal')]
    procedure CalcOrderValueLCY(JobPar: Record Job; AmountTypePar: Option Base,Addendum,Both; DateFilterPar: Text): Decimal
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        // Used in Rep. 50610 and 50600
        GetOutLineAgreementSetup;
        PSAJobPSPLineLoc.Reset;
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        case AmountTypePar of
            AmountTypePar::Base:
                PSAJobPSPLineLoc.SetRange(Addendum, false);
            AmountTypePar::Addendum:
                PSAJobPSPLineLoc.SetRange(Addendum, true);
        end;
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        if DateFilterPar <> '' then begin
            PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterPar);
        end;
        if OutlineAgreementSetup."Work Package Accruals" <> '' then begin
            PSAJobPSPLineLoc.SetFilter("No.", '<>%1', OutlineAgreementSetup."Work Package Accruals");
        end;
        PSAJobPSPLineLoc.CalcSums("Total Price (LCY)");
        exit(PSAJobPSPLineLoc."Total Price (LCY)");
    end;

    [Scope('Internal')]
    procedure CalcActualOrderValue(JobPar: Record Job; DateFilterPar: Text; WithOutlineMgtAccrualsPar: Boolean): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // Used in Rep. 50610
        if not WithOutlineMgtAccrualsPar then begin
            GetOutLineAgreementSetup;
        end;
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetRange("Job No.", JobPar."No.");
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);
        JobLedgerEntryLoc.SetFilter("Posting Date", DateFilterPar);
        if not WithOutlineMgtAccrualsPar then begin
            if OutlineAgreementSetup."Work Package Accruals" <> '' then begin
                JobLedgerEntryLoc.SetFilter("Work Package Code", '<>%1', OutlineAgreementSetup."Work Package Accruals");
            end;
        end;
        JobLedgerEntryLoc.CalcSums("Total Price (LCY)");
        exit(JobLedgerEntryLoc."Total Price (LCY)");
    end;

    local procedure GetOutLineAgreementSetup()
    begin
        if HasGotOutlineAgreementSetup then begin
            exit;
        end;

        OutlineAgreementSetup.Get;
        HasGotOutlineAgreementSetup := true;
    end;
}

