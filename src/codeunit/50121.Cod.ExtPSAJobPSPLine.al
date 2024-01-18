codeunit 50121 "HISExt. PSA Job PSP Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-15  stw     39           Created from different tasks
    //                                       - 50800 "Outline Agreement Performance" Boolean
    //                                       - 50801 "Outline Agreement No." (Code 20)
    //                                       New Key Outline Agreement No.,Active, With SIFT Total Price (LCY)
    //                         51           New Fields
    //                                      - Addendum (Boolean)
    //                                      - Effort Range Code
    //                         50           New Fields
    //                                       - 50600 Quantity FC (Decimal)
    //                                       - 50601 Total Cost (LCY) FC (Decimal)
    //                                       - 50602 Total Price (LCY) FC (Decimal)
    //                                      "Job Progress %" not editable
    //                         54           Add Several new Fields for Additions
    //                         76           Add several Subtotals for Forecast- and Total OVerhead-Values
    //                         77           Decimalplaces 2:2 for job Progress
    //                         75           Set UpdateSalesPriceLCY to global
    //                         102          Setup "Posting in Quote per Job"
    //                         96           New Field Commitment w OH Lvl 2 (incl Subtotal)
    //                         108          Fill Starting Date with Actual Month-Date
    //                         139          Get Addendum from Work Package
    //                         112          Get Job Specific Addition Rates
    //                         153          Extend Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         819          Allow All Users to transfer the values from budget to psp
    //                         957          Regard Indirect Cost from Item
    // 001 2022-11-07  stw                  Extend No. of Work status on check work status in compare to work package


    trigger OnRun()
    begin
    end;

    var
        C_KVS_WorkStatusErr: Label 'You are not allowed to use Work Status %1, because Work Package has Status %2.';

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Work Status', false, false)]
    local procedure CheckWorkStatusBeforeValidateWorkStatus(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        // HIS321.DAKO++
        CheckWorkStatus(Rec);
        // HIS321.DAKO--
    end;

    [Scope('Internal')]
    procedure GetGenProductPostingGrp(var PSAJobPSPLineVar: Record "PSA Job PSP Line"): Code[10]
    var
        WorkPackageLoc: Record "Work Package";
        ExtWorkPackageLoc: Codeunit "Ext. Work Package";
    begin
        if (PSAJobPSPLineVar.Type <> PSAJobPSPLineVar.Type::"Work Package") or
           (PSAJobPSPLineVar."No." = '')
        then begin
            exit('');
        end;
        WorkPackageLoc.Get(PSAJobPSPLineVar."No.");
        exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
    end;

    [Scope('Internal')]
    procedure IsPostingInQuoteAllowed(var PSAJobPSPLineVar: Record "PSA Job PSP Line"): Boolean
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        exit(JobLoc."Job Posting in Quote")
    end;

    [Scope('Internal')]
    procedure GetStartingDate(var PSAJobPSPLineVar: Record "PSA Job PSP Line") StartingDateRetVAl: Date
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        StartingDateRetVAl := Today;
        if JobLoc."Starting Date" > StartingDateRetVAl then begin
            StartingDateRetVAl := JobLoc."Starting Date";
        end;
    end;

    [Scope('Internal')]
    procedure GetEndingDate(var PSAJobPSPLineVar: Record "PSA Job PSP Line") EndingDateRetValue: Date
    var
        JobLoc: Record Job;
    begin
        PSAJobPSPLineVar.TestField("Job No.");
        JobLoc.Get(PSAJobPSPLineVar."Job No.");
        EndingDateRetValue := JobLoc."Ending Date";
    end;

    local procedure CheckWorkStatus(pPSPLine: Record "PSA Job PSP Line")
    var
        rWorkPackage: Record "Work Package";
    begin
        // HIS321.DAKO++
        if pPSPLine.Type <> pPSPLine.Type::"Work Package" then
            exit;
        if not rWorkPackage.Get(pPSPLine."No.") then
            exit;
        case rWorkPackage."Work Status" of
            rWorkPackage."Work Status"::open:
                begin
                    if not (pPSPLine."Work Status" in [pPSPLine."Work Status"::open, pPSPLine."Work Status"::finished, pPSPLine."Work Status"::canceled]) then
                        Error(C_KVS_WorkStatusErr, pPSPLine."Work Status", rWorkPackage."Work Status");
                end;
            rWorkPackage."Work Status"::"in progress":
                begin
                    if not (pPSPLine."Work Status" in [pPSPLine."Work Status"::"in progress", pPSPLine."Work Status"::finished, pPSPLine."Work Status"::canceled]) then
                        Error(C_KVS_WorkStatusErr, pPSPLine."Work Status", rWorkPackage."Work Status");
                end;
        end; //CASE
        // HIS321.DAKO--
    end;

    [Scope('Internal')]
    procedure DetailedBudgetIntoPSPLine(var PSAJobPSPLineVar: Record "PSA Job PSP Line"; var pCostSum: Decimal; var pPriceSum: Decimal; var pDiscountSum: Decimal; var pPriceSumFCY: Decimal; var pDiscountSumFCY: Decimal)
    var
        rBudgetEntry: Record "PSA Job Budget Entry";
        rBudgetLine: Record "PSA Job Budget Line";
    begin
        // HIS301.DAKO++
        pCostSum := 0;
        pPriceSum := 0;
        pDiscountSum := 0;
        pPriceSumFCY := 0;
        pDiscountSumFCY := 0;

        rBudgetLine.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        rBudgetLine.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        rBudgetLine.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        rBudgetLine.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        rBudgetLine.SetRange("Budget Calculation", true);
        if rBudgetLine.FindSet then begin
            repeat
                rBudgetEntry.Reset;
                rBudgetEntry.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
                rBudgetEntry.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
                rBudgetEntry.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
                rBudgetEntry.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
                rBudgetEntry.SetRange("Line No.", rBudgetLine."Line No.");
                rBudgetEntry.SetRange("Sales Budget", false);
                if PSAJobPSPLineVar."Date Filter" <> 0D then
                    rBudgetEntry.SetRange(Date, PSAJobPSPLineVar."Date Filter");
                if rBudgetEntry.FindSet then
                    repeat
                        pCostSum += rBudgetEntry."Total Cost (LCY)";
                        pPriceSum += rBudgetEntry."Total Price (LCY)";
                        pDiscountSum += rBudgetEntry."Line Discount Amount (LCY)";
                        pPriceSumFCY += rBudgetEntry."Total Price (ICY)";
                        pDiscountSumFCY += rBudgetEntry."Line Discount Amount (ICY)";
                    until rBudgetEntry.Next = 0;
            until rBudgetLine.Next = 0;
        end;
        // HIS301.DAKO--
    end;

    [Scope('Internal')]
    procedure TransferDetailedBudgetQty(var PSAJobPSPLineVar: Record "PSA Job PSP Line")
    var
        BudgetLines: Record "PSA Job Budget Line";
        SalesQty: Decimal;
        Qty: Decimal;
        TransferQty: Boolean;
    begin
        // HIS301.DAKO++
        BudgetLines.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        BudgetLines.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        BudgetLines.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        BudgetLines.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        BudgetLines.SetRange("Budget Calculation", true);

        SalesQty := 0;
        Qty := 0;
        TransferQty := true;
        if BudgetLines.FindSet(false, false) then begin
            repeat
                if ((BudgetLines.Type = BudgetLines.Type::Resource) or
                    (BudgetLines.Type = BudgetLines.Type::"Group (Resource)")) and
                   (BudgetLines."Unit of Measure Code" = PSAJobPSPLineVar."Unit of Measure Code") and
                   (BudgetLines."Invoicing Unit of Measure Code" = PSAJobPSPLineVar."Invoicing Unit of Measure Code")
                then begin
                    BudgetLines.CalcFields(Quantity, "Invoicing Quantity");
                    Qty := Qty + BudgetLines.Quantity;
                    SalesQty := SalesQty + BudgetLines."Invoicing Quantity";
                end else
                    TransferQty := false;
            until not TransferQty or (BudgetLines.Next = 0);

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
        // HIS301.DAKO--
    end;
}

