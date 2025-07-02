codeunit 50089 "HISJob Statistic Mgt. FC"
{
    var
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        HasGotOutlineAgreementSetup: Boolean;

    internal procedure CalcOrderValueLCY(JobPar: Record Job; AmountTypePar: Enum HISOrderValueAmountType; DateFilterPar: Text): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        // Used in Rep. 50610 and 50600
        GetOutLineAgreementSetup();
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", JobPar."No.");
        KVSPSAJobPSPLine."Job No." := JobPar."No.";
        KVSPSAJobPSPLine.FindPlanVersion();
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
