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
        if JobEvaluationTemplateLine.Costline then begin
            case EvaluationBook."Activation Method" of
                Enum::KVSPSAActivationMethodField::Costs:
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
                Enum::KVSPSAActivationMethodField::Prices, Enum::KVSPSAActivationMethodField::"HGB-Costs":
                    exit;
                else
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
            end;
            if JobEvaluationTemplateLine."Use Unit Costs" then
                ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
        end;
        if not JobEvaluationTemplateLine.Costline then
            ColValue := -GetTotalPriceWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
    end;

    // TODO - NEXT PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJobAcc, '', false, false)]
    local procedure CalcWithAdditionOnCalcJobAcc(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobAccountEntry: Record "KVSPSA Job Account Entry"; EvaluationBook: Record "KVSPSAEvaluation Book"; var AmountFieldNo: Integer; var ColValue: Decimal)
    begin
        if JobEvaluationTemplateLine."Use Unit Costs" then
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
        PSPLine.CalcSums("HISTotal Cost (LCY) FC", "HISTotal Price (LCY) FC");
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
        JobAcc.SetAutoCalcFields("HISAmt. Rcd. Not Inv. (LCY)");
        if JobAcc.FindSet(false) then
            repeat
                ColValue := ColValue + JobAcc."HISAmt. Rcd. Not Inv. (LCY)";
            until JobAcc.Next() = 0;
        exit(ColValue);
    end;

    local procedure CalcNotInvRes(var JobAcc: Record "KVSPSAJob Account"; var JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi; StartDate: Date; EndDate: Date) ColValue: Decimal;
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        Res: Record Resource;
        i: Integer;
        ResFilter: Text;
    begin
        ColValue := 0;

        ResFilter := '';
        i := 1;
        Res.Reset();
        Res.SetRange(Type, Enum::"Resource Type"::KVSPSAExtern);
        Res.SetRange("KVSPSAUse Purch. Inv. Ledger", true);
        if Res.FindFirst() then
            repeat
                if i = 1 then
                    ResFilter := Res."No."
                else
                    ResFilter := ResFilter + '|' + Res."No.";
                i := i + 1;
            until Res.Next() = 0;

        JobLedgerEntry.SetCurrentKey(
  "Job No.", "Entry Type", "KVSPSAJob Account No.", Type, "Posting Date");
        JobLedgerEntry.FilterGroup(2);
        JobLedgerEntry.SetFilter("Job No.", JobEvalTemplLine."Job No.");
        JobLedgerEntry.FilterGroup(0);
        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Usage);
        if JobAcc.Totaling = '' then
            JobLedgerEntry.SetRange("KVSPSAJob Account No.", JobAcc."No.")
        else
            JobLedgerEntry.SetFilter("KVSPSAJob Account No.", JobAcc.Totaling);
        JobLedgerEntry.SetRange(JobLedgerEntry."Posting Date", StartDate, EndDate);
        JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::Resource);
        JobLedgerEntry.SetFilter("No.", ResFilter);
        JobLedgerEntry.SetRange(KVSPSAPostPurchInvLedgEntry, 0);
        JobLedgerEntry.SetRange("KVSPSAAdd. Purch. Entry Link", 0);
        JobLedgerEntry.SetRange(KVSPSAAddPurchValueEntryLink, 0);

        if JobLedgerEntry.FindSet(false) then
            repeat
                ColValue := ColValue + (JobLedgerEntry.Quantity * JobLedgerEntry."Direct Unit Cost (LCY)");
            until JobLedgerEntry.Next() = 0;

        exit(ColValue);
    end;

    local procedure CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd)
    begin
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd."Job No.");
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd."Entry Type");
        JobLedgerEntry.CopyFilter("KVSPSAJob No.", JobLedgerEntryAdd."Job No.");
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd."Posting Date");
    end;

    local procedure GetTotalCostWithAdditionTypeJobLedgerEntry(var JobEvalETemplLineVar: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntryVar: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntryVar.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntryVar, JobLedgerEntryAdd);

        case JobEvalETemplLineVar."HISAddition Type" of
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                begin
                    JobLedgerEntryVar.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntryVar."Total Cost (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 1 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobLedgerEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISSales Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISRisk Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISInterest Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 2 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 2 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvalETemplLineVar.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var JobEvalETemplLineVar: Record KVSPSAJobEvaluationTemplateLi; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    begin

        case JobEvalETemplLineVar."HISAddition Type" of
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Cost (LCY)");
                    exit(PSAJobAccountEntryVar."Total Cost (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISSales Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISRisk Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISInterest Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvalETemplLineVar.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobLedgerEntry(var JobEvalETemplLineVar: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntryVar: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntryVar.SetRange("Entry Type", JobLedgerEntryVar."Entry Type"::Sale);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntryVar, JobLedgerEntryAdd);

        case JobEvalETemplLineVar."HISAddition Type" of
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                begin
                    JobLedgerEntryVar.CalcSums("Line Amount (LCY)");
                    exit(JobLedgerEntryVar."Line Amount (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 1 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobLedgerEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISSales Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISRisk Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISInterest Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 2 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 2 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvalETemplLineVar.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var JobEvalETemplLineVar: Record KVSPSAJobEvaluationTemplateLi; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    begin

        case JobEvalETemplLineVar."HISAddition Type" of
            JobEvalETemplLineVar."HISAddition Type"::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Price (LCY)");
                    exit(PSAJobAccountEntryVar."Total Price (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 1":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Administration:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Sales:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISSales Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Risk:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISRisk Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::Interest:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISInterest Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                end;
            JobEvalETemplLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvalETemplLineVar.FieldError("HISAddition Type");
        end;
    end;
}