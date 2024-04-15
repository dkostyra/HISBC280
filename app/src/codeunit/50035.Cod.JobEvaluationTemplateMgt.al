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
    //  [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJobAcc, '', false, false)]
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
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd.EntryType);
        JobLedgerEntry.CopyFilter("KVSPSAJob No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd.PostingDate);
    end;

    local procedure CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"; var JobAccountEntryAdd: Record HISJobAccountEntryAdd)
    begin
        KVSPSAJobAccountEntry.CopyFilter(Active, JobAccountEntryAdd.Active);
        KVSPSAJobAccountEntry.CopyFilter("Job Account No.", JobAccountEntryAdd."Job Account No.");
        KVSPSAJobAccountEntry.CopyFilter("Sales Job Account No.", JobAccountEntryAdd."Sales Job Account No.");
        KVSPSAJobAccountEntry.CopyFilter(Date, JobAccountEntryAdd.Date);
        KVSPSAJobAccountEntry.CopyFilter("Job No.", JobAccountEntryAdd."Job No.");
    end;

    local procedure GetTotalCostWithAdditionTypeJobLedgerEntry(var KVSPSAJobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        case KVSPSAJobEvaluationTemplateLine."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobLedgerEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobLedgerEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobLedgerEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobLedgerEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostwithOverheadLCY);
                    exit(JobLedgerEntryAdd.TotalCostwithOverheadLCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var JobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd);
        case JobEvaluationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    KVSPSAJobAccountEntry.CalcSums("Total Cost (LCY)");
                    exit(KVSPSAJobAccountEntry."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::"Level 1":
                begin
                    JobAccountEntryAdd.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(JobAccountEntryAdd."HISOverhead Level 1 (LCY)");
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobAccountEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISSales Overhead (LCY)");
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISRisk Overhead (LCY)");
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISInterest Overhead (LCY)");
                end;
            Enum::HISAdditionType::"Level 2":
                begin
                    JobAccountEntryAdd.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(JobAccountEntryAdd."HISOverhead Level 2 (LCY)");
                end;
            Enum::HISAdditionType::"Total With Level 2":
                begin
                    JobAccountEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobAccountEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvaluationTemplateLi.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobLedgerEntry(var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        case KVSPSAJobEvaluationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Line Amount (LCY)");
                    exit(JobLedgerEntry."Line Amount (LCY)");
                end;
            Enum::HISAdditionType::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobLedgerEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobLedgerEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobLedgerEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobLedgerEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostwithOverheadLCY);
                    exit(JobLedgerEntryAdd.TotalCostwithOverheadLCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLi.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var JobEvalationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd);
        case JobEvalationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    KVSPSAJobAccountEntry.CalcSums("Total Price (LCY)");
                    exit(KVSPSAJobAccountEntry."Total Price (LCY)");
                end;
            Enum::HISAdditionType::"Level 1":
                begin
                    JobAccountEntryAdd.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(JobAccountEntryAdd."HISOverhead Level 1 (LCY)");
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobAccountEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISSales Overhead (LCY)");
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISRisk Overhead (LCY)");
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobAccountEntryAdd."HISInterest Overhead (LCY)");
                end;
            Enum::HISAdditionType::"Level 2":
                begin
                    JobAccountEntryAdd.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(JobAccountEntryAdd."HISOverhead Level 2 (LCY)");
                end;
            Enum::HISAdditionType::"Total With Level 2":
                begin
                    JobAccountEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobAccountEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                JobEvalationTemplateLi.FieldError("HISAddition Type");
        end;
    end;
}