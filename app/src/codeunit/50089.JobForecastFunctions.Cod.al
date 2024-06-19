codeunit 50089 HISJobForecastFunctions
{
#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeTransferPSPLines, '', false, false)]
#pragma warning restore AL0432
    local procedure SetFilterOnBeforeTransferPSPLines(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.SetFilter("No.", '<>%1', '');
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterCalculateJobForecastLineHoursBeforeSetZeroIfNegative, '', false, false)]
    local procedure CalculateHForecastAfterCalculateForecastLineHours(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."H EAC Prev. Version" = 0 then
            JobForecastLine."H Forecast" := JobForecastLine."H Expected" - JobForecastLine."H Confirmation"
        else
            JobForecastLine."H Forecast" := JobForecastLine."H EAC Prev. Version" - JobForecastLine."H Confirmation"
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterCalculateJobForecastLinePCBeforeSetZeroIfNegative, '', false, false)]
    local procedure CalculateHForecastAfterCalculateForecastLinePC(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."PC EAC Prev. Version" = 0 then
            JobForecastLine."PC Forecast" := JobForecastLine."PC Expected" - JobForecastLine."PC Confirmation"
        else
            JobForecastLine."PC Forecast" := JobForecastLine."PC EAC Prev. Version" - JobForecastLine."PC Confirmation"
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterCalculateJobForecastLineMCBeforeSetZeroIfNegative, '', false, false)]
    local procedure CalculateHForecastAfterCalculateForecastLineMC(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."MC EAC Prev. Version" = 0 then
            JobForecastLine."MC Forecast" := JobForecastLine."MC Expected" - JobForecastLine."MC Confirmation"
        else
            JobForecastLine."MC Forecast" := JobForecastLine."MC EAC Prev. Version" - JobForecastLine."MC Confirmation"
    end;
#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterJobBudgetLineSetFilterInGetExpectedValuesBudgetLines, '', false, false)]
#pragma warning restore AL0432
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInGetExpectedValuesBudgetlines(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobPSPLine: Record KVSPSAJobPSPLine; FieldNo: Integer)
    begin
        if JobPSPLine."HISDiffer. Budget Calculation" then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterJobBudgetLineSetFilterInGetTotalPriceExpectedBudget, '', false, false)]
#pragma warning restore AL0432
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInGetTotalPriceExpectedBudget(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobPSPLine: Record KVSPSAJobPSPLine; FieldNo: Integer)
    begin
        if JobPSPLine."HISDiffer. Budget Calculation" then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterJobBudgetLineSetFilterInLookupExpected, '', false, false)]
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInLookupExpected(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobForecastLine: Record "KVSPSAJob Forecast Line"; FieldNo: Integer)
#pragma warning restore AL0432
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if KVSPSAJobPSPLine.Get(JobForecastLine."Job No.", JobForecastLine."Job Budget Name", JobForecastLine."PSP Version No.", JobForecastLine."PSP Line No.") and
           KVSPSAJobPSPLine."HISDiffer. Budget Calculation"
        then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterJobBudgetLineSetFilterInGetUnitCostLcyHForecast, '', false, false)]
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInGetUnitCostLcyHForecast(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobForecastLine: Record "KVSPSAJob Forecast Line");
#pragma warning restore AL0432
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if KVSPSAJobPSPLine.Get(JobForecastLine."Job No.", JobForecastLine."Job Budget Name", JobForecastLine."PSP Version No.", JobForecastLine."PSP Line No.") and
           KVSPSAJobPSPLine."HISDiffer. Budget Calculation"
        then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;
}