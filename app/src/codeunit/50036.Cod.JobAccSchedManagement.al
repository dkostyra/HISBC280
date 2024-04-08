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
            KVSPSAJobAccScheduleLine."HISAddition Type"::Normal:
                begin
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 1 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobLedgerEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISSales Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISRisk Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISInterest Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 2 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 2 (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                KVSPSAJobAccScheduleLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    begin
        case JobAccScheduleLineVar."HISAddition Type" of
            JobAccScheduleLineVar."HISAddition Type"::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Cost (LCY)");
                    exit(PSAJobAccountEntryVar."Total Cost (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Level 1":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Administration:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Sales:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISSales Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Risk:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISRisk Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Interest:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISInterest Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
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
            KVSPSAJobAccScheduleLine."HISAddition Type"::Normal:
                begin
                    JobLedgerEntry.CalcSums("Line Amount (LCY)");
                    exit(JobLedgerEntry."Line Amount (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Level 1":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 1 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(JobLedgerEntryAdd."HISAdministrationOverhead(LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums("HISSales Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISSales Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums("HISRisk Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISRisk Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums("HISInterest Overhead (LCY)");
                    exit(JobLedgerEntryAdd."HISInterest Overhead (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("Overhead Level 2 (LCY)");
                    exit(JobLedgerEntryAdd."Overhead Level 2 (LCY)");
                end;
            KVSPSAJobAccScheduleLine."HISAddition Type"::"Total With Level 2":
                begin
                    JobLedgerEntryAdd.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)");
                end;
            else
                KVSPSAJobAccScheduleLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var JobAccScheduleLineVar: Record "KVSPSAJob Acc. Schedule Line"; var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry"): Decimal;
    begin
        case JobAccScheduleLineVar."HISAddition Type" of
            JobAccScheduleLineVar."HISAddition Type"::Normal:
                begin
                    PSAJobAccountEntryVar.CalcSums("Total Price (LCY)");
                    exit(PSAJobAccountEntryVar."Total Price (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Level 1":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 1 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Administration:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISAdministrationOverhead(LCY)");
                    exit(PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Sales:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISSales Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISSales Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Risk:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISRisk Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISRisk Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::Interest:
                begin
                    PSAJobAccountEntryVar.CalcSums("HISInterest Overhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISOverhead Level 2 (LCY)");
                    exit(PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)");
                end;
            JobAccScheduleLineVar."HISAddition Type"::"Total With Level 2":
                begin
                    PSAJobAccountEntryVar.CalcSums("HISTotalCostwithOverhead (LCY)");
                    exit(PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)");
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
                            JobAccScheduleLineVar."HISAddition Type"::Normal:
                                begin
                                    ForecastEntry.CalcSums("Total EAC");
                                    exit(ForecastEntry."Total EAC");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::"Level 1":
                                begin
                                    ForecastEntry.CalcSums("Overhead Level 1 (LCY)");
                                    exit(ForecastEntry."Overhead Level 1 (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::Administration:
                                begin
                                    ForecastEntry.CalcSums("Administration Overhead (LCY)");
                                    exit(ForecastEntry."Administration Overhead (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::Sales:
                                begin
                                    ForecastEntry.CalcSums("HISSales Overhead (LCY)");
                                    exit(ForecastEntry."HISSales Overhead (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::Risk:
                                begin
                                    ForecastEntry.CalcSums("Risk Overhead (LCY)");
                                    exit(ForecastEntry."Risk Overhead (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::Interest:
                                begin
                                    ForecastEntry.CalcSums("Interest Overhead (LCY)");
                                    exit(ForecastEntry."Interest Overhead (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::"Level 2":
                                begin
                                    ForecastEntry.CalcSums("Overhead Level 2 (LCY)");
                                    exit(ForecastEntry."Overhead Level 2 (LCY)");
                                end;
                            JobAccScheduleLineVar."HISAddition Type"::"Total With Level 2":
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
        JobLedgerEntry.CopyFilter("KVSPSAJob Account No.", JobLedgerEntryAdd."KVSPSAJob Account No.");
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd."Job No.");
        JobLedgerEntry.CopyFilter("KVSPSAJob No.", JobLedgerEntryAdd."Job No.");
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd."Posting Date");
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd."Entry Type");

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 0);
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 2);
        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd, 8);
    end;

    local procedure CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd; FilterGroupNo: Integer)
    begin
        JobLedgerEntry.FilterGroup := FilterGroupNo;
        JobLedgerEntryAdd.FilterGroup := FilterGroupNo;
        JobLedgerEntry.CopyFilter("Global Dimension 1 Code", JobLedgerEntryAdd."Global Dimension 1 Code");
        JobLedgerEntry.CopyFilter("Global Dimension 2 Code", JobLedgerEntryAdd."Global Dimension 2 Code");
        JobLedgerEntry.FilterGroup := 0;
        JobLedgerEntryAdd.FilterGroup := 0;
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
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeJobAccountEntriesWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccJobAccountEntryWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        CASE AmountType OF
            AmountType::Amount:
                BEGIN
                    IF (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Cost") THEN
                        ColValue := GetTotalCostWithAdditionTypeJobAccountEntry(JobAccScheduleLine, JobAccountEntry);
                    IF (JobAccScheduleLine."Schedule Type" = JobAccScheduleLine."Schedule Type"::"Total Price") THEN
                        ColValue := -GetTotalPriceWithAdditionTypeJobAccountEntry(JobAccScheduleLine, JobAccountEntry);
                END;
        END;
    end;

    // TODO NEW PSA
    //    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccCommitmentWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        IF JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        IF JobAccScheduleLine."HISAddition Type" <> JobAccScheduleLine."HISAddition Type"::Normal THEN
            ColValue := 0;
    end;

    // TODO NEW PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobAccSchedManagement, KVSPSAOnAfterAmountTypeTimeCommitmentWithoutAnalysisViewInCalcJobAcc, '', false, false)]
    local procedure CalcJobAccTimeCommitmentWithAddition(var JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line"; var JobColumnLayout: Record "KVSPSAJob Column Layout"; var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry; AmountType: Option Quantity,Amount; var ColValue: Decimal)
    begin
        if JobColumnLayout."Amount Type" <> JobColumnLayout."Amount Type"::Amount then
            exit;
        IF JobAccScheduleLine."Schedule Type" <> JobAccScheduleLine."Schedule Type"::"Total Cost" then
            exit;
        IF JobAccScheduleLine."HISAddition Type" <> JobAccScheduleLine."HISAddition Type"::Normal THEN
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