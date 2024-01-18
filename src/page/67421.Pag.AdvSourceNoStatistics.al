page 67421 "HISAdv. SourceNo. Statistics"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 001 15.08.08 az.mz  Created
    // 002 05.06.08 az.mz  change Propertie Border to false in Subform
    // 003 30.07.08 az.mr  Redesign for NAV600
    // 004 16.04.10 stw    3276 Delete unused Variables
    // 005 16-04-22 mz consider RealInvoices
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Adv. SourceNo. Statistics
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2003-11-11  stw               Use Job List PSA in OnLookup SourceNo
    // 002 2019-07-10  stw  2266         Restore Job List to Standard, SetDocNo to External

    Caption = 'Adv. SourceNo. Statistics';
    PageType = Document;
    SourceTable = "Advance Calculation Buffer";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(SourceType; SourceType)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Source Type';
                    OptionCaption = 'Sales,Job,Purchase';

                    trigger OnValidate()
                    begin
                        SourceTypeOnAfterValidate;
                    end;
                }
                field(SourceNo; SourceNo)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Sourceno.';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        case SourceType of
                            SourceType::Sales:
                                begin
                                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                                    if PAGE.RunModal(PAGE::"Sales List", SalesHeader) = (ACTION::LookupOK) then
                                        SourceNo := SalesHeader."No.";
                                end;
                            SourceType::Job:
                                begin
                                    // START PSA002.stw
                                    if PAGE.RunModal(0, Job) = (ACTION::LookupOK) then
                                        // STOP PSA002.stw
                                        SourceNo := Job."No.";
                                end;
                            SourceType::Purchase:
                                begin
                                    PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
                                    if PAGE.RunModal(PAGE::"Purchase List", PurchHeader) = (ACTION::LookupOK) then
                                        SourceNo := PurchHeader."No.";
                                end;
                        end;
                        if SourceNo <> '' then begin
                            UpdateSource;
                            CurrPage.Update;
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        SourceNoOnAfterValidate;
                    end;
                }
                field(SortType; SortType)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Sort Document by';
                    OptionCaption = 'Date,Application';

                    trigger OnValidate()
                    begin
                        SortTypeOnAfterValidate;
                    end;
                }
                field("SourceDateName[1]"; SourceDateName[1])
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Current Period:';
                    Editable = false;
                }
            }
            group()
            {
                Caption = ' ';
                fixed(Control67427)
                {
                    ShowCaption = false;
                    group("Current Period")
                    {
                        Caption = 'Current Period';
                        field("PlanInvAmount[1]"; PlanInvAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Plan.Adv.Invoice';
                            Editable = false;
                        }
                        field("InvoiceNetAmount[1]+CreditNetAmount[1]"; InvoiceNetAmount[1] + CreditNetAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Adv.Invoice';
                            Editable = false;
                        }
                        field("PlanClInvAmount[1]"; PlanClInvAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Plan.Adv.Closing Invoice';
                            Editable = false;
                        }
                        field("ClosedNetAmount[1]"; ClosedNetAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Adv. Closing Credit Memo ';
                            Editable = false;
                        }
                        field("OpenInvNetAmount[1]"; OpenInvNetAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Open Inv.Amount ';
                            Editable = false;
                        }
                        field("NotClCMNetAmount[1]"; NotClCMNetAmount[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Not Closed Amount ';
                            Editable = false;
                        }
                        field("InvoiceNetAmountLCY[1]"; InvoiceNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Adv.Invoice (LCY)';
                            Editable = false;
                        }
                        field("CreditNetAmountLCY[1]"; CreditNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Adv. Credit Memo (LCY)';
                            Editable = false;
                        }
                        field("PaidNetAmountLCY[1]"; PaidNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Paid Amount (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmountLCY[1]"; ClosedNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Closed Amount (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmountLCY[1]"; OpenInvNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Open Inv.Amount (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmountLCY[1]"; NotClCMNetAmountLCY[1])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Not Closed Amount (LCY)';
                            Editable = false;
                        }
                    }
                    group("This Year")
                    {
                        Caption = 'This Year';
                        field("PlanInvAmount[2]"; PlanInvAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmount[2]+CreditNetAmount[2]"; InvoiceNetAmount[2] + CreditNetAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PlanClInvAmount[2]"; PlanClInvAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmount[2]"; ClosedNetAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmount[2]"; OpenInvNetAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmount[2]"; NotClCMNetAmount[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmountLCY[2]"; InvoiceNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("CreditNetAmountLCY[2]"; CreditNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PaidNetAmountLCY[2]"; PaidNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Amounts (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmountLCY[2]"; ClosedNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Reminder Amounts (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmountLCY[2]"; OpenInvNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmountLCY[2]"; NotClCMNetAmountLCY[2])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                    }
                    group("Last Year")
                    {
                        Caption = 'Last Year';
                        field("PlanInvAmount[3]"; PlanInvAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmount[3]+CreditNetAmount[3]"; InvoiceNetAmount[3] + CreditNetAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PlanClInvAmount[3]"; PlanClInvAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmount[3]"; ClosedNetAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmount[3]"; OpenInvNetAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmount[3]"; NotClCMNetAmount[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmountLCY[3]"; InvoiceNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("CreditNetAmountLCY[3]"; CreditNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PaidNetAmountLCY[3]"; PaidNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Amounts (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmountLCY[3]"; ClosedNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Reminder Amounts (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmountLCY[3]"; OpenInvNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmountLCY[3]"; NotClCMNetAmountLCY[3])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                    }
                    group("To Date")
                    {
                        Caption = 'To Date';
                        field("PlanInvAmount[4]"; PlanInvAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmount[4]+CreditNetAmount[4]"; InvoiceNetAmount[4] + CreditNetAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PlanClInvAmount[4]"; PlanClInvAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmount[4]"; ClosedNetAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmount[4]"; OpenInvNetAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmount[4]"; NotClCMNetAmount[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("InvoiceNetAmountLCY[4]"; InvoiceNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Purchase (LCY)';
                            Editable = false;
                        }
                        field("CreditNetAmountLCY[4]"; CreditNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Discount (LCY)';
                            Editable = false;
                        }
                        field("PaidNetAmountLCY[4]"; PaidNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Inv. Amounts (LCY)';
                            Editable = false;
                        }
                        field("ClosedNetAmountLCY[4]"; ClosedNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Reminder Amounts (LCY)';
                            Editable = false;
                        }
                        field("OpenInvNetAmountLCY[4]"; OpenInvNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                        field("NotClCMNetAmountLCY[4]"; NotClCMNetAmountLCY[4])
                        {
                            ApplicationArea = KVSAZBase;
                            AutoFormatType = 1;
                            Caption = 'Fin. Charges (LCY)';
                            Editable = false;
                        }
                    }
                }
            }
            part(SubFormAdvBuffer; "Adv. Document Buffer Subform")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Source Type" = FIELD ("Source Type"),
                              "Source No." = FIELD ("Source No."),
                              "Entry No." = FILTER (1 ..);
                SubPageView = SORTING ("Source Type", "Source No.", "Entry No.");
            }
        }
    }

    actions
    {
    }

    trigger OnClosePage()
    begin
        AdvBuffer.DeleteAll;
        AdvBuffer2.DeleteAll;
    end;

    trigger OnOpenPage()
    begin
        AdvBuffer2.DeleteAll;
        if SourceNo <> '' then begin
            UpdateSource;
        end;
        DateFilterCalc.CreateAccountingPeriodFilter(SourceDateFilter[1], SourceDateName[1], WorkDate, 0);
    end;

    var
        Text000: Label 'Overdue Amounts (LCY) as of %1';
        AdvBuffer: Record "Advance Calculation Buffer";
        AdvBuffer2: Record "Advance Calculation Buffer";
        SalesHeader: Record "Sales Header";
        PurchHeader: Record "Purchase Header";
        Job: Record Job;
        DateFilterCalc: Codeunit "DateFilter-Calc";
        AdvMgt: Codeunit "Management Advance";
        SourceNo: Code[20];
        SourceDateFilter: array[4] of Text[30];
        SourceDateName: array[4] of Text[30];
        SourceType: Option Sales,Job,Purchase;
        SortType: Option Date,Application;
        CurrentDate: Date;
        TotalAmountLCY: Decimal;
        TextAZ67421: Label 'Quellnr. darf nicht leer sein.';
        InvoiceNetAmount: array[4] of Decimal;
        InvoiceNetAmountLCY: array[4] of Decimal;
        CreditNetAmount: array[4] of Decimal;
        CreditNetAmountLCY: array[4] of Decimal;
        PaidNetAmount: array[4] of Decimal;
        PaidNetAmountLCY: array[4] of Decimal;
        ClosedNetAmount: array[4] of Decimal;
        ClosedNetAmountLCY: array[4] of Decimal;
        OpenInvNetAmount: array[4] of Decimal;
        OpenInvNetAmountLCY: array[4] of Decimal;
        NotClCMNetAmount: array[4] of Decimal;
        NotClCMNetAmountLCY: array[4] of Decimal;
        PlanInvAmount: array[4] of Decimal;
        PlanClInvAmount: array[4] of Decimal;
        RealInvAmount: array[4] of Decimal;
        RealInvNetAmount: array[4] of Decimal;
        RealInvAmountLCY: array[4] of Decimal;
        RealInvNetAmountLCY: array[4] of Decimal;
        i: Integer;

    procedure SetSource(NewSourceType: Option Sales,Job,Purchase; NewSourceNo: Code[20])
    begin
        SourceType := NewSourceType;
        SourceNo := NewSourceNo;
    end;

    [Scope('Internal')]
    procedure UpdateSource()
    begin
        if SourceNo = '' then
            Error(TextAZ67421);
        /*
        CASE SourceType OF
          SourceType::Sales:
            BEGIN
              IF NOT SalesHeader.GET(SalesHeader."Document Type"::Order,SourceNo) THEN
                ERROR(STRSUBSTNO(TextAZ67420,SourceType,SourceNo));
            END;
          SourceType::Job:
            BEGIN
              IF NOT Job.GET(SourceNo) THEN
                ERROR(STRSUBSTNO(TextAZ67420,SourceType,SourceNo));
            END;
          SourceType::Purchase:
            BEGIN
              IF NOT PurchHeader.GET(PurchHeader."Document Type"::Order,SourceNo) THEN
                ERROR(STRSUBSTNO(TextAZ67420,SourceType,SourceNo));
            END;
        END;
        */
        // "Source Type" := SourceType;
        // "Source No" := SourceNo;

        AdvBuffer.DeleteAll;
        AdvBuffer.Init;
        AdvBuffer."Source Type" := SourceType;
        AdvBuffer."Source No." := SourceNo;
        AdvBuffer."Entry No." := 0;
        AdvBuffer.Insert;
        AdvBuffer.CopyFilters(Rec);

        CalcAdvAmounts;
        FillingOfDocForm;

    end;

    [Scope('Internal')]
    procedure CalcAdvAmounts()
    begin
        if CurrentDate <> WorkDate then begin
            CurrentDate := WorkDate;
            DateFilterCalc.CreateAccountingPeriodFilter(SourceDateFilter[1], SourceDateName[1], CurrentDate, 0);
            DateFilterCalc.CreateFiscalYearFilter(SourceDateFilter[2], SourceDateName[2], CurrentDate, 0);
            DateFilterCalc.CreateFiscalYearFilter(SourceDateFilter[3], SourceDateName[3], CurrentDate, -1);
        end;

        with AdvBuffer do begin

            // SETRANGE("Date Filter",0D,CurrentDate);
            SetRange("Date Filter", 0D, CurrentDate);
            for i := 1 to 4 do begin

                SetFilter("Date Filter", SourceDateFilter[i]);
                case SourceType of
                    SourceType::Sales, SourceType::Job:
                        begin
                            CalcFields(
                              "Sales Invoice NetAmount", "Sales Invoice NetAmount (LCY)",
                              "Sales Credit M. NetAmount", "Sales Credit M. NetAmt (LCY)",
                              "Sales Paid NetAmount", "Sales Paid NetAmount (LCY)",
                              "Sales Closed NetAmount", "Sales Closed NetAmount (LCY)",
                              "Plan Inv.Net Amount", "Plan Clos.Inv.Net Amount");
                            InvoiceNetAmount[i] := "Sales Invoice NetAmount";
                            InvoiceNetAmountLCY[i] := "Sales Invoice NetAmount (LCY)";
                            CreditNetAmount[i] := "Sales Credit M. NetAmount";
                            CreditNetAmountLCY[i] := "Sales Credit M. NetAmt (LCY)";
                            // start az005.mz + az006.mz -> PSA? In AZ9.00.20 sieht anders aus, muss geprüft ewrden!
                            AdvBuffer.CalcRealAmt;// (RealInvAmount[i],RealInvNetAmount[i],RealInvAmountLCY[i],RealInvNetAmountLCY[i]);
                            CreditNetAmount[i] := CreditNetAmount[i];
                            CreditNetAmountLCY[i] := CreditNetAmountLCY[i];
                            "Sales Credit M. NetAmount" := "Sales Credit M. NetAmount";
                            "Sales Credit M. NetAmt (LCY)" := "Sales Credit M. NetAmt (LCY)";
                            // stop az005.mz + az006.mz
                            PaidNetAmount[i] := "Sales Paid NetAmount";
                            PaidNetAmountLCY[i] := "Sales Paid NetAmount (LCY)";
                            ClosedNetAmount[i] := "Sales Closed NetAmount";
                            ClosedNetAmountLCY[i] := "Sales Closed NetAmount (LCY)";
                            OpenInvNetAmount[i] := "Sales Invoice NetAmount" + "Sales Credit M. NetAmount" + "Sales Paid NetAmount";
                            OpenInvNetAmountLCY[i] := "Sales Invoice NetAmount (LCY)" + "Sales Credit M. NetAmt (LCY)" + "Sales Paid NetAmount (LCY)";
                            NotClCMNetAmount[i] := "Sales Invoice NetAmount" + "Sales Credit M. NetAmount" + "Sales Closed NetAmount";
                            NotClCMNetAmountLCY[i] := "Sales Invoice NetAmount (LCY)" + "Sales Credit M. NetAmt (LCY)" +
                    "Sales Closed NetAmount (LCY)"
                    ;
                            PlanInvAmount[i] := "Plan Inv.Net Amount";
                            PlanClInvAmount[i] := "Plan Clos.Inv.Net Amount";
                            // PostClCMEchangeDiff[i] := ;
                        end;
                    SourceType::Purchase:
                        begin
                            CalcFields(
                              "Purch. Invoice NetAmount", "Purch. Invoice NetAmount (LCY)",
                              "Purch. Credit M. NetAmount", "Purch. Credit M. NetAmt (LCY)",
                              "Purch. Paid NetAmount", "Purch. Paid NetAmount (LCY)",
                              "Purch. Closed NetAmount", "Purch. Closed NetAmount (LCY)",
                              "Plan Inv.Net Amount", "Plan Clos.Inv.Net Amount");
                            InvoiceNetAmount[i] := "Purch. Invoice NetAmount";
                            InvoiceNetAmountLCY[i] := "Purch. Invoice NetAmount (LCY)";
                            CreditNetAmount[i] := "Purch. Credit M. NetAmount";
                            CreditNetAmountLCY[i] := "Purch. Credit M. NetAmt (LCY)";
                            PaidNetAmount[i] := "Purch. Paid NetAmount";
                            PaidNetAmountLCY[i] := "Purch. Paid NetAmount (LCY)";
                            ClosedNetAmount[i] := "Purch. Closed NetAmount";
                            ClosedNetAmountLCY[i] := "Purch. Closed NetAmount (LCY)";
                            OpenInvNetAmount[i] := "Purch. Invoice NetAmount" + "Purch. Credit M. NetAmount" + "Purch. Paid NetAmount";
                            OpenInvNetAmountLCY[i] := "Purch. Invoice NetAmount (LCY)" + "Purch. Credit M. NetAmt (LCY)" +
                     "Purch. Paid NetAmount (LCY)";

                            NotClCMNetAmount[i] := "Purch. Invoice NetAmount" + "Purch. Credit M. NetAmount" + "Purch. Closed NetAmount";
                            NotClCMNetAmountLCY[i] := "Purch. Invoice NetAmount (LCY)" + "Purch. Credit M. NetAmt (LCY)" +
                              "Purch. Closed NetAmount (LCY)";
                            PlanInvAmount[i] := "Plan Inv.Net Amount";
                            PlanClInvAmount[i] := "Plan Clos.Inv.Net Amount";
                            // PostClCMEchangeDiff[i] := ;
                        end;
                end;
            end;
            SetRange("Date Filter", 0D, CurrentDate);
        end;
    end;

    [Scope('Internal')]
    procedure FillingOfDocForm()
    begin
        AdvBuffer2.Reset;
        AdvBuffer2.SetRange("Source Type", SourceType);
        AdvBuffer2.SetRange("Source No.", SourceNo);
        AdvBuffer2.SetFilter("Entry No.", '1..');
        AdvBuffer2.DeleteAll;
        AdvMgt.CreateDocumentBuffer(SourceType, SourceNo, AdvBuffer2);
        SortDocForm;
    end;

    [Scope('Internal')]
    procedure SortDocForm()
    begin
        if SortType = SortType::Date then
            AdvBuffer2.SetCurrentKey("Cust./Vend. Posting Date")
        else
            AdvBuffer2.SetCurrentKey("Source Type", "Source No.", "Entry No.");
        AdvBuffer2.SetRange("Source Type", SourceType);
        AdvBuffer2.SetRange("Source No.", SourceNo);
        AdvBuffer2.SetFilter("Entry No.", '1..');
        CurrPage.SubFormAdvBuffer.PAGE.SetTableView(AdvBuffer2);
        //CurrForm.SubFormAdvBuffer.FORM.UPDATECONTROLS;
        //CurrForm.UPDATE;
    end;

    local procedure SourceTypeOnAfterValidate()
    begin
        SourceNo := '';
    end;

    local procedure SourceNoOnAfterValidate()
    begin
        UpdateSource;
    end;

    local procedure SortTypeOnAfterValidate()
    begin
        SortDocForm;
        CurrPage.Update;
    end;
}

