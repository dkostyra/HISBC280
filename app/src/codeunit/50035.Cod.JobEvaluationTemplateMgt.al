codeunit 50035 HISJobEvaluationTemplateMgt
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnElseCalcCellValueSourceType, '', false, false)]
    local procedure HandleNewHISSourceTablesKVSPSAOnElseCalcCellValueSourceType(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobAccount: Record "KVSPSAJob Account"; StartDate: Date; EndDate: Date; var Result: Decimal)
    begin
        case JobEvaluationTemplateLine.SourceTable of
            JobEvaluationTemplateLine.SourceTable::HISCommitment:
                Result := Result + CalcCommitment(JobAccount, JobEvaluationTemplateLine);
            JobEvaluationTemplateLine.SourceTable::HISReceivedNotInvoiced:
                Result := Result + CalcRecNotInv(JobAccount, JobEvaluationTemplateLine);
            JobEvaluationTemplateLine.SourceTable::HISNotInvoicedResource:
                Result := Result + CalcNotInvRes(JobAccount, JobEvaluationTemplateLine, StartDate, EndDate);
            JobEvaluationTemplateLine.SourceTable::HISForecast:
                Result := Result + CalcForecast(JobEvaluationTemplateLine);
        end;
    end;

    // TODO - NEXT PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJob, '', false, false)]
    local procedure CalcWithAdditionOnCalcJob(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"; EvaluationBook: Record "KVSPSAEvaluation Book"; var AmountFieldNo: Integer; var ColValue: Decimal)
    begin
        IF JobEvaluationTemplateLine.Costline THEN BEGIN
            CASE EvaluationBook."Activation Method" OF
                enum::KVSPSAActivationMethodField::Costs:
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
                enum::KVSPSAActivationMethodField::Prices, enum::KVSPSAActivationMethodField::"HGB-Costs":
                    exit;
                else
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
            END;
            IF JobEvaluationTemplateLine."Use Unit Costs" THEN
                ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
        END;
        IF NOT JobEvaluationTemplateLine.Costline THEN
            ColValue := -GetTotalPriceWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
    end;

    // TODO - NEXT PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJobAcc, '', false, false)]
    local procedure CalcWithAdditionOnCalcJobAcc(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobAccountEntry: Record "KVSPSA Job Account Entry"; EvaluationBook: Record "KVSPSAEvaluation Book"; var AmountFieldNo: Integer; var ColValue: Decimal)
    begin
        IF JobEvaluationTemplateLine."Use Unit Costs" THEN
            ColValue := GetTotalCostWithAdditionTypeJobAccountEntry(JobEvaluationTemplateLine, JobAccountEntry)
        else
            ColValue := GetTotalPriceWithAdditionTypeJobAccountEntry(JobEvaluationTemplateLine, JobAccountEntry);
    end;

    local procedure CalcForecast(var JobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    var
        PSPLine: Record KVSPSAJobPSPLine;
        FCAmount: Decimal;
    begin
        ColValue := 0;
        FCAmount := 0;

        PSPLine.Reset();
        PSPLine.SetRange("Job No.", JobEvaluationTemplateLi."Job No.");
        PSPLine.SetRange(Active, true);
        PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
        PSPLine.CALCSUMS("HISTotal Cost (LCY) FC", "HISTotal Price (LCY) FC");
        if not JobEvaluationTemplateLi.Costline then
            FCAmount := PSPLine."HISTotal Price (LCY) FC"
        else
            FCAmount := PSPLine."HISTotal Cost (LCY) FC";

        ColValue := FCAmount;
    end;

    local procedure CalcCommitment(var JobAcc: Record "KVSPSAJob Account"; var JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    begin
        ColValue := 0;

        JobEvalTemplLine.CopyFilter("Date Filter", JobAcc."Date Filter");
        JobAcc.SetFilter("Job Filter", JobEvalTemplLine."Job No.");
        JobAcc.SetAutoCalcFields("Commitment (LCY)");
        if JobAcc.FindSet(false) then
            repeat
                ColValue := ColValue + JobAcc."Commitment (LCY)";
            until JobAcc.Next() = 0;

        exit(ColValue);
    end;

    local procedure CalcRecNotInv(var JobAcc: Record "KVSPSAJob Account"; var JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    begin

        ColValue := 0;

        JobEvalTemplLine.CopyFilter("Date Filter", JobAcc."Date Filter");
        JobAcc.SetFilter("Job Filter", JobEvalTemplLine."Job No.");
        JobAcc.SETAUTOCALCFIELDS("HISAmt. Rcd. Not Inv. (LCY)");
        if JobAcc.FindSet(false) then
            repeat
                ColValue := ColValue + JobAcc."HISAmt. Rcd. Not Inv. (LCY)";
            until JobAcc.Next() = 0;
        exit(ColValue);
    end;

    local procedure CalcNotInvRes(var JobAcc: Record 5025869; var JobEvalTemplLine: Record 5025987; StartDate: Date; EndDate: Date) ColValue: Decimal;
    VAR
        JobLedgerEntry: Record 169;
        Res: Record 156;
        ResFilter: Text;
        i: Integer;
    BEGIN
        ColValue := 0;

        ResFilter := '';
        i := 1;
        Res.RESET;
        Res.SETRANGE(Type, EnuM::"Resource Type"::KVSPSAExtern);
        Res.SETRANGE("KVSPSAUse Purch. Inv. Ledger", TRUE);
        IF Res.FINDFIRST THEN
            REPEAT
                IF i = 1 THEN
                    ResFilter := Res."No."
                ELSE
                    ResFilter := ResFilter + '|' + Res."No.";
                i := i + 1;
            UNTIL Res.NEXT = 0;

        JobLedgerEntry.SETCURRENTKEY(
  "Job No.", "Entry Type", "KVSPSAJob Account No.", Type, "Posting Date");
        JobLedgerEntry.FILTERGROUP(2);
        JobLedgerEntry.SETFILTER("Job No.", JobEvalTemplLine."Job No.");
        JobLedgerEntry.FILTERGROUP(0);
        JobLedgerEntry.SETRANGE("Entry Type", JobLedgerEntry."Entry Type"::Usage);
        IF JobAcc.Totaling = '' THEN
            JobLedgerEntry.SETRANGE("KVSPSAJob Account No.", JobAcc."No.")
        ELSE
            JobLedgerEntry.SETFILTER("KVSPSAJob Account No.", JobAcc.Totaling);
        JobLedgerEntry.SETRANGE(JobLedgerEntry."Posting Date", StartDate, EndDate);
        JobLedgerEntry.SETRANGE(Type, JobLedgerEntry.Type::Resource);
        JobLedgerEntry.SETFILTER("No.", ResFilter);
        JobLedgerEntry.SETRANGE(KVSPSAPostPurchInvLedgEntry, 0);
        JobLedgerEntry.SETRANGE("KVSPSAAdd. Purch. Entry Link", 0);
        JobLedgerEntry.SETRANGE(KVSPSAAddPurchValueEntryLink, 0);

        IF JobLedgerEntry.FINDSET(FALSE) THEN BEGIN
            REPEAT
                ColValue := ColValue + (JobLedgerEntry.Quantity * JobLedgerEntry."Direct Unit Cost (LCY)");
            UNTIL JobLedgerEntry.NEXT = 0;
        END;

        EXIT(ColValue);
    END;

    LOCAL PROCEDURE GetTotalCostWithAdditionTypeJobLedgerEntry(VAR JobEvalETemplLineVar: Record 5025987; VAR JobLedgerEntryVar: Record 169): Decimal;
    BEGIN

        JobLedgerEntryVar.SETRANGE("Entry Type", JobLedgerEntryVar."Entry Type"::Usage);
        CASE JobEvalETemplLineVar."HISAddition Type" OF
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("Total Cost (LCY)");
                    EXIT(JobLedgerEntryVar."Total Cost (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISOverhead Level 1 (LCY)");
                    EXIT(JobLedgerEntryVar."HISOverhead Level 1 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISAdministrationOverhead(LCY)");
                    EXIT(JobLedgerEntryVar."HISAdministrationOverhead(LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISSales Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISSales Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISRisk Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISRisk Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISInterest Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISInterest Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISOverhead Level 2 (LCY)");
                    EXIT(JobLedgerEntryVar."HISOverhead Level 2 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISTotalCostwithOverhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISTotalCostwithOverhead (LCY)");
                END;
            ELSE BEGIN
                JobEvalETemplLineVar.FIELDERROR("HISAddition Type");
            END;
        END;
    END;

    LOCAL PROCEDURE GetTotalCostWithAdditionTypeJobAccountEntry(VAR JobEvalETemplLineVar: Record 5025987; VAR PSAJobAccountEntryVar: Record 5026272): Decimal;
    BEGIN

        CASE JobEvalETemplLineVar."HISAddition Type" OF
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("Total Cost (LCY)");
                    EXIT(PSAJobAccountEntryVar."Total Cost (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISOverhead Level 1 (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISAdministrationOverhead(LCY)");
                    EXIT(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISSales Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISRisk Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISInterest Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISOverhead Level 2 (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISTotalCostwithOverhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
                END;
            ELSE BEGIN
                JobEvalETemplLineVar.FIELDERROR("HISAddition Type");
            END;
        END;
    END;

    LOCAL PROCEDURE GetTotalPriceWithAdditionTypeJobLedgerEntry(VAR JobEvalETemplLineVar: Record 5025987; VAR JobLedgerEntryVar: Record 169): Decimal;
    BEGIN

        JobLedgerEntryVar.SETRANGE("Entry Type", JobLedgerEntryVar."Entry Type"::Sale);
        CASE JobEvalETemplLineVar."HISAddition Type" OF
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("Line Amount (LCY)");
                    EXIT(JobLedgerEntryVar."Line Amount (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISOverhead Level 1 (LCY)");
                    EXIT(JobLedgerEntryVar."HISOverhead Level 1 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISAdministrationOverhead(LCY)");
                    EXIT(JobLedgerEntryVar."HISAdministrationOverhead(LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISSales Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISSales Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISRisk Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISRisk Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISInterest Overhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISInterest Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISOverhead Level 2 (LCY)");
                    EXIT(JobLedgerEntryVar."HISOverhead Level 2 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                BEGIN
                    JobLedgerEntryVar.CALCSUMS("HISTotalCostwithOverhead (LCY)");
                    EXIT(JobLedgerEntryVar."HISTotalCostwithOverhead (LCY)");
                END;
            ELSE BEGIN
                JobEvalETemplLineVar.FIELDERROR("HISAddition Type");
            END;
        END;
    END;

    LOCAL PROCEDURE GetTotalPriceWithAdditionTypeJobAccountEntry(VAR JobEvalETemplLineVar: Record 5025987; VAR PSAJobAccountEntryVar: Record 5026272): Decimal;
    BEGIN

        CASE JobEvalETemplLineVar."HISAddition Type" OF
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("Total Price (LCY)");
                    EXIT(PSAJobAccountEntryVar."Total Price (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISOverhead Level 1 (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISAdministrationOverhead(LCY)");
                    EXIT(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISSales Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISRisk Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISInterest Overhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISOverhead Level 2 (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                END;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                BEGIN
                    PSAJobAccountEntryVar.CALCSUMS("HISTotalCostwithOverhead (LCY)");
                    EXIT(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
                END;
            ELSE BEGIN
                JobEvalETemplLineVar.FIELDERROR("HISAddition Type");
            END;
        END;
    END;
}