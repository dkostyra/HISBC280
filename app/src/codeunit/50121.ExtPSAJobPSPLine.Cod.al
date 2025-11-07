codeunit 50121 HISExtPSAJobPSPLine
{
    internal procedure DetailedBudgetIntoPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine; var TotalCostLCY: Decimal; var TotalPriceLCY: Decimal; var TotalLineDiscountLCY: Decimal; var TotalPriceICY: Decimal; var TotalLineDiscountICY: Decimal)
    var
        TotalValuesBudgetLine: Query HISTotalValuesBudgetLine;
    begin
        TotalCostLCY := 0;
        TotalPriceLCY := 0;
        TotalPriceICY := 0;
        TotalLineDiscountLCY := 0;
        TotalLineDiscountICY := 0;

        TotalValuesBudgetLine.SetRange(Job_No_, PSAJobPSPLineVar."Job No.");
        TotalValuesBudgetLine.SetRange(Job_Budget_Name, PSAJobPSPLineVar."Job Budget Name");
        TotalValuesBudgetLine.SetRange(Version_No_, PSAJobPSPLineVar."Version No.");
        TotalValuesBudgetLine.SetRange(PSP_Line_No_, PSAJobPSPLineVar."Line No.");
        if PSAJobPSPLineVar."Date Filter" <> 0D then
            TotalValuesBudgetLine.SetRange(Date_Filter, PSAJobPSPLineVar."Date Filter");

        TotalValuesBudgetLine.Open();
        while TotalValuesBudgetLine.Read() do begin
            TotalCostLCY += TotalValuesBudgetLine.Total_Cost__LCY_;
            TotalPriceLCY += TotalValuesBudgetLine.Total_Price__LCY_;
            TotalPriceICY += TotalValuesBudgetLine.Total_Price__ICY_;
            TotalLineDiscountLCY += TotalValuesBudgetLine.Line_Discount_Amount__LCY_;
            TotalLineDiscountICY += TotalValuesBudgetLine.Line_Discount_Amount__ICY_;
        end;
    end;

    internal procedure GetEndingDate(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine) EndingDateRetValue: Date
    var
        JobLoc: Record Job;
        ConfMgt: Codeunit "Confirm Management";
        ConfLabel: Label 'Ending Date of Project %1 is older than today. Do you want to continue?';
        ErrLabel: Label 'Ending Date of Project %1 must be greater or equal today';
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        EndingDateRetValue := JobLoc."Ending Date";
        if EndingDateRetValue < Today then
            //if ConfMgt.GetResponseOrDefault(StrSubstNo(ConfLabel, JobLoc."No."), true) then
            if Confirm(ConfLabel, true) then
                EndingDateRetValue := Today
            else
                Error(ErrLabel, JobLoc."No.");
    end;

    internal procedure GetStartingDate(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine) StartingDateRetVAl: Date
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        StartingDateRetVAl := Today;
        if JobLoc."Starting Date" > StartingDateRetVAl then
            StartingDateRetVAl := JobLoc."Starting Date";
    end;

    internal procedure IsPostingInQuoteAllowed(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        exit(JobLoc."HISJob Posting in Quote")
    end;

    internal procedure TransferDetailedBudgetQty(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        BudgetLines: Record "KVSPSA Job Budget Line";
        TransferQty: Boolean;
        Qty: Decimal;
        SalesQty: Decimal;
    begin
        BudgetLines.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        BudgetLines.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        BudgetLines.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        BudgetLines.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        BudgetLines.SetRange("HISBudget Calculation", true);

        SalesQty := 0;
        Qty := 0;
        TransferQty := true;
        if BudgetLines.FindSet(false) then begin
            repeat
                if ((BudgetLines.Type = BudgetLines.Type::Resource) or
                    (BudgetLines.Type = BudgetLines.Type::"Group (Resource)")) and
                   (BudgetLines."Unit of Measure Code" = PSAJobPSPLineVar."Unit of Measure Code") and
                   (BudgetLines.KVSPSAInvoicUnitOfMeasureCode = PSAJobPSPLineVar.KVSPSAInvoicUnitOfMeasureCode)
                then begin
                    BudgetLines.CalcFields(Quantity, "Invoicing Quantity");
                    Qty := Qty + BudgetLines.Quantity;
                    SalesQty := SalesQty + BudgetLines."Invoicing Quantity";
                end else
                    TransferQty := false;
            until not TransferQty or (BudgetLines.Next() = 0);

            if TransferQty then begin
                PSAJobPSPLineVar.Validate(Quantity, Qty);
                if not PSAJobPSPLineVar."Sales Budget Blocked" and not PSAJobPSPLineVar."Manual Invoicing Quantity" then
                    PSAJobPSPLineVar.Validate("Invoicing Quantity", SalesQty);
            end else begin
                PSAJobPSPLineVar.Validate(Quantity, 1);
                if not PSAJobPSPLineVar."Sales Budget Blocked" and not PSAJobPSPLineVar."Manual Invoicing Quantity" then
                    PSAJobPSPLineVar.Validate("Invoicing Quantity", 1);
            end;

        end else begin
            PSAJobPSPLineVar.Validate(Quantity, 0);
            if not PSAJobPSPLineVar."Sales Budget Blocked" then
                PSAJobPSPLineVar.Validate("Invoicing Quantity", 0);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterFillSumLinesForPage, '', false, false)]
    local procedure AddHISFieldsOnAfterFillSumLinesForPage(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.HISCommitmentWithOHLvl1LCY := JobPSPLine.HISSubtotalCommitWithOHL1LCY;
        JobPSPLine.HISCommitmentWithOHLvl2LCY := JobPSPLine.HISSubtotalCommitwithOHL2LCY;
        JobPSPLine.HISPSPTotalCostWithOhL1LCY := JobPSPLine.HISSubtPSPTotalCostwOhL1LCY;
        JobPSPLine.HISPSPTotalCostWithOhL2LCY := JobPSPLine.HISSubtPSPTotalCostwOhL2LCY;
        JobPSPLine.HISBudgetTotalCostWithOhL1LCY := JobPSPLine.HISSubtBudgTotalCostwOhL1LCY;
        JobPSPLine.HISBudgetTotalCostWithOhL2LCY := JobPSPLine.HISSubtBudgTotalCostwOhL2LCY;
        JobPSPLine.HISUsageTotalCostWithOhL1LCY := JobPSPLine.HISSubtUsgTotalCostwOhL1LCY;
        JobPSPLine.HISUsageTotalCostWithOhL2LCY := JobPSPLine.HISSubtUsgTotalCostwOhL2LCY;
        JobPSPLine.HISFCTotalCostWithOhL1LCY := JobPSPLine.HISSubtFCTotalCostwOhL1LCY;
        JobPSPLine.HISFCTotalCostWithOhL2LCY := JobPSPLine.HISSubtFCTotalCostwOhL2LCY;
        JobPSPLine.HISQuantityFC := JobPSPLine.HISSubtotalQuantityFC;
        JobPSPLine.HISTotalCostLCYFC := JobPSPLine.HISSubtotalTotalCostLCYFC;
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnBeforeTransferBudgetQty, '', false, false)]
    local procedure CallOwnTransferImplementation(var JobPSPLine: Record KVSPSAJobPSPLine; var IsHandled: Boolean)
    var
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        if JobPSPLine."HISDiffer. Budget Calculation" then begin
            TransferDetailedBudgetQty(JobPSPLine);
            IsHandled := true;
        end;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterInitNewRecord, '', false, false)]
    local procedure FillHISStartingDate(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        EndingDate: Date;
    begin
        EndingDate := JobPSPLine."Ending Date";
        JobPSPLine."Ending Date" := 0D;
        JobPSPLine."Starting Date" := GetStartingDate(JobPSPLine);
        JobPSPLine.Validate("Ending Date", EndingDate);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnAfterCopyPSPLineFromTemplate, '', false, false)]
    local procedure KVSPSAOnAfterCopyPSPLineFromTemplate(var JobPSPLineTemplate: Record "KVSPSA Job PSP Line Template"; var NewJobPSPLine: Record KVSPSAJobPSPLine)
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if JobPSPLineTemplate.Type <> JobPSPLineTemplate.Type::"Work Package" then
            exit;
        if WorkPackage.Get(JobPSPLineTemplate."No.") then
            NewJobPSPLine."Sales Budget Blocked" := WorkPackage."HISSales Budget Blocked";
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnBeforeBudgetIntoPSPLine, '', false, false)]
    local procedure KVSPSAOnBeforeBudgetIntoPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine; var CostSum: Decimal; var DiscountSum: Decimal; var DiscountSumFCY: Decimal; var PriceSum: Decimal; var PriceSumFCY: Decimal)
    begin
        if JobPSPLine."WP-BOM in Usage" then
            exit;
        if JobPSPLine."HISDiffer. Budget Calculation" then
            DetailedBudgetIntoPSPLine(JobPSPLine, CostSum, PriceSum, DiscountSum, PriceSumFCY, DiscountSumFCY);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterTransferWorkPackageFieldToPSPLine, '', false, false)]
    local procedure TransferDifferBudgetCalculation(var JobPSPLine: Record KVSPSAJobPSPLine; WorkPackage: Record "KVSPSAWork Package")
    begin
        JobPSPLine."HISDiffer. Budget Calculation" := WorkPackage."HISDiffer. Budget Calculation";
        JobPSPLine."Work Status" := WorkPackage."HISWork Status";

        JobPSPLine.HISAddendum := WorkPackage.HISAddendum;
        // TODO HIS: an andere Stelle verlagern, wird bei Anlage PSP im Nachhinein nochmals geprüft und erzeugt Fehler
        //JobPSPLine."Sales Budget Blocked" := WorkPackage."HISSales Budget Blocked";
    end;
}
