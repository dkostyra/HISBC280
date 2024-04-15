codeunit 50036 HISJobAccSchedManagement
{
    var
        KVSPSAJobAccSchedManagement: Codeunit KVSPSAJobAccSchedManagement;

    local procedure GetTotalCostWithAdditionTypeJobLedgerEntry(var KVSPSAJobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Usage);
        case KVSPSAJobAccScheduleLine."HISAddition Type" of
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
                KVSPSAJobAccScheduleLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(PSAJobAccountEntryVar, JobAccountEntryAdd);

        case JobAccScheduleLineVar."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Cost (LCY)");
                    exit(PSAJobAccountEntryVar."Total Cost (LCY)");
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
                JobAccScheduleLineVar.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobLedgerEntry(var KVSPSAJobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        case KVSPSAJobAccScheduleLine."HISAddition Type" of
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
                KVSPSAJobAccScheduleLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(PSAJobAccountEntryVar, JobAccountEntryAdd);
        case JobAccScheduleLineVar."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Price (LCY)");
                    exit(PSAJobAccountEntryVar."Total Price (LCY)");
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
                JobAccScheduleLineVar.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetInfosFromForecastEntries(var JobAccountVar: Record "KVSPSAJob Account"; var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayoutVar: Record "KVSPSAJob Column Layout"; AccSchedName: Record "KVSPSAJob Acc. Schedule Name"): Decimal;
    var
#pragma warning disable AL0432 // TODO: - replace with rolling planning
        ForecastEntry: Record "HISJob Forecast Entry";
