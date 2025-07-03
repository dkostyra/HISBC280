#pragma warning disable AL0432
codeunit 50085 HISForecastCalcNewForecast
{
    internal procedure CalcForeCastByEffortType(Job: Record Job; EffortType: Record HISEffortType; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal; DateFilterWoStartingDate: Text)
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if not GetJobForecastPSPHeader(Job, JobPSPHeader) then
            exit;

        JobBudgetLine.SetRange("Job No.", Job."No.");
        JobBudgetLine.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        JobBudgetLine.SetRange("Version No.", JobPSPHeader."Version No.");
        JobBudgetLine.SetRange("HISEffort Type Code", EffortType.Code);
        JobBudgetLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobBudgetLine.SetAutoCalcFields(Quantity, HISBudgetTotalCostWithOhLCY);
        if JobBudgetLine.FindSet() then
            repeat
                Quantity += JobBudgetLine.Quantity;
                TotalCost += JobBudgetLine.HISBudgetTotalCostWithOhLCY;
            until JobBudgetLine.Next() = 0;

        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    internal procedure CalcForeCastSOP(var Job: Record Job; EffortRangePar: Record HISEffortRange; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal; DateFilterWoStartingDate: Text)
    var
        JobForecastPSPHeader: Record KVSPSAJobPSPHeader;
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if not GetJobForecastPSPHeader(Job, JobForecastPSPHeader) then
            exit;

        JobPSPLine.Reset();
        JobPSPLine.SetRange("Job No.", JobForecastPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobForecastPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobForecastPSPHeader."Version No.");
        JobPSPLine.SetRange("HISEffort Range Code", EffortRangePar.Code);
        JobPSPLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobPSPLine.CalcSums(Quantity, HISPSPTotalCostWithOhLCY);

        Quantity := JobPSPLine.Quantity;
        TotalCost := JobPSPLine.HISPSPTotalCostWithOhLCY;
        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    internal procedure CalcForecastValuesWithText(Job: Record Job; var ForecastOrderValueLCY: Decimal; var ForecastCostsLCY: Decimal; var ForecastResultLCY: Decimal; var ForecastResultPerc: Text; DateFilterWoStartingDate: Text; var ForecastTxt: Text)
    var
        JobForecastPSPHeader: Record KVSPSAJobPSPHeader;
        NoPreviewTxt: Label 'No Forecast';
        PreviewTxt: Label 'Forecast %1';
    begin
        if GetJobForecastPSPHeader(Job, JobForecastPSPHeader) then begin
            ForecastOrderValueLCY := CalcForecastOrderValue(JobForecastPSPHeader);
            ForecastCostsLCY := -CalcForecastCosts(JobForecastPSPHeader, DateFilterWoStartingDate);
            CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
            ForecastTxt := StrSubstNo(PreviewTxt, JobForecastPSPHeader.SystemCreatedAt);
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
        JobForecastPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        if JobAccNoPar = '' then
            exit(0);

        if not GetJobForecastPSPHeader(Job, JobForecastPSPHeader) then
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

    local procedure CalcForecastCosts(var JobForecastPSPHeader: Record KVSPSAJobPSPHeader; DateFilterWoStartingDate: Text): Decimal
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine.Reset();
        JobPSPLine.SetRange("Job No.", JobForecastPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobForecastPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobForecastPSPHeader."Version No.");
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
        JobPSPLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobPSPLine.CalcSums(HISPSPTotalCostWithOhLCY);
        exit(JobPSPLine."Total Cost (LCY)");
    end;

    local procedure CalcForecastOrderValue(var JobForecastPSPHeader: Record KVSPSAJobPSPHeader): Decimal
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine.Reset();
        JobPSPLine.SetRange("Job No.", JobForecastPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobForecastPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobForecastPSPHeader."Version No.");
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
        JobPSPLine.CalcSums("Total Price (ICY)");
        exit(JobPSPLine."Total Price (ICY)");
    end;

    local procedure CalcInternalAccountingFromForecastEntry(JobNoPar: Code[20]; JobAccNoFilterPar: Text; DateFilterWoStartingDate: Text): Decimal
    var
        JobAccountEntry: Record "KVSPSA Job Account Entry";
    begin
        JobAccountEntry.Reset();
        JobAccountEntry.SetCurrentKey("Job No.", "Job Account No.");
        JobAccountEntry.SetRange("Job No.", JobNoPar);
        JobAccountEntry.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobAccountEntry.SetFilter(Date, DateFilterWoStartingDate);
        JobAccountEntry.CalcSums(HISTotalCostLCYwithOH);
        exit(-JobAccountEntry.HISTotalCostLCYwithOH);
    end;

    local procedure GetJobForecastPSPHeader(Job: Record Job; var JobForecastPSPHeader: Record KVSPSAJobPSPHeader): Boolean
    var
        JobsSetup: Record "Jobs Setup";
    begin
        Clear(JobForecastPSPHeader);
        JobForecastPSPHeader.Reset();
        JobsSetup.Get();
        JobForecastPSPHeader.SetRange("Job No.", Job."No.");

        case JobsSetup."HIS Forecast Value Version" of
            JobsSetup."HIS Forecast Value Version"::"Active Version":
                JobForecastPSPHeader.SetRange(Active, true);
            JobsSetup."HIS Forecast Value Version"::"Origin Budget":
                FindAndFilterOriginVersion(JobForecastPSPHeader);
            JobsSetup."HIS Forecast Value Version"::"Previous Version":
                exit(FindAndFilterPrevVersion(JobForecastPSPHeader));
        end;

        exit(JobForecastPSPHeader.FindFirst());
    end;

    local procedure FindAndFilterOriginVersion(var JobForecastPSPHeader: Record KVSPSAJobPSPHeader)
    begin
        JobForecastPSPHeader.SetRange("Origin Budget", true);
    end;

    local procedure FindAndFilterPrevVersion(var JobForecastPSPHeader: Record KVSPSAJobPSPHeader): Boolean
    begin
        JobForecastPSPHeader.SetRange(Active, true);
        JobForecastPSPHeader.FindFirst();
        exit(JobForecastPSPHeader.Next(-1) <> 0);
    end;

    local procedure GetOverHeadFactor(JobBudgetEntry: Record "KVSPSA Job Budget Entry"): Decimal
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        JobBudgetLine.Get(JobBudgetEntry."Job No.", JobBudgetEntry."Job Budget Name", JobBudgetEntry."Version No.", JobBudgetEntry."PSP Line No.", JobBudgetEntry."Line No.");
        if JobBudgetLine."Total Cost (LCY)" <> 0 then
            exit(JobBudgetLine.HISBudgetTotalCostWithOhLCY / JobBudgetLine."Total Cost (LCY)");

        exit(1);
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSAUpdateJobAccountEntries, OnBeforeInsertToBufferFromPSP, '', false, false)]
    local procedure FillOverHeaderOnBeforeInsertToBufferFromPSP(JobPSPLine: Record KVSPSAJobPSPLine; var JobAccountEntry: Record "KVSPSA Job Account Entry")
    begin
        JobAccountEntry.HISTotalCostLCYwithOH := JobPSPLine.HISPSPTotalCostWithOhLCY;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSAUpdateJobAccountEntries, OnBeforeInsertToBufferFromBudgetEntry, '', false, false)]
    local procedure FillOverHeaderOnBeforeInsertToBufferFromBudgetEntry(JobBudgetEntry: Record "KVSPSA Job Budget Entry"; var JobAccountEntry: Record "KVSPSA Job Account Entry"; IsCost: Boolean)
    begin
        if not IsCost then
            exit;

        JobAccountEntry.HISTotalCostLCYwithOH := JobAccountEntry."Total Cost (LCY)" * GetOverHeadFactor(JobBudgetEntry);
    end;
}