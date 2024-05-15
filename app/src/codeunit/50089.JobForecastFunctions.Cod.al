codeunit 50089 HISJobForecastFunctions
{
    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeTransferPSPLines, '', false, false)]
    local procedure SetFilterOnBeforeTransferPSPLines(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.SetFilter("No.", '<>%1', '');
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",     KVSPSAOnAfterCalculateForecastLineHours,'', false, false)]
#pragma warning disable AL0432
    local procedure CalculateHForecastAfterCalculateForecastLineHours(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."H EAC Prev. Version" = 0 then
            JobForecastLine."H Forecast" := JobForecastLine."H Expected" - JobForecastLine."H Confirmation"
        else
            JobForecastLine."H Forecast" := JobForecastLine."H EAC Prev. Version" - JobForecastLine."H Confirmation"
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",     KVSPSAOnAfterCalculateForecastLinePC,'', false, false)]
#pragma warning disable AL0432
    local procedure CalculateHForecastAfterCalculateForecastLinePC(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."PC EAC Prev. Version" = 0 then
            JobForecastLine."PC Forecast" := JobForecastLine."PC Expected" - JobForecastLine."PC Confirmation"
        else
            JobForecastLine."PC Forecast" := JobForecastLine."PC EAC Prev. Version" - JobForecastLine."PC Confirmation"
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",     KVSPSAOnAfterCalculateForecastLineMC,'', false, false)]
#pragma warning disable AL0432
    local procedure CalculateHForecastAfterCalculateForecastLineMC(var JobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    begin
        if JobForecastLine."MC EAC Prev. Version" = 0 then
            JobForecastLine."MC Forecast" := JobForecastLine."MC Expected" - JobForecastLine."MC Confirmation"
        else
            JobForecastLine."MC Forecast" := JobForecastLine."MC EAC Prev. Version" - JobForecastLine."MC Confirmation"
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",   KVSPSAOnAfterJobBudgetLineSetFilterInGetExpectedValuesBudgetlines, '',false,false)]
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInGetExpectedValuesBudgetlines(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobPSPLine: Record KVSPSAJobPSPLine; FieldNo: Integer)
    begin
        if JobPSPLine."HISDiffer. Budget Calculation" then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",   KVSPSAOnAfterJobBudgetLineSetFilterInGetTotalPriceExpectedBudget, '',false,false)]
    local procedure HandleBudgetCalculationAfterJobBudgetLineSetFilterInGetTotalPriceExpectedBudget(var JobBudgetLine: Record "KVSPSA Job Budget Line"; JobPSPLine: Record KVSPSAJobPSPLine; FieldNo: Integer)
    begin
        if JobPSPLine."HISDiffer. Budget Calculation" then
            JobBudgetLine.SetRange("HISBudget Calculation", true);
    end;

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",   KVSPSAOnAfterJobBudgetLineSetFilterInLookupExpected, '',false,false)]
#pragma warning disable AL0432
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

    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions",   KVSPSAOnAfterJobBudgetLineSetFilterInGetUnitCostLcyHForecast, '',false,false)]
#pragma warning disable AL0432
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