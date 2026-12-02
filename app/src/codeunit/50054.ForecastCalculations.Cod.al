#pragma warning disable AL0432
codeunit 50054 HISForecastCalculations
{
    /*
    internal procedure CalcForeCastByEffortType(Job: Record Job; EffortType: Record HISEffortType; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal; DateFilterWoStartingDate: Text)
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if not GetJobForecast(Job, JobForecastHeader) then
            exit;

        JobForecastDetailLine.Reset();
        JobForecastDetailLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastDetailLine.SetRange(EffortTypeCode, EffortType.Code);
        JobForecastDetailLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobForecastDetailLine.CalcSums("H EAC", FCTotalCostWithOhLCY);
        Quantity := JobForecastDetailLine."H EAC";
        TotalCost := JobForecastDetailLine.FCTotalCostWithOhLCY;
        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    internal procedure CalcForeCastSOP(var Job: Record Job; EffortRangePar: Record HISEffortRange; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal; DateFilterWoStartingDate: Text)
    var
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if not GetJobForecast(Job, JobForecastHeader) then
            exit;

        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(HISEffortRangeCode, EffortRangePar.Code);
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        KVSPSAJobForecastLine.CalcSums("H EAC", HISFCTotalCostWithOhLCY);

        Quantity := KVSPSAJobForecastLine."H EAC";
        TotalCost := KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY;
        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    internal procedure CalcForecastValues(Job: Record Job; var ForecastOrderValueLCY: Decimal; var ForecastCostsLCY: Decimal; var ForecastResultLCY: Decimal; var ForecastResultPerc: Text; DateFilterWoStartingDate: Text)
    var
        EmptyForecastText: Text;
    begin
        CalcForecastValuesWithText(Job, ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc, DateFilterWoStartingDate, EmptyForecastText)
    end;

    internal procedure CalcForecastValuesWithText(Job: Record Job; var ForecastOrderValueLCY: Decimal; var ForecastCostsLCY: Decimal; var ForecastResultLCY: Decimal; var ForecastResultPerc: Text; DateFilterWoStartingDate: Text; var ForecastTxt: Text)
    var
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        NoPreviewTxt: Label 'No Forecast';
        PreviewTxt: Label 'Forecast %1';
    begin
        if GetJobForecast(Job, JobForecastHeader) then begin
            ForecastOrderValueLCY := CalcForecastOrderValue(JobForecastHeader);
            ForecastCostsLCY := -CalcForecastCosts(JobForecastHeader, DateFilterWoStartingDate);
            CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
            ForecastTxt := StrSubstNo(PreviewTxt, JobForecastHeader."Release Date");
        end else begin
            ForecastCostsLCY := 0;
            ForecastOrderValueLCY := 0;
            ForecastResultLCY := 0;
            ForecastResultPerc := '';
            ForecastTxt := NoPreviewTxt;
        end;
    end;

    internal procedure CalcInternalAccountingForecast(Job: Record Job; JobAccNoPar: Code[20]; DateFilterWoStartingDate: Text): Decimal
    var
        JobAccountLoc: Record "KVSPSAJob Account";
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
    begin
        if JobAccNoPar = '' then
            exit(0);

        if not GetJobForecast(Job, JobForecastHeader) then
            exit;

        JobAccountLoc.Get(JobAccNoPar);
        case JobAccountLoc."Account Type" of
            JobAccountLoc."Account Type"::Posting:
                exit(CalcInternalAccountingFromForecastEntry(Job."No.", JobAccountLoc."No.", DateFilterWoStartingDate));
            JobAccountLoc."Account Type"::"End-Total", JobAccountLoc."Account Type"::Total:
                begin
                    JobAccountLoc.TestField(Totaling);
                    exit(CalcInternalAccountingFromForecastEntry(Job."No.", JobAccountLoc.Totaling, DateFilterWoStartingDate));
                end;
            else
                JobAccountLoc.FieldError("Account Type");
        end;
    end;

    internal procedure CalcPriceByQtyTotal(QtyPar: Decimal; TotalPar: Decimal; var UnitVar: Decimal)
    begin
        if QtyPar <> 0 then
            UnitVar := TotalPar / QtyPar
        else
            UnitVar := 0;
        UnitVar := Round(UnitVar, 0.01);
    end;

    internal procedure CalcResult(SaleAmount: Decimal; CostAmount: Decimal; var Result: Decimal; var ResultPercentAsText: Text)
    var
        ResultPercentAsDecimal: Decimal;
        ValuePercTxt: Label '%1%', Locked = true;
    begin
        Result := SaleAmount + CostAmount;
        if SaleAmount <> 0 then
            ResultPercentAsDecimal := Round(Result / SaleAmount * 100, 0.1)
        else
            ResultPercentAsDecimal := 0;
        ResultPercentAsText := StrSubstNo(ValuePercTxt, Format(ResultPercentAsDecimal, 0, '<Sign><Integer Thousand><Decimals,2>'));
    end;

    local procedure CalcForecastCosts(var JobForecastHeader: Record "KVSPSAJob Forecast Header"; DateFilterWoStartingDate: Text): Decimal
    var
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
    begin
        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        KVSPSAJobForecastLine.CalcSums(HISFCTotalCostWithOhLCY);
        exit(KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY);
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

    local procedure CalcInternalAccountingFromForecastEntry(JobNoPar: Code[20]; JobAccNoFilterPar: Text; DateFilterWoStartingDate: Text): Decimal
    var
        JobForecastEntry: Record HISJobForecastEntry;
    begin
        JobForecastEntry.Reset();
        JobForecastEntry.SetCurrentKey("Job No.", "Job Account No.");
        JobForecastEntry.SetRange("Job No.", JobNoPar);
        JobForecastEntry.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobForecastEntry.SetFilter(Date, DateFilterWoStartingDate);
        JobForecastEntry.CalcSums(TotalCostWithOverheadLCY);
        exit(-JobForecastEntry.TotalCostWithOverheadLCY);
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
    */
}