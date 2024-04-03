codeunit 50121 HISExtPSAJobPSPLine
{
    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterTransferWorkPackageFieldToPSPLine, '', false, false)]
    local procedure TransferDifferBudgetCalculation(var JobPSPLine: Record KVSPSAJobPSPLine; WorkPackage: Record "KVSPSAWork Package")
    begin
        JobPSPLine."HISDiffer. Budget Calculation" := WorkPackage."HISDiffer. Budget Calculation";
        JobPSPLine."Work Status" := WorkPackage."HISWork Status";

        JobPSPLine.HISAddendum := WorkPackage.HISAddendum;

        JobPSPLine."Sales Budget Blocked" := WorkPackage."HISSales Budget Blocked";
    end;

    // TODO New PSA
    //[EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterInitNewRecord, '', false, false)]
    local procedure FillHISStartingDate(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        EndingDate: Date;
    begin
        EndingDate := JobPSPLine."Ending Date";
        JobPSPLine."Ending Date" := 0D;
        JobPSPLine."Starting Date" := GetStartingDate(JobPSPLine);
        JobPSPLine.Validate("Ending Date", EndingDate);
    end;

    internal procedure GetGenProductPostingGrp(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Code[10]
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
        ExtWorkPackageLoc: Codeunit "HISExt. Work Package";
    begin
        if (PSAJobPSPLineVar.Type <> PSAJobPSPLineVar.Type::"Work Package") or
           (PSAJobPSPLineVar."No." = '')
        then
            exit('');
        WorkPackageLoc.Get(PSAJobPSPLineVar."No.");
        exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
    end;

    internal procedure IsPostingInQuoteAllowed(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        exit(JobLoc."HISJob Posting in Quote")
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

    internal procedure GetEndingDate(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine) EndingDateRetValue: Date
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        EndingDateRetValue := JobLoc."Ending Date";
    end;

    internal procedure DetailedBudgetIntoPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine; var pCostSum: Decimal; var pPriceSum: Decimal; var pDiscountSum: Decimal; var pPriceSumFCY: Decimal; var pDiscountSumFCY: Decimal)
    var
        rBudgetEntry: Record "KVSPSA Job Budget Entry";
        rBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        // TODO Umbau auf Query.
        pCostSum := 0;
        pPriceSum := 0;
        pDiscountSum := 0;
        pPriceSumFCY := 0;
        pDiscountSumFCY := 0;

        rBudgetLine.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        rBudgetLine.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        rBudgetLine.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        rBudgetLine.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        rBudgetLine.SetRange("HISBudget Calculation", true);
        if rBudgetLine.FindSet() then
            repeat
                rBudgetEntry.Reset();
                rBudgetEntry.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
                rBudgetEntry.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
                rBudgetEntry.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
                rBudgetEntry.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
                rBudgetEntry.SetRange("Line No.", rBudgetLine."Line No.");
                rBudgetEntry.SetRange("Sales Budget", false);
                if PSAJobPSPLineVar."Date Filter" <> 0D then
                    rBudgetEntry.SetRange(Date, PSAJobPSPLineVar."Date Filter");
                if rBudgetEntry.FindSet() then
                    repeat
                        pCostSum += rBudgetEntry."Total Cost (LCY)";
                        pPriceSum += rBudgetEntry."Total Price (LCY)";
                        pDiscountSum += rBudgetEntry."Line Discount Amount (LCY)";
                        pPriceSumFCY += rBudgetEntry."Total Price (ICY)";
                        pDiscountSumFCY += rBudgetEntry."Line Discount Amount (ICY)";
                    until rBudgetEntry.Next() = 0;
            until rBudgetLine.Next() = 0;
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

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnBeforeBudgetIntoPSPLine, '', false, false)]
    local procedure KVSPSAOnBeforeBudgetIntoPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine; var CostSum: Decimal; var DiscountSum: Decimal; var DiscountSumFCY: Decimal; var PriceSum: Decimal; var PriceSumFCY: Decimal)
    begin
        if JobPSPLine."WP-BOM in Usage" then
            exit;
        if JobPSPLine."HISDiffer. Budget Calculation" then
            DetailedBudgetIntoPSPLine(JobPSPLine, CostSum, PriceSum, DiscountSum, PriceSumFCY, DiscountSumFCY);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnBeforeTransferBudgetQty, '', false, false)]
    local procedure CallOwnTransferImplementation(var JobPSPLine: Record KVSPSAJobPSPLine; var IsHandled: Boolean)
    var
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
    begin
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        if JobPSPLine."HISDiffer. Budget Calculation" then begin
            TransferDetailedBudgetQty(JobPSPLine);
            IsHandled := true;
        end;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, KVSPSAOnAfterFillSumLinesForPage, '', false, false)]
    local procedure AddHISFieldsOnAfterFillSumLinesForPage(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine."HISCommitment w OH Lvl 1 (LCY)" := JobPSPLine."HISSubtotalCommit w OH L1(LCY)";
        JobPSPLine."HISCommitment w OH Lvl 2 (LCY)" := JobPSPLine."HISSubtotalCommit w OH L2(LCY)";

        JobPSPLine."HISPSPTotalCost with Oh (LCY)" := JobPSPLine."HISSubtPSPTotal Cost w Oh(LCY)";
        JobPSPLine."HISBudgetTotalCost w Oh (LCY)" := JobPSPLine."HISSubtBudgTotalCost w Oh(LCY)";
        JobPSPLine."HISUsgTotal Cost with Oh (LCY)" := JobPSPLine."HISSubtUsgTotal Cost w Oh(LCY)";
        JobPSPLine."HISFCTotal Cost with Oh. (LCY)" := JobPSPLine."HISSubtFCTotal Cost w Oh(LCY)";
        JobPSPLine."HISQuantity FC" := JobPSPLine."HISSubtotal Quantity FC";
        JobPSPLine."HISTotal Cost (LCY) FC" := JobPSPLine."HISSubtotalTotal Cost (LCY) FC";
    end;
}
