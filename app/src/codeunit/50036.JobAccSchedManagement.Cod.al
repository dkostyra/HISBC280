codeunit 50036 HISJobAccSchedManagement
{
    local procedure CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"; var JobAccountEntryAdd: Record HISJobAccountEntryAdd; FilterGroupNo: Integer)
    begin
        KVSPSAJobAccountEntry.FilterGroup := FilterGroupNo;
        JobAccountEntryAdd.FilterGroup := FilterGroupNo;
        KVSPSAJobAccountEntry.CopyFilter("Global Dimension 1 Code", JobAccountEntryAdd.GlobalDimension1Code);
        KVSPSAJobAccountEntry.CopyFilter("Global Dimension 2 Code", JobAccountEntryAdd.GlobalDimension2Code);
        KVSPSAJobAccountEntry.FilterGroup := 0;
        JobAccountEntryAdd.FilterGroup := 0;
    end;

    local procedure CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd; FilterGroupNo: Integer)
    begin
        JobLedgerEntry.FilterGroup := FilterGroupNo;
        JobLedgerEntryAdd.FilterGroup := FilterGroupNo;
        JobLedgerEntry.CopyFilter("Global Dimension 1 Code", JobLedgerEntryAdd.GlobalDimension1Code);
        JobLedgerEntry.CopyFilter("Global Dimension 2 Code", JobLedgerEntryAdd.GlobalDimension2Code);
        JobLedgerEntry.FilterGroup := 0;
        JobLedgerEntryAdd.FilterGroup := 0;
    end;

    local procedure CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"; var JobAccountEntryAdd: Record HISJobAccountEntryAdd)
    begin
        KVSPSAJobAccountEntry.CopyFilter("Job Account No.", JobAccountEntryAdd.JobAccountNo);
        KVSPSAJobAccountEntry.CopyFilter("Sales Job Account No.", JobAccountEntryAdd.SalesJobAccountNo);
        KVSPSAJobAccountEntry.CopyFilter(Active, JobAccountEntryAdd.Active);
        KVSPSAJobAccountEntry.CopyFilter(Date, JobAccountEntryAdd.Date);
        KVSPSAJobAccountEntry.CopyFilter("Job No.", JobAccountEntryAdd.JobNo);
        KVSPSAJobAccountEntry.CopyFilter("Job Budget Name", JobAccountEntryAdd.JobBudgetName);

        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 0);
        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 2);
        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 8);
    end;

    local procedure CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd)
    begin
        JobLedgerEntry.CopyFilter("KVSPSAJob Account No.", JobLedgerEntryAdd.JobAccountNo);
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntryAdd.FilterGroup := 2;
        JobLedgerEntry.CopyFilter("KVSPSAJob No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntryAdd.FilterGroup := 0;
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd.PostingDate);
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd.EntryType);

        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 0);
        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 2);
        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 8);
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(PSAJobAccountEntryVar, JobAccountEntryAdd);

        case JobAccScheduleLineVar.HISAdditionType of
            Enum::HISAdditionType::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Cost (LCY)");
                    exit(PSAJobAccountEntryVar."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobAccountEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobAccountEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobAccountEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobAccountEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobAccountEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobAccountEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                JobAccScheduleLineVar.FieldError(HISAdditionType);
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobLedgerEntry(var KVSPSAJobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
        case KVSPSAJobAccScheduleLine.HISAdditionType of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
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
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobAccScheduleLine.FieldError(HISAdditionType);
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(PSAJobAccountEntryVar, JobAccountEntryAdd);
        case JobAccScheduleLineVar.HISAdditionType of
            Enum::HISAdditionType::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Price (LCY)");
                    exit(PSAJobAccountEntryVar."Total Price (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobAccountEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobAccountEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobAccountEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobAccountEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobAccountEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobAccountEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                JobAccScheduleLineVar.FieldError(HISAdditionType);
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobLedgerEntry(var KVSPSAJobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        case KVSPSAJobAccScheduleLine.HISAdditionType of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Line Amount (LCY)");
                    exit(JobLedgerEntry."Line Amount (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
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
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobAccScheduleLine.FieldError(HISAdditionType);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccCommitmentWithAddition(var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        if JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        if JobAccScheduleLine.HISAdditionType <> Enum::HISAdditionType::Normal then
            ColValue := 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeJobAccountEntriesWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccJobAccountEntryWithAddition(AmountType: Option Quantity,Amount; var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; var ColValue: Decimal)
    begin
        case AmountType of
            AmountType::Amount:
                begin
                    if (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Cost") then
                        ColValue := GetTotalCostWithAdditionTypeJobAccountEntry(JobAccScheduleLine, JobAccountEntry);
                    if (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Price") then
                        ColValue := -GetTotalPriceWithAdditionTypeJobAccountEntry(JobAccScheduleLine, JobAccountEntry);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeJobEntriesWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccJobLedgerEntryWithAddition(AmountType: Option Quantity,Amount; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobLedgerEntry: Record "Job Ledger Entry"; var ColValue: Decimal)
    begin
        case AmountType of
            AmountType::Amount:
                begin
                    if (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Cost") then begin
                        ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobAccScheduleLine, JobLedgerEntry);
                        if JobColumnLayout."Include FA Total Cost" then begin
                            JobLedgerEntry.CalcSums("KVSPSAFA Total Cost (LCY)");
                            ColValue := ColValue + JobLedgerEntry."KVSPSAFA Total Cost (LCY)";
                        end;
                    end;
                    if (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Price") then
                        ColValue := GetTotalPriceWithAdditionTypeJobLedgerEntry(JobAccScheduleLine, JobLedgerEntry);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeTimeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccTimeCommitmentWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        if JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        if JobAccScheduleLine.HISAdditionType <> Enum::HISAdditionType::Normal then
            ColValue := 0;
    end;
}