#pragma warning restore AL0432 // TODO: - replace with rolling planning
        C_KVS_UnsupportedCombErr: Label 'Forecast can only be calculated by column layout %1 = %2.';
    begin
        if AccSchedName."Analysis View Name" <> '' then
            exit(0);

        ForecastEntry.SetRange("Latest Version", true);
        case JobAccScheduleLineVar."Schedule Type" of
            JobAccScheduleLineVar."Schedule Type"::"Total Cost":

                if JobAccountVar.Totaling = '' then
                    ForecastEntry.SetRange("Job Account No.", JobAccountVar."No.")
                else
                    ForecastEntry.SetFilter("Job Account No.", JobAccountVar.Totaling);
            JobAccScheduleLineVar."Schedule Type"::"Total Price":

                if JobAccountVar.Totaling = '' then
                    ForecastEntry.SetRange("Sales Job Account No.", JobAccountVar."No.")
                else
                    ForecastEntry.SetFilter("Sales Job Account No.", JobAccountVar.Totaling);
        end;
        JobAccountVar.CopyFilter("Date Filter", ForecastEntry.Date);
        JobAccScheduleLineVar.CopyFilter("Job Filter", ForecastEntry."Job No.");
        JobAccScheduleLineVar.CopyFilter("Dimension 1 Filter", ForecastEntry."Shortcut Dimension 1 Code");
        JobAccScheduleLineVar.CopyFilter("Dimension 2 Filter", ForecastEntry."Shortcut Dimension 2 Code");
        ForecastEntry.FilterGroup(2);
        ForecastEntry.SetFilter("Shortcut Dimension 1 Code", KVSPSAJobAccSchedManagement.GetDimTotalingFilter(1, JobAccScheduleLineVar."Dimension 1 Totaling"));
        ForecastEntry.SetFilter("Shortcut Dimension 2 Code", KVSPSAJobAccSchedManagement.GetDimTotalingFilter(2, JobAccScheduleLineVar."Dimension 2 Totaling"));
        ForecastEntry.FilterGroup(8);
        ForecastEntry.SetFilter("Shortcut Dimension 1 Code", KVSPSAJobAccSchedManagement.GetDimTotalingFilter(1, JobColumnLayoutVar."Dimension 1 Totaling"));
        ForecastEntry.SetFilter("Shortcut Dimension 2 Code", KVSPSAJobAccSchedManagement.GetDimTotalingFilter(2, JobColumnLayoutVar."Dimension 2 Totaling"));
        ForecastEntry.FilterGroup(0);
        case JobColumnLayoutVar."Amount Type" of
            JobColumnLayoutVar."Amount Type"::Quantity:
                begin
                    JobColumnLayoutVar."Amount Type" := JobColumnLayoutVar."Amount Type"::Amount;
                    Error(C_KVS_UnsupportedCombErr, JobColumnLayoutVar.FieldCaption("Amount Type"), JobColumnLayoutVar."Amount Type");
                end;
            JobColumnLayoutVar."Amount Type"::Amount:
                begin
                    if (JobAccScheduleLineVar."Schedule Type" = JobAccScheduleLineVar."Schedule Type"::"Total Cost") then
                        case JobAccScheduleLineVar."HISAddition Type" of
                            Enum::HISAdditionType::Normal:
                                begin
                                    ForecastEntry.CalcSums("Total EAC");
                                    exit(ForecastEntry."Total EAC");
                                end;
                            Enum::HISAdditionType::"Level 1":
                                begin
                                    ForecastEntry.CalcSums("Overhead Level 1 (LCY)");
                                    exit(ForecastEntry."Overhead Level 1 (LCY)");
                                end;
                            Enum::HISAdditionType::Administration:
                                begin
                                    ForecastEntry.CalcSums("Administration Overhead (LCY)");
                                    exit(ForecastEntry."Administration Overhead (LCY)");
                                end;
                            Enum::HISAdditionType::Sales:
                                begin
                                    ForecastEntry.CalcSums("HISSales Overhead (LCY)");
                                    exit(ForecastEntry."HISSales Overhead (LCY)");
                                end;
                            Enum::HISAdditionType::Risk:
                                begin
                                    ForecastEntry.CalcSums("Risk Overhead (LCY)");
                                    exit(ForecastEntry."Risk Overhead (LCY)");
                                end;
                            Enum::HISAdditionType::Interest:
                                begin
                                    ForecastEntry.CalcSums("Interest Overhead (LCY)");
                                    exit(ForecastEntry."Interest Overhead (LCY)");
                                end;
                            Enum::HISAdditionType::"Level 2":
                                begin
                                    ForecastEntry.CalcSums("Overhead Level 2 (LCY)");
                                    exit(ForecastEntry."Overhead Level 2 (LCY)");
                                end;
                            Enum::HISAdditionType::"Total With Level 2":
                                begin
                                    ForecastEntry.CalcSums("Total Cost with Overhead (LCY)");
                                    exit(ForecastEntry."Total Cost with Overhead (LCY)");
                                end;
                            else
                                JobAccScheduleLineVar.FieldError("HISAddition Type");
                        end;
                    if (JobAccScheduleLineVar."Schedule Type" = JobAccScheduleLineVar."Schedule Type"::"Total Price") then begin
                        ForecastEntry.CalcSums("Sales Profit EAC");
                        exit(-ForecastEntry."Sales Profit EAC");
                    end;
                end;
        end;
    end;

    local procedure CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd)
    begin
        JobLedgerEntry.CopyFilter("KVSPSAJob Account No.", JobLedgerEntryAdd.JobAccountNo);
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntry.CopyFilter("KVSPSAJob No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd.PostingDate);
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd.EntryType);

        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 0);
        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 2);
        CopyDimensionFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 8);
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
        KVSPSAJobAccountEntry.CopyFilter("Job Account No.", JobAccountEntryAdd."Job Account No.");
        KVSPSAJobAccountEntry.CopyFilter("Sales Job Account No.", JobAccountEntryAdd."Sales Job Account No.");
        KVSPSAJobAccountEntry.CopyFilter(Active, JobAccountEntryAdd.Active);
        KVSPSAJobAccountEntry.CopyFilter(Date, JobAccountEntryAdd.Date);
        KVSPSAJobAccountEntry.CopyFilter("Job No.", JobAccountEntryAdd."Job No.");
        KVSPSAJobAccountEntry.CopyFilter("Job Budget Name", JobAccountEntryAdd."Job Budget Name");

        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 0);
        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 2);
        CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd, 8);
    end;

    local procedure CopyDimensionFiltersFromJobAccountEntryToJobAccountEntryAdd(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"; var JobAccountEntryAdd: Record HISJobAccountEntryAdd; FilterGroupNo: Integer)
    begin
        KVSPSAJobAccountEntry.FilterGroup := FilterGroupNo;
        JobAccountEntryAdd.FilterGroup := FilterGroupNo;
        KVSPSAJobAccountEntry.CopyFilter("Global Dimension 1 Code", JobAccountEntryAdd."Global Dimension 1 Code");
        KVSPSAJobAccountEntry.CopyFilter("Global Dimension 2 Code", JobAccountEntryAdd."Global Dimension 2 Code");
        KVSPSAJobAccountEntry.FilterGroup := 0;
        JobAccountEntryAdd.FilterGroup := 0;
    end;

    // TODO NEW PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeJobEntriesWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccJobLedgerEntryWithAddition(var AccSchedLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobLedgerEntry: Record "Job Ledger Entry"; AmountType: option Quantity,Amount; var ColValue: Decimal)
    begin
        case AmountType of
            AmountType::Amount:
                begin
                    if (AccSchedLine."Schedule Type" = AccSchedLine."Schedule Type"::"Total Cost") then begin
                        ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(AccSchedLine, JobLedgerEntry);
                        if JobColumnLayout."Include FA Total Cost" then begin
                            JobLedgerEntry.CalcSums("KVSPSAFA Total Cost (LCY)");
                            ColValue := ColValue + JobLedgerEntry."KVSPSAFA Total Cost (LCY)";
                        end;
                    end;
                    if (AccSchedLine."Schedule Type" = AccSchedLine."Schedule Type"::"Total Price") then
                        ColValue := GetTotalPriceWithAdditionTypeJobLedgerEntry(AccSchedLine, JobLedgerEntry);
                end;
        end;
    end;

    // TODO NEW PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeJobAccountEntriesWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccJobAccountEntryWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; AmountType: Option Quantity,Amount; var ColValue: Decimal)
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

    // TODO NEW PSA
    //    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccCommitmentWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        if JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        if JobAccScheduleLine."HISAddition Type" <> Enum::HISAdditionType::Normal then
            ColValue := 0;
    end;

    // TODO NEW PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeTimeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccTimeCommitmentWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        if JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        if JobAccScheduleLine."HISAddition Type" <> Enum::HISAdditionType::Normal then
            ColValue := 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterCalcJobAccByLedgerEntryTypeElse, '', false, false)]
    local procedure CalcJobAccJobForecastWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccount: Record "KVSPSAJob Account"; var ColValue: Decimal)
    var
        AccSchedName: Record "KVSPSAJob Acc. Schedule Name";
    begin
        AccSchedName.Get(JobAccScheduleLine."Schedule Name");
#pragma warning disable AL0432 // TODO: - replace with rolling planning
        if JobColumnLayout."Ledger Entry Type" = Enum::KVSPSAJobAccSchedColEntryType::HISJobForecastEntries then
#pragma warning restore AL0432 // TODO: - replace with rolling planning
            ColValue := GetInfosFromForecastEntries(JobAccount, JobAccScheduleLine, JobColumnLayout, AccSchedName);
    end;
}