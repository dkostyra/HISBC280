codeunit 50054 HISForecastCalculations
{
    internal procedure CalcForecastValues(Job: REcord Job; var ForecastOrderValueLCY: Decimal; var ForecastCostsLCY: Decimal; var ForecastResultLCY: Decimal; var ForecastResultPerc: Text; DateFilterWoStartingDate: TExt)
    var
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
    begin
        if GetJobForecast(Job, JobForecastHeader) then begin
            ForecastOrderValueLCY := CalcForecastOrderValue(JobForecastHeader);
            ForecastCostsLCY := -CalcForecastCosts(JobForecastHeader, DateFilterWoStartingDate);
            CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
        end else begin
            ForecastCostsLCY := 0;
            ForecastOrderValueLCY := 0;
            ForecastResultLCY := 0;
            ForecastResultPerc := '';
        end;
    end;

    local procedure GetJobForecast(Job: Record Job; var JobForecastHeader: Record "KVSPSAJob Forecast Header"): Boolean
    begin
        Clear(JobForecastHeader);
        JobForecastHeader.Reset();
        JobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        JobForecastHeader.SetRange("Job No.", Job."No.");
        JobForecastHeader.SetRange("Forecast Status", JobForecastHeader."Forecast Status"::Released);
        exit(JobForecastHeader.FindLast());
    end;

    local procedure CalcForecastOrderValue(var JobForecastHeader: Record "KVSPSAJob Forecast Header"): Decimal
    var
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
    begin
        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.CalcSums("Sales Profit EAC");
        exit(KVSPSAJobForecastLine."Sales Profit EAC");
    end;

    local procedure CalcForecastCosts(var JobForecastHeader: Record "KVSPSAJob Forecast Header"; DateFilterWoStartingDate: TExt): Decimal
    var
#pragma warning disable AL0432
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432
        KVSPSAJobForecastLine.CalcSums(HISFCTotalCostWithOhLCY);
        exit(KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432
    end;

    internal procedure CalcResult(SaleAmount: Decimal; CostAmount: Decimal; var Result: Decimal; var ResultPercentAsText: Text)
    var
        ResultPercentAsDecimal: Decimal;
        ValuePercTxt: Label '%1%', locked = true;
    begin
        Result := SaleAmount + CostAmount;
        if SaleAmount <> 0 then
            ResultPercentAsDecimal := Round(Result / SaleAmount * 100, 0.1)
        else
            ResultPercentAsDecimal := 0;
        ResultPercentAsText := StrSubstNo(ValuePercTxt, Format(ResultPercentAsDecimal, 0, '<Sign><Integer Thousand><Decimals,2>'));
    end;
}