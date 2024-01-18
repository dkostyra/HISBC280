page 50037 "HISAdvance Planning List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 HIS     22-05-18    DAKO    Merge        New DEU Caption for "Date of Invoice"

    Caption = 'Advance Planning';
    DataCaptionFields = "Source Type", "Source No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Advance Planning Entry";
    SourceTableView = SORTING ("Entry No.")
                      ORDER(Ascending)
                      WHERE ("Milestone Passed" = CONST (true),
                            "Advance Invoice No." = CONST (''));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Source Type"; "Source Type")
                {
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source Work Package Code"; "Source Work Package Code")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // start psa02.ms
                        //GetSourceActivity;
                        // stop psa02.ms
                    end;
                }
                field("Source Phase Code"; "Source Phase Code")
                {
                    Visible = false;
                }
                field("Source Task Code"; "Source Task Code")
                {
                    Visible = false;
                }
                field("Source Step Code"; "Source Step Code")
                {
                    Visible = false;
                }
                field("Source Account No."; "Source Account No.")
                {
                    Editable = false;
                }
                field(GetSourceAccountName; GetSourceAccountName)
                {
                    Caption = 'Source Account Name';
                }
                field("Planing Type"; "Planing Type")
                {
                    Editable = false;
                }
                field("Customer Reference No."; "Customer Reference No.")
                {
                    Editable = false;
                }
                field("Date of Invoice"; "Date of Invoice")
                {
                    Caption = 'Date of Invoice';
                }
                field("Percent of Amount"; "Percent of Amount")
                {
                    Editable = false;
                }
                field("Adv. Amount"; "Adv. Amount")
                {
                    DecimalPlaces = 2 : 5;
                    Editable = false;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field("G/L Account No."; "G/L Account No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Cumulative Advance"; "Cumulative Advance")
                {
                    Editable = false;
                }
                field("Milestone Passed"; "Milestone Passed")
                {
                    Editable = false;
                }
                field("Refer to Sales"; "Refer to Sales")
                {
                    Editable = false;
                }
                field("Refer to Purchase"; "Refer to Purchase")
                {
                }
                field("Advance Invoice No."; "Advance Invoice No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                }
                field(CalcExpRcptDate; CalcExpRcptDate)
                {
                    Caption = 'Expected Receipt of Payment';
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field(GetJobDescription; GetJobDescription)
                {
                    Caption = 'Job Description';
                }
                field("Work Package Code"; "Work Package Code")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //GetActivity;
                    end;
                }
                field("Phase Code"; "Phase Code")
                {
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    Visible = false;
                }
                field(WarningText; WarningText)
                {
                    Caption = 'Warning';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
            }
            group(Control41)
            {
                ShowCaption = false;
                field(PlanningType; ActPlanType)
                {
                    Caption = 'Planning Type';
                    Editable = false;
                    OptionCaption = ',Advance,Closing Invoice';
                }
                field("Filter Zeilennr."; FilterLineNo)
                {
                    BlankZero = true;
                    Caption = 'Filter Lineno.';
                    Editable = false;
                    Visible = false;
                }
                field(Balance; Balance + "Adv. Amount" - xRec."Adv. Amount")
                {
                    Caption = 'Balance';
                    Editable = false;
                }
                field(TotalBalance; TotalBalance + "Adv. Amount" - xRec."Adv. Amount")
                {
                    Caption = 'TotalBalance';
                    Editable = false;
                }
                field(TotalSalesAmount; TotalSalesAmount)
                {
                    Caption = 'Job Proceeds';
                    Editable = false;
                }
                field(RemainingAmount; RemainingAmount)
                {
                    Caption = 'Remaining Amount';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        // START PSA008.stw
                        ShowDimensions;
                        // STOP PSA008.stw
                    end;
                }
            }
            group("&Function")
            {
                Caption = '&Function';
                action("Create Adv. Inv. (f. marked)")
                {
                    Caption = 'Create Adv. Inv. (f. marked)';
                    Image = MakeOrder;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        advPlanLineLoc: Record "Advance Planning Entry";
                        advInvHeadLoc: Record "Sales Header";
                        advPurchInvHeadLoc: Record "Purchase Header";
                        advMgtLoc: Codeunit "Management Advance";
                        AdvInvoiceForm: Page "Sales Advance Invoice";
                        AdvPurchInvoiceForm: Page "Purch.Advance Invoice";
                        advInvNoLoc: Code[20];
                        C_AZ001Loc: Label 'Adv. Invoice %1 created.';
                        C_AZ002Loc: Label 'No Adv. Invoice created.';
                        advInvCounterLoc: Integer;
                    begin
                        // start az07.mz
                        CurrPage.SetSelectionFilter(advPlanLineLoc);
                        Clear(advMgtLoc);
                        advInvNoLoc := '';
                        advInvCounterLoc := 0;

                        if advPlanLineLoc.FindSet then
                            repeat
                                // HIS126.DAKO++
                                if advPlanLineLoc."Planing Type" <> advPlanLineLoc."Planing Type"::"Sales Invoice" then begin
                                    // HIS126.DAKO--
                                    if advPlanLineLoc."Source Type" in [advPlanLineLoc."Source Type"::Sales, advPlanLineLoc."Source Type"::Job] then begin
                                        advMgtLoc.CreateSalesInvoicesForAdvPlan(advPlanLineLoc, advInvNoLoc, advInvCounterLoc);
                                    end else begin
                                        advMgtLoc.CreatePurchInvoicesForAdvPlan(advPlanLineLoc, advInvNoLoc, advInvCounterLoc);
                                    end;
                                    // HIS126.DAKO++
                                end;
                                // HIS126.DAKO--
                            until advPlanLineLoc.Next = 0;

                        if advInvNoLoc <> '' then begin
                            if advInvCounterLoc = 1 then begin
                                if advPlanLineLoc."Source Type" in [advPlanLineLoc."Source Type"::Sales, advPlanLineLoc."Source Type"::Job] then begin
                                    // Verkauf / Projekt
                                    Commit;
                                    advInvHeadLoc.SetRange("No.", advInvNoLoc);
                                    AdvInvoiceForm.SetTableView(advInvHeadLoc);
                                    AdvInvoiceForm.RunModal;
                                end else begin
                                    // Einkauf
                                    Commit;
                                    advPurchInvHeadLoc.SetRange("No.", advInvNoLoc);
                                    AdvPurchInvoiceForm.SetTableView(advPurchInvHeadLoc);
                                    AdvPurchInvoiceForm.RunModal;
                                end;
                            end else begin
                                Message(C_AZ001Loc, advInvNoLoc);
                            end;
                        end else begin
                            Message(C_AZ002Loc);
                        end;
                        // stop az07.mz
                    end;
                }
                action("Create Sales Invoice")
                {
                    Caption = 'Create Sales Invoice';
                    Image = Invoice;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        advPlanLineLoc: Record "Advance Planning Entry";
                        advInvHeadLoc: Record "Sales Header";
                        advPurchInvHeadLoc: Record "Purchase Header";
                        advMgtLoc: Codeunit "Management Advance";
                        InvoiceForm: Page "Sales Invoice";
                        advInvNoLoc: Code[20];
                        advInvCounterLoc: Integer;
                        txtInvoiceCreated: Label 'Invoice %1 created.';
                        txtNoInvoiceCreated: Label 'No Invoice created.';
                    begin
                        // HIS126.DAKO++
                        CurrPage.SetSelectionFilter(advPlanLineLoc);
                        Clear(advMgtLoc);
                        advInvNoLoc := '';
                        advInvCounterLoc := 0;

                        if advPlanLineLoc.FindSet then
                            repeat
                                if advPlanLineLoc."Planing Type" <> advPlanLineLoc."Planing Type"::Advance then begin
                                    advMgtLoc.CreateSalesInvoice(advPlanLineLoc, advInvNoLoc, advInvCounterLoc);
                                end;
                            until advPlanLineLoc.Next = 0;

                        if advInvNoLoc <> '' then begin
                            if advInvCounterLoc = 1 then begin
                                Commit;
                                advInvHeadLoc.SetRange("No.", advInvNoLoc);
                                InvoiceForm.SetTableView(advInvHeadLoc);
                                InvoiceForm.RunModal;
                            end else begin
                                Message(txtInvoiceCreated, advInvNoLoc);
                            end;
                        end else begin
                            Message(txtNoInvoiceCreated);
                        end;
                        // HIS126.DAKO--
                    end;
                }
            }
            group("&Documents")
            {
                Caption = '&Documents';
                action("Sales Adv.Inv. View")
                {
                    Caption = 'Sales Adv.Inv. View';
                    Image = View;
                    RunObject = Page "Advance Sales Invoices";
                    RunPageLink = "Adv. Source No." = FIELD ("Source No.");
                    RunPageView = SORTING ("Document Type", "Bill-to Customer No.")
                                  WHERE ("Document Type" = CONST (Invoice),
                                        Advance = CONST (true),
                                        "Advance Document Type" = CONST (AdvInvoice));
                }
                action("Purch. Adv. Invoice View")
                {
                    Caption = 'Purch. Adv. Invoice View';
                    Image = View;
                    RunObject = Page "Advance Purchase Invoices";
                    RunPageLink = "Adv. Source No." = FIELD ("Source No.");
                    RunPageView = SORTING ("Document Type", "Pay-to Vendor No.")
                                  WHERE ("Document Type" = CONST (Invoice),
                                        "Advance Document Type" = CONST (AdvInvoice));
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // HIS126.DAKO++
        TotalSalesAmount := CalcSalesAmountPSP;
        // HIS126.DAKO--
        UpdateBalance;
        // HIS126.DAKO++
        RemainingAmount := TotalSalesAmount - TotalBalance;
        // HIS126.DAKO--

        // START ECM001.stw
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // STOP ECM001.stw
    end;

    trigger OnAfterGetRecord()
    begin
        if not CalcWarningText(WarningText) then
            WarningText := '';
    end;

    trigger OnOpenPage()
    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Advance Planning Entry", 2);
        // STOP ECM001.stw
    end;

    var
        SalesHead2: Record "Sales Header";
        SalesLine2: Record "Sales Line";
        SalesLine3: Record "Sales Line";
        PurchHead2: Record "Purchase Header";
        PurchLine2: Record "Purchase Line";
        PurchLine3: Record "Purchase Line";
        Job2: Record Job;
        AdvPlanEntry2: Record "Advance Planning Entry";
        Customer: Record Customer;
        AdvanceManagement: Codeunit "Management Advance";
        SourceType2: Option Sales,Job,Purchase;
        ActPlanType: Option ,Anzahlung,Rechnung;
        FilterLineNo: Integer;
        Buffer: Decimal;
        BufferOld: Decimal;
        Balance: Decimal;
        TotalBalance: Decimal;
        ActLineNo: Integer;
        InsertNew: Boolean;
        NotComplete: Boolean;
        LineReference: Boolean;
        ShowBalance: Boolean;
        ShowTotalBalance: Boolean;
        Text001: Label 'Warning! Amount of Advance is higher than OrderAmount.';
        Text002: Label 'Warning! Amount of Advance is higher than OrderLineAmount.';
        WarningText: Text[250];
        [InDataSet]
        BalanceVisible: Boolean;
        [InDataSet]
        TotalBalanceVisible: Boolean;
        [InDataSet]
        PlanningTypeVisible: Boolean;
        [InDataSet]
        LineNoVisible: Boolean;
        [InDataSet]
        "Source No.Editable": Boolean;
        [InDataSet]
        "Source Line No.Editable": Boolean;
        [InDataSet]
        "Source Account No.Editable": Boolean;
        [InDataSet]
        "Job No.Editable": Boolean;
        FilterLineNoVisible: Boolean;
        TotalSalesAmount: Decimal;
        RemainingAmount: Decimal;
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;

    [Scope('Internal')]
    procedure SalesPlan(SalesHeader: Record "Sales Header")
    begin
        SalesHead2 := SalesHeader;
        SourceType2 := SourceType2::Sales;
        NotComplete := true;
    end;

    [Scope('Internal')]
    procedure PurchasePlan(PurchaseHeader: Record "Purchase Header")
    begin
        PurchHead2 := PurchaseHeader;
        SourceType2 := SourceType2::Purchase;
        NotComplete := true;
    end;

    [Scope('Internal')]
    procedure JobPlan(Job: Record Job)
    begin
        Job2 := Job;
        SourceType2 := SourceType2::Job;
        NotComplete := true;
    end;

    local procedure BlockFields()
    begin
        "Source No.Editable" := false;
        "Source Line No.Editable" := false;
        "Source Account No.Editable" := false;
        if SourceType2 = SourceType2::Job then begin
            LineNoVisible := false;
            "Job No.Editable" := false;
        end else
            "Job No.Editable" := true;
    end;

    local procedure InitRec()
    begin
        InsertNew := true;

        if AdvPlanEntry2.Find('+') then
            "Entry No." := AdvPlanEntry2."Entry No." + 1
        else
            "Entry No." := 1;

        if NotComplete then begin
            "Source Type" := SourceType2;
            if LineReference then
                "Source Line No." := ActLineNo;

            if SourceType2 = SourceType2::Sales then begin
                "Source No." := SalesHead2."No.";
                Validate("Source Account No.", SalesHead2."Bill-to Customer No.");
                "Payment Terms Code" := SalesHead2."Payment Terms Code";
                "Currency Code" := SalesHead2."Currency Code";
                "Planing Type" := "Planing Type"::Advance;
                if LineReference then begin
                    SalesLine3.Get(SalesLine3."Document Type"::Order, "Source No.", "Source Line No.");
                    "Job No." := SalesLine3."Job No.";
                end else begin
                    "Job No." := SalesHead2."Job No.";
                end;
            end else
                if SourceType2 = SourceType2::Purchase then begin
                    "Source No." := PurchHead2."No.";
                    Validate("Source Account No.", PurchHead2."Pay-to Vendor No.");
                    "Payment Terms Code" := PurchHead2."Payment Terms Code";
                    "Currency Code" := PurchHead2."Currency Code";
                    "Planing Type" := "Planing Type"::Advance;
                    if LineReference then begin
                        PurchLine3.Get(PurchLine3."Document Type"::Order, "Source No.", "Source Line No.");
                        "Job No." := PurchLine3."Job No.";
                    end else begin
                        "Job No." := PurchHead2."Job No.";
                    end;
                end else begin
                    // Projekt
                    "Source No." := Job2."No.";
                    Validate("Source Account No.", Job2."Bill-to Customer No.");
                    "Payment Terms Code" := '';
                    "Planing Type" := "Planing Type"::Advance;
                    // start psa05.mr
                    "Currency Code" := Job2."Invoice Currency Code";
                    // stop psa05.mr
                    "Job No." := Job2."No.";
                    if Customer.Get(Job2."Bill-to Customer No.") then
                        "Payment Terms Code" := Customer."Payment Terms Code";

                    // start psa02.ms
                    "Source Subtype" := Job2."Adv./Paym. Planing Level";
                    // stop psa02.ms
                end;
        end;
    end;

    local procedure ChooseActLineNo()
    begin
        ActLineNo := "Source Line No.";
        if ActLineNo > 0 then begin
            SetRange("Source Line No.", ActLineNo);
            LineReference := true;
        end else begin
            SetRange("Source Line No.");
            LineReference := false;
        end;
        CurrPage.Update(false);
    end;

    local procedure PlanSumTotal()
    begin
        if SourceType2 = SourceType2::Sales then begin
            if not NotComplete then
                SalesHead2.Get(SalesHead2."Document Type"::Order, "Source No.");
            AdvanceManagement.CalcSalesAmount(SalesHead2, SalesHead2.Amount, SalesHead2."Amount Including VAT");
        end else
            if SourceType2 = SourceType2::Purchase then begin
                if not NotComplete then
                    PurchHead2.Get(PurchHead2."Document Type"::Order, "Source No.");
            end else begin
                if not NotComplete then Job2.Get("Source No.");
                Job2.CalcFields(Job2."Budgeted Price (LCY)");
            end;
    end;

    local procedure PlanSumLine()
    begin
        if SourceType2 = SourceType2::Sales then begin
            SalesLine2.Get(SalesLine2."Document Type"::Order, "Source No.", ActLineNo);
            if (SalesLine2.Amount < "Adv. Amount") and ("Planing Type" = "Planing Type"::Advance) then
                Message(Text002);
        end else
            if SourceType2 = SourceType2::Purchase then begin
                PurchLine2.Get(PurchLine2."Document Type"::Order, "Source No.", ActLineNo);
                if (PurchLine2.Amount < "Adv. Amount") and ("Planing Type" = "Planing Type"::Advance) then
                    Message(Text002);
            end;
    end;

    local procedure UpdateBalance()
    begin
        CalcBalance(Rec, xRec, Balance, TotalBalance, ShowBalance, ShowTotalBalance);
        // HIS126.DAKO++
        RemainingAmount := TotalSalesAmount - TotalBalance;
        // HIS126.DAKO--
        BalanceVisible := ShowBalance;
        TotalBalanceVisible := ShowTotalBalance;
        PlanningTypeVisible := (ShowTotalBalance) and (ShowBalance);
    end;

    [Scope('Internal')]
    procedure CalcBalance(var AdvPlanEntry: Record "Advance Planning Entry"; LastAdvPlanEntry: Record "Advance Planning Entry"; var Balance: Decimal; var TotalBalance: Decimal; var ShowBalance: Boolean; var ShowTotalBalance: Boolean)
    var
        TempAdvPlanEntry: Record "Advance Planning Entry";
    begin
        TempAdvPlanEntry.SetCurrentKey("Source Type", "Source No.", "Source Line No.", "Planing Type");
        TempAdvPlanEntry.CopyFilters(AdvPlanEntry);
        ShowTotalBalance := TempAdvPlanEntry.CalcSums("Adv. Amount");
        if ShowTotalBalance then begin
            TotalBalance := TempAdvPlanEntry."Adv. Amount";
        end;

        // start az010.mz
        ActPlanType := AdvPlanEntry."Planing Type";
        TempAdvPlanEntry.SetRange("Planing Type", AdvPlanEntry."Planing Type");
        if AdvPlanEntry."Source Line No." <> 0 then begin
            FilterLineNoVisible := true;
            FilterLineNo := AdvPlanEntry."Source Line No.";
        end else
            FilterLineNoVisible := false;
        // stop az010.mz
        TempAdvPlanEntry.SetRange("Source Line No.", AdvPlanEntry."Source Line No.");
        ShowBalance := TempAdvPlanEntry.CalcSums("Adv. Amount");
        if ShowBalance then
            Balance := TempAdvPlanEntry."Adv. Amount";
    end;

    local procedure SourceLineNoC42OnAfterValidate()
    begin
        ChooseActLineNo;
    end;

    local procedure _PSAF_()
    begin
    end;

    local procedure GetActivity()
    begin
        // START PSA012.stw
        GetActivitySingleLine;
        CurrPage.Update;
        // stop psa011.mr
    end;

    local procedure GetSourceActivity()
    begin
        // start psa02.ms
        GetSourceActivitySingleLine;
        CurrPage.Update;
        // stop psa02.ms
    end;

    local procedure CalcSalesAmountPSP(): Decimal
    var
        lPSPLine: Record "PSA Job PSP Line";
        lPSPHeader: Record "PSA Job PSP-Header";
        lJobNoFilter: Code[20];
        lJob: Record Job;
    begin
        // HIS126.DAKO++
        if "Source Type" <> "Source Type"::Job then
            exit(0);
        lJobNoFilter := "Source No.";//GETFILTER("Source No.");
        if not lJob.Get(lJobNoFilter) then
            exit(0);
        lJob.CalcFields("Job Proceeds");
        exit(lJob."Job Proceeds");
        /*
        IF NOT lPSPHeader.GET(lJob."No.",lJob."Active Job Budget Name",lJob."Active Version No.") THEN BEGIN
          lPSPHeader.SETRANGE("Job No.",lJobNoFilter);
          IF NOT lPSPHeader.FINDLAST THEN
            EXIT(0);
        END;
        lPSPLine.SETRANGE("Job No.",lPSPHeader."Job No.");
        lPSPLine.SETRANGE("Job Budget Name",lPSPHeader."Job Budget Name");
        lPSPLine.SETRANGE("Version No.",lPSPHeader."Version No.");
        lPSPLine.SETFILTER("Sale - Total Price (LCY)",'<>%1',0);
        lPSPLine.CALCSUMS("Sale - Total Price (LCY)");
        EXIT(lPSPLine."Sale - Total Price (LCY)");
        // HIS126.DAKO--
        */

    end;

    local procedure _HIS_()
    begin
    end;

    local procedure CalcExpRcptDate(): Date
    var
        rPaymentTerms: Record "Payment Terms";
    begin
        // HIS126.DAKO++
        if "Payment Terms Code" = '' then
            exit(0D)
        else
            if rPaymentTerms.Get("Payment Terms Code") then begin
                if "Posting Date" <> 0D then
                    exit(CalcDate(rPaymentTerms."Due Date Calculation", "Posting Date"));
                if "Date of Invoice" <> 0D then
                    exit(CalcDate(rPaymentTerms."Due Date Calculation", "Date of Invoice"));
                exit(0D);
            end;
        // HIS126.DAKO--
    end;

    local procedure GetSourceAccountName(): Text[80]
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        // HIS183.DAKO++
        if "Source Type" in ["Source Type"::Sales, "Source Type"::Job] then
            if Customer.Get("Source Account No.") then
                exit(Customer.Name);
        if "Source Type" = "Source Type"::Purchase then
            if Vendor.Get("Source Account No.") then
                exit(Vendor.Name);

        exit('');
        // HIS183.DAKO--
    end;

    local procedure GetJobDescription(): Text[100]
    var
        Job: Record Job;
    begin
        //HIS183.DAKO++
        if Job.Get("Job No.") then
            exit(Job.Description);
        exit('');
        // HIS183.DAKO--
    end;
}

