page 67420 "HISAdvance Planning Chart"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   ToDo Description
    // ----------------------------------------------
    // 01  03.04.03 AZ.mf       created
    //                          New Button "Line"
    //                          Global Dimensions in Function InitRec deleted
    // 02  28.04.03.az.mr       SET JobNo in SourceType = Job
    //                          SET Field "JobNo." in SourceType = Job to Editable=No
    //                          PlanSumTotal: Check if PlanSum > then ActualSum Deleted : Check Transfered in Table
    // 03  12.07.07 az.mz       Update 5.00:
    //                          - no transfer of Jobno from Sales/Purchase Header
    //                          - no Job Budget
    //                          - Currency Code form Job
    // 04  16.08.07 az.mz       Change of sort form field Source Type
    // 05  10.12.07 az.mz       Change Propertie DecimalPlace of field NetAmount to 2:5
    // 06  28.01.08 az.mz       new field "Prices Including VAT" insert
    // 07  28.07.15 mz     835  PageAction Create Adv.Invoice,Sales Adv.Invoice View,Purchase Adv.INvoice View insert
    // 008 2018-03-24  mz       PageAction Create Adv.Invoice changed
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Advance Planning Chart
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // ms
    // stw  Stephan Weidmann
    // psc  patrick Schwarzfischer
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2005-07-15  mr                New Fields
    //                                     5025880 Work Paket Code
    //                                     5025881 Phase Code
    //                                     5025882 Task Code
    //                                     5025883 Step Code
    //                                   new Function
    //                                     GetActivity
    // 02  2007-09-10  ms   3044         New Fields added:
    //                                   - "Source Work Paket Code",
    //                                   - "Source Phase Code", "Source Task Code", "Source Step Code" (visible=no)
    //                                   - "Source Subtype"
    //                                   Fkt. InitRec: calculate new field "Source Subtype"
    //                                   Button "Line": new menuItem "Get Source Work Paket"
    // 03  2008-01-16  ms                New Column with a warningtext added (the calculation of text is in OnAfterGetRecord)
    // 04  2009-08-28  mr   3225         GetDim changed in GetWP
    // 05  2009-11-23  mr   3249         Use Job.InvoiceCurrency
    // 06  2010-04-16  stw  3276         Fix Translation Issues
    // 07  2011-06-06  mr   3360         new field "Milestone Passed"
    // 008 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 009 2012-08-07  stw  63           Reintegration of OnAfterGetCurrRecord
    // 010 2014-06-13  mz                CalcBalance changed (totalBalance without any filter)
    // 011 2015-03-26  mr                function GetActivity redesigned
    // 012 2015-06-22  stw  795          GetActivitySingleLine
    // 013 2017-07-19  stw  1579         Add Call to compare Sales Amounts in Job (only Job!) and Payment Plans
    // 014 2018-04-09  mr                Upgrade AZ to PSA
    // 015 2018-05-30  psc  1895         Integration for HOAI
    //                                   Fields added: 50000 "HOAI Adv. Payment", 50001 ""Posted Closure Inv. No."", 50002 "Canceled", 50003 "Correction for Entry No.", "Fee change necessary"
    //                                   Code added
    //                                   Globals added: ShowHOAI, FeeChangeNecessary
    //                                   PageActions added: AssignHOAIMapping, CreateClosureInvoice, ProcessFeeChange
    //                                   Functions added: CalcFeeChangeNecessary
    //                                   PageProperties changed:
    //                                   - DelayedInsert FROM No TO Yes
    // 016 2018-08-20  stw  2016         Corrected Hoai-IDs
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //                         KT1509       Add ECMBridge-FilePlan and FactBox-Area
    // 003 2022-02-18  MFE     KT1596_01    New functions: EcmAddGuaranteeNoToDocs, EcmRemoveGuaranteeNoFromDocs, SetValuetoArray
    //                                      Guarantee Statement No. - OnValidate: Change "Guarantee Statement"-Docs-connection
    //                                      to "Advanced Planning Entry No."
    // 004 2022-02-21  MFE     KT1596_02    EcmAddGuaranteeNoToDocs: only add No. to Docs if "Vorlage"=False
    // 005 2022-11-30  MFE     HOER46-44    change use of System.Arry from MSCORLIB to ParameterBuilder.Fields()-Array, because .NET-problem
    //                                      with library-version.
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-09-17  DAKO    HIS126       New Field "G/L Account No.", "Posting Date", Condition, "Customer reference No."
    // 002 HIS126  2020-09-22  DAKO    HIS126       New Function "CalcExpRcptDate"
    // 003 HIS146  2020-10-29  DAKO    HIS146       New Fields "Milestone Date", "Milestone User ID"
    // 004 HIS146  2020-11-05  DAKO    HIS146       New Field "Remaining Amount"
    // 005 HIS183  2021-01-19  DAKO    200044061    New Functions "GetSourceAccountName", "GetJobDescription"
    // 006 HIS191  2021-01-28  DAKO    200044856    New Field "Remaining Amount (LCY)" and new Function "CalcRemainingAmtLCY", 004 removed.
    // 007 HIS317  2021-09-01  DAKO    200053195    New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    // 008 HIS381  2022-01-18  DAKO    200065066    New Page Action "Copy selected Lines"
    // 009 HIS387  2022-02-03  DAKO    HIS387       Caption of Field "Date of Invoice" [DEU] changed to "Liefer-/Leistungsdatum"
    // 010 HIS422  2022-03-30  DAKO    HIS422       Take Description from WP
    // 011 HIS422  2022-03-30  DAKO    HIS422       Deny Modification and Deletion when Adv. Inv. No. exists (but Description editable)
    // 012 HIS447  2022-06-15  DAKO    HIS447       New Field "Credit Memo No."
    // 013 HIS     2023-10-18  DAKO    HIS          New Fields "Purch. Inv. Posting Date", "Purchase Remaining Amount",

    Caption = 'Advance Planning';
    DataCaptionFields = "Source Type", "Source No.";
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Advance Planning Entry";

    layout
    {
        area(content)
        {
            group(Control5025851)
            {
                ShowCaption = false;
                field(LineNo; "Source Line No.")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Line No. Filter';
                    Visible = LineNoVisible;

                    trigger OnValidate()
                    begin
                        SourceLineNoC42OnAfterValidate;
                    end;
                }
            }
            repeater(Control67430)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = "Source No.Editable";
                    Visible = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = "Source Line No.Editable";
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Work Package Code"; "Source Work Package Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // start psa02.ms
                        GetSourceActivity;
                        // stop psa02.ms
                    end;
                }
                field("Source Phase Code"; "Source Phase Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Task Code"; "Source Task Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Step Code"; "Source Step Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Account No."; "Source Account No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = "Source Account No.Editable";
                }
                field(GetSourceAccountName; GetSourceAccountName)
                {
                    Caption = 'Source Account Name';
                    Description = 'KVS NEw';
                    Editable = false;
                }
                field("HOAI Adv. Payment"; "HOAI Adv. Payment")
                {
                    ApplicationArea = KVSPSAHOAI;
                    Enabled = ShowHOAI;
                    ToolTip = 'Specifies if the current adv. payment is a HOAI-adv. payment/-closure invoice. These are based on the fee contained in the HOAI service scopes of the job. In this case adv. payments are being defined by assigning them certain HOAI services.';
                    Visible = ShowHOAI;
                }
                field("Planing Type"; "Planing Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Customer Reference No."; "Customer Reference No.")
                {
                    Description = 'HIS New';
                }
                field("Date of Invoice"; "Date of Invoice")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Date of Invoice';
                }
                field("Percent of Amount"; "Percent of Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Amount"; "Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                    DecimalPlaces = 2 : 5;
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = KVSPSAHOAI;
                    Enabled = ShowHOAI;
                    ToolTip = 'Specifies for HOAI advance payments if a previously posted invoice has been canceled by a advance credit memo. By this the HOAI services which have been invoiced by this advance payment need to be invoiced again.';
                    Visible = ShowHOAI;
                }
                field(FeeChangeNecessary; FeeChangeNecessary)
                {
                    ApplicationArea = KVSPSAHOAI;
                    Caption = 'Fee change necessary';
                    Editable = false;
                    Enabled = ShowHOAI;
                    OptionCaption = ' ,Update Amount,Create Correction Invoice,Delete unposted Inv. & update amount';
                    Style = Unfavorable;
                    ToolTip = 'Specifies if a HOAI advance payment is affected by a fee change and hence needs certain steps to deal with that. The necessary steps are based on whether there was already an invoice created/posted for this advance payment. These steps can be executed with the function "Process Fee Change".';
                    Visible = ShowHOAI;
                }
                field("Correction for Entry No."; "Correction for Entry No.")
                {
                    ApplicationArea = KVSPSAHOAI;
                    Enabled = ShowHOAI;
                    ToolTip = 'Specifies for HOAI advance payments if they are corrective invoices created due to a fee change. The field refers the advance payment which has been corrected.';
                    Visible = ShowHOAI;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("G/L Account No."; "G/L Account No.")
                {
                    Description = 'HIS New';
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Description 2"; "Description 2")
                {
                    Description = 'HIS New';
                }
                field("Cumulative Advance"; "Cumulative Advance")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Milestone Passed"; "Milestone Passed")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Refer to Sales"; "Refer to Sales")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Refer to Purchase"; "Refer to Purchase")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Invoice No."; "Advance Invoice No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(CalcExpRcptDate; CalcExpRcptDate)
                {
                    Caption = 'Expected Receipt of Payment';
                    Description = 'HIS New';
                }
                field("Posting Date"; "Posting Date")
                {
                    Description = 'HIS New';
                }
                field("Remaining Amount (LCY)"; CalcRemainingAmtLCY)
                {
                    Caption = 'Remaining Amount Sales (LCY)';
                    Description = 'HIS New';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CustLEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLEntry.SetRange("Document No.", "Advance Invoice No.");
                        CustLEntry.SetRange("Posting Date", "Posting Date");
                        PAGE.RunModal(PAGE::"Customer Ledger Entries", CustLEntry);
                    end;
                }
                field("Purch. Inv. Posting Date"; "Purch. Inv. Posting Date")
                {
                }
                field("Remaining Amount (LCY) Purch"; CalcRemainingAmtLCYPurch)
                {
                    Caption = 'Remaining Amount Purchase (LCY)';
                    Description = 'HIS New';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendLEntry: Record "Vendor Ledger Entry";
                    begin
                        VendLEntry.SetRange("Document No.", "Advance Invoice No.");
                        VendLEntry.SetRange("Posting Date", "Posting Date");
                        PAGE.RunModal(PAGE::"Vendor Ledger Entries", VendLEntry);
                    end;
                }
                field("Posted Closure Inv. No."; "Posted Closure Inv. No.")
                {
                    ApplicationArea = KVSPSAHOAI;
                    Enabled = ShowHOAI;
                    ToolTip = 'Specifies the number of the posted closure invoice.';
                    Visible = ShowHoai;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = "Job No.Editable";
                }
                field(GetJobDescription; GetJobDescription)
                {
                    Caption = 'Job Description';
                    Description = 'HIS New';
                }
                field("Work Package Code"; "Work Package Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        rWorkPackage: Record "Work Package";
                    begin
                        GetActivity;
                        // HIS422.DAKO++
                        if rWorkPackage.Get("Work Package Code") then
                            if Description = '' then begin
                                Description := CopyStr(rWorkPackage.Description, 1, MaxStrLen(Description));
                                "Description 2" := CopyStr(rWorkPackage."Description 2", 1, MaxStrLen("Description 2"));
                                Modify;
                            end;
                        // HIS422.DAKO--
                    end;
                }
                field("Phase Code"; "Phase Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field(WarningText; WarningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Warning';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Guarantee Statement No."; "Guarantee Statement No.")
                {
                    Description = 'HIS New';

                    trigger OnValidate()
                    begin
                        // Start KVS003.mfe
                        if (xRec."Guarantee Statement No." = '') and
                           ("Guarantee Statement No." <> '')
                        then
                            EcmAddGuaranteeNoToDocs("Guarantee Statement No.", "Entry No.");
                        if (xRec."Guarantee Statement No." <> '') and
                           ("Guarantee Statement No." = '')
                        then
                            EcmRemoveGuaranteeNoFromDocs(xRec."Guarantee Statement No.", "Entry No.");
                        // Stop KVS003.mfe
                    end;
                }
                field("Guarantee Statement Status"; "Guarantee Statement Status")
                {
                    Description = 'HIS New';
                }
                field("Milestone Date"; "Milestone Date")
                {
                    Description = 'HIS New';
                }
                field("Milestone UserID"; "Milestone UserID")
                {
                    Description = 'HIS New';
                }
                field("Advance Credit Memo No."; "Advance Credit Memo No.")
                {
                }
            }
            group(Control67451)
            {
                ShowCaption = false;
                field(PlanningType; ActPlanType)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Planning Type';
                    Editable = false;
                    OptionCaption = ',Advance,Closing Invoice';
                    Visible = PlanningTypeVisible;
                }
                field("Filter Zeilennr."; FilterLineNo)
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                    Caption = 'Filter Lineno.';
                    Editable = false;
                }
                field(Balance; Balance + "Adv. Amount" - xRec."Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Balance';
                    Editable = false;
                    Visible = BalanceVisible;
                }
                field(TotalBalance; TotalBalance + "Adv. Amount" - xRec."Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'TotalBalance';
                    Editable = false;
                    Visible = TotalBalanceVisible;
                }
                field(TotalSalesAmount; TotalSalesAmount)
                {
                    Caption = 'Job Proceeds';
                    Description = 'HIS New';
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
                Visible = FilePlanActive;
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
                    ApplicationArea = KVSAZBase;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action("Get Source Work Package")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Source Work Package';
                    Image = TransferToLines;

                    trigger OnAction()
                    begin
                        // start psa02.ms
                        GetSourceActivity;
                        // stop psa02.ms
                    end;
                }
                action("Get Work Package")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Work Package';
                    Image = TransferToLines;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        GetActivity;
                    end;
                }
            }
            group("&Function")
            {
                Caption = '&Function';
                action("Create Adv. Inv. (f. marked)")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Create Adv. Inv. (f. marked)';
                    Image = MakeOrder;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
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
                        // start az07.mz + az008.mz
                        // CurrPage.SETSELECTIONFILTER(advPlanLineLoc);
                        CurrPage.SetSelectionFilter(AdvPlanEntry3);

                        Clear(advMgtLoc);
                        advInvNoLoc := '';
                        advInvCounterLoc := 0;
                        if AdvPlanEntry3.FindFirst then begin
                            if AdvPlanEntry3."Source Type" in [AdvPlanEntry3."Source Type"::Sales, AdvPlanEntry3."Source Type"::Job] then begin
                                advMgtLoc.CreateSalesInvoicesForAdvPlan(AdvPlanEntry3, advInvNoLoc, advInvCounterLoc);
                            end else begin
                                advMgtLoc.CreatePurchInvoicesForAdvPlan(AdvPlanEntry3, advInvNoLoc, advInvCounterLoc);
                            end;

                            if (advInvCounterLoc = 1) then begin
                                if (advInvNoLoc <> '') then begin
                                    if AdvPlanEntry3."Source Type" in [AdvPlanEntry3."Source Type"::Sales, AdvPlanEntry3."Source Type"::Job] then begin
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
                                end;
                            end else
                                if (advInvCounterLoc > 1) then
                                    Message(C_AZ001Loc, advInvNoLoc)
                                else
                                    Message(C_AZ002Loc);
                        end;
                        // stop az07.mz + az008.mz
                    end;
                }
                action(HIS_CreateSalesInvoice)
                {
                    Caption = 'Create Sales Invoice';
                    Description = 'HIS New';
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
                        C_HIS_txtInvoiceCreatedMsg: Label 'Invoice %1 created.';
                        C_HIS_txtNoInvoiceCreatedMSg: Label 'No Invoice created.';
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
                                Message(C_HIS_txtInvoiceCreatedMsg, advInvNoLoc);
                            end;
                        end else begin
                            Message(C_HIS_txtNoInvoiceCreatedMSg);
                        end;
                        // HIS126.DAKO--
                    end;
                }
                action("Copy selected Lines")
                {
                    Caption = 'Copy selected Lines';
                    Image = Copy;

                    trigger OnAction()
                    var
                        rPmtAdv: Record "Advance Planning Entry";
                        rNewPmtAdv: Record "Advance Planning Entry";
                        fQtyEnter: Page "Quantity Enter";
                        CopyQty: Decimal;
                        i: Integer;
                        CopyQtyInt: Integer;
                        NextEntryNo: Integer;
                    begin
                        // HIS381.DAKO++
                        CurrPage.SetSelectionFilter(rPmtAdv);
                        fQtyEnter.SetQuantity(1, HISEnterNoOfCopiesTxt);
                        if fQtyEnter.RunModal = ACTION::OK then begin
                            CopyQty := fQtyEnter.GetQuantity;
                            if CopyQty = 0 then
                                exit;
                            CopyQtyInt := Round(CopyQty, 1);

                            rNewPmtAdv.LockTable;
                            if rNewPmtAdv.FindLast then
                                NextEntryNo := rNewPmtAdv."Entry No." + 1
                            else
                                NextEntryNo := 1;

                            for i := 1 to CopyQtyInt do begin
                                if rPmtAdv.FindSet then begin
                                    repeat
                                        rNewPmtAdv.Init;
                                        rNewPmtAdv.TransferFields(rPmtAdv);
                                        rNewPmtAdv."Entry No." := NextEntryNo;
                                        rNewPmtAdv."Advance Invoice No." := '';
                                        rNewPmtAdv.Canceled := false;
                                        rNewPmtAdv."Milestone Date" := 0D;
                                        rNewPmtAdv."Milestone Passed" := false;
                                        rNewPmtAdv."Milestone UserID" := '';
                                        rNewPmtAdv."Posted Closure Inv. No." := '';
                                        rNewPmtAdv."Posting Date" := 0D;
                                        rNewPmtAdv.Insert(true);
                                        NextEntryNo += 1;
                                    until rPmtAdv.Next = 0;
                                end;
                            end;
                        end;
                        // HIS381.DAKO--
                    end;
                }
            }
            group("&Documents")
            {
                Caption = '&Documents';
                action("Sales Adv.Inv. View")
                {
                    ApplicationArea = KVSAZBase;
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
                    ApplicationArea = KVSAZBase;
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
        area(processing)
        {
            action(AssignHOAIMapping)
            {
                ApplicationArea = KVSPSAHOAI;
                Caption = 'Assign HOAI Services';
                Enabled = ShowHOAI AND "HOAI Adv. Payment";
                Image = GetLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Assign the HOAI services which should be invoiced with the currently selected HOAI advance payment. Based on the assigned services the invoicing amaount will be calculated automatically.';
                Visible = ShowHOAI;

                trigger OnAction()
                var
                    JobHOAIFeeInvoicingMatrixLoc: Page "Job HOAI Fee Invoicing Matrix";
                begin
                    // Start PSA015.psc
                    TestField("HOAI Adv. Payment", true);
                    TestField("Planing Type", "Planing Type"::Advance);
                    if ("Correction for Entry No." <> 0) or (IsCorrectedBy <> 0) or ("Advance Invoice No." <> '') then
                        JobHOAIFeeInvoicingMatrixLoc.SetReadOnlyMode(true);
                    JobHOAIFeeInvoicingMatrixLoc.SetAdvPlanningEntry(Rec);
                    JobHOAIFeeInvoicingMatrixLoc.SetJob("Job No.");
                    JobHOAIFeeInvoicingMatrixLoc.RunModal;
                    // Stop PSA015.psc
                end;
            }
            action(CreateClosureInvoice)
            {
                ApplicationArea = KVSPSAHOAI;
                Caption = 'Create Closure Invoice';
                Enabled = ShowHOAI AND ("Planing Type" = 2);
                Image = MakeOrder;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Creates a closure invoice for the currently selected position and opens it in a new window.';
                Visible = ShowHOAI;

                trigger OnAction()
                var
                    HOAIInvoiceMgtLoc: Codeunit "HOAI Invoice Mgt";
                begin
                    // Start PSA015.psc
                    HOAIInvoiceMgtLoc.CreateClosureInvoiceByAdvPlan(Rec);
                    // Stop PSA015.psc
                end;
            }
            action(ProcessFeeChange)
            {
                ApplicationArea = KVSPSAHOAI;
                Caption = 'Process Fee Change';
                Enabled = ShowHOAI AND "HOAI Adv. Payment";
                Image = CalculateCost;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Executes the action specied in the field "Fee change necessary" for all selected positions.';
                Visible = ShowHOAI;

                trigger OnAction()
                var
                    HOAIInvoiceMgtLoc: Codeunit "HOAI Invoice Mgt";
                    AdvancePlanningEntryLoc: Record "Advance Planning Entry";
                begin
                    // Start PSA015.psc
                    CurrPage.SetSelectionFilter(AdvancePlanningEntryLoc);
                    HOAIInvoiceMgtLoc.ProcessFeeChangeForAdvPlEntry(AdvancePlanningEntryLoc);
                    // Stop PSA015.psc
                end;
            }
            group("Compare Sales Amount/Payment Plan")
            {
                Caption = 'Compare Sales Amount/Payment Plan';
                Image = Bank;
                ToolTip = '^';
                action("Actual Line")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Actual Line';
                    Image = CompareCost;

                    trigger OnAction()
                    begin
                        // START PSA013.stw
                        CheckPaymentPlanTotal(2);
                        // STOP PSA013.stw
                    end;
                }
                action("Marked Lines")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Marked Lines';
                    Image = CompareCost;

                    trigger OnAction()
                    var
                        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
                    begin
                        // START PSA013.stw
                        CurrPage.SetSelectionFilter(AdvancePlanningEntryLoc);
                        CheckPaymentPlanTotalMultiple(AdvancePlanningEntryLoc);
                        // STOP PSA013.stw
                    end;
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
        // start psa03.ms
        if not CalcWarningText(WarningText) then
            WarningText := '';
        // stop psa03.ms

        // Start PSA015.psc
        CalcFeeChangeNecessary;
        // Stop PSA015.psc
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        // HIS422.DAKO++
        TestField("Advance Invoice No.", '');
        // HIS422.DAKO--
    end;

    trigger OnInit()
    begin
        "Job No.Editable" := true;
        "Source Account No.Editable" := true;
        "Source Line No.Editable" := true;
        "Source No.Editable" := true;
        LineNoVisible := true;
        PlanningTypeVisible := true;
        TotalBalanceVisible := true;
        BalanceVisible := true;

        // START PSA013.stw
        JobSetup.Get;
        // STOP PSA013.stw
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if LineReference then
            PlanSumLine
        else
            PlanSumTotal;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // HIS422.DAKO++
        if "Advance Invoice No." <> '' then
            if (Description = xRec.Description) and ("Description 2" = xRec."Description 2") and
               ("Milestone Passed" = xRec."Milestone Passed") then
                Error(HISNoModificationAllowedErr);
        // HIS422.DAKO--
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitRec;
        UpdateBalance;
        Balance := Balance + xRec."Adv. Amount";
        TotalBalance := TotalBalance + xRec."Adv. Amount";
        // HIS126.DAKO++
        TotalSalesAmount := CalcSalesAmountPSP;
        RemainingAmount := TotalSalesAmount - TotalBalance;
        // HIS126.DAKO--
    end;

    trigger OnOpenPage()
    var
        HOAILicenseMgtLoc: Codeunit "HOAI License Mgt";
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        LineReference := false;
        SetRange("Source No.");
        SetRange("Source Line No.");
        "Source Line No." := 0;
        SetCurrentKey("Entry No.");
        if SourceType2 = SourceType2::Sales then begin
            SetRange("Source Type", SourceType2);
            if NotComplete then begin
                SetRange("Source No.", SalesHead2."No.");
                BlockFields;
            end
        end else
            if SourceType2 = SourceType2::Purchase then begin
                SetRange("Source Type", SourceType2);
                if NotComplete then begin
                    SetRange("Source No.", PurchHead2."No.");
                    BlockFields;
                end
            end else
                if SourceType2 = SourceType2::Job then begin
                    SetRange("Source Type", SourceType2);
                    if NotComplete then begin
                        SetRange("Source No.", Job2."No.");
                        BlockFields;
                    end
                end;

        // Start PSA015.psc
        ShowHOAI := HOAILicenseMgtLoc.CheckHOAIIsActive(false) and (SourceType2 = SourceType2::Job);
        if ShowHOAI then
            SetCurrentKey("Source Type", "Source No.", "Date of Invoice", "Planing Type");
        // Stop PSA015.psc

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
        AdvPlanEntry3: Record "Advance Planning Entry";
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
        _PSA_: Boolean;
        JobSetup: Record "Jobs Setup";
        WarningText: Text[250];
        [InDataSet]
        ShowHOAI: Boolean;
        FeeChangeNecessary: Option " ","Update Amount","Create Correction Entry","Delete unposted Inv.";
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        _HISV_: Boolean;
        TotalSalesAmount: Decimal;
        RemainingAmount: Decimal;
        HISNoModificationAllowedErr: Label 'It is not allowed to modify this record.';
        HISEnterNoOfCopiesTxt: Label 'Enter quantity of copies';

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
                    //start psa014.mr
                    "Job No." := SalesHead2."Job No.";
                    //stop psa014.mr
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
                        //start psa014.mr
                        "Job No." := PurchHead2."Job No.";
                        //stop psa014.mr
                    end;
                end else begin
                    // Projekt
                    "Source No." := Job2."No.";
                    Validate("Source Account No.", Job2."Bill-to Customer No.");
                    "Payment Terms Code" := '';
                    "Planing Type" := "Planing Type"::Advance;
                    "Currency Code" := Job2."Invoice Currency Code";
                    "Job No." := Job2."No.";
                    if Customer.Get(Job2."Bill-to Customer No.") then
                        "Payment Terms Code" := Customer."Payment Terms Code";

                    // start psa02.ms
                    "Source Subtype" := Job2."Adv./Paym. Planing Level";
                    // stop psa02.ms
                    // HIS.DAKO++
                    JobSetup.Get;
                    if JobSetup."Adv. Payment Term from Job" then
                        "Payment Terms Code" := Job2."Payment Terms Code";
                    // HIS.DAKO--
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
                //start psa014.mr
                Job2.CalcFields(Job2."Budgeted Price (LCY)");
                //stop psa014.mr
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
        // HIS447.DAKO++
        TempAdvPlanEntry.SetRange("Advance Credit Memo No.", '');
        // HIS447.DAKO--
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

    local procedure CalcFeeChangeNecessary()
    var
        HOAIInvoiceMgtLoc: Codeunit "HOAI Invoice Mgt";
    begin
        // Start PSA015.psc
        if ShowHOAI then begin
            FeeChangeNecessary := HOAIInvoiceMgtLoc.CalcFeeChangeNecessaryForAdvPlEntry(Rec);
        end;
        // Stop PSA015.psc
    end;

    local procedure _HISF_()
    begin
    end;

    local procedure CalcSalesAmountPSP(): Decimal
    var
        JobLoc: Record Job;
    begin
        // HIS126.DAKO++
        if "Source Type" <> "Source Type"::Job then
            exit(0);
        if not JobLoc.Get("Source No.") then
            exit(0);
        JobLoc.CalcFields("Job Proceeds");
        exit(JobLoc."Job Proceeds");
        // HIS126.DAKO--
    end;

    local procedure CalcExpRcptDate(): Date
    var
        rPaymentTerms: Record "Payment Terms";
    begin
        // HIS126.DAKO++
        if "Payment Terms Code" = '' then
            exit(0D);

        if not rPaymentTerms.Get("Payment Terms Code") then begin
            exit(0D);
        end;
        if "Posting Date" <> 0D then
            exit(CalcDate(rPaymentTerms."Due Date Calculation", "Posting Date"));
        if "Date of Invoice" <> 0D then
            exit(CalcDate(rPaymentTerms."Due Date Calculation", "Date of Invoice"));
        exit(0D);
        // HIS126.DAKO--
    end;

    local procedure GetSourceAccountName(): Text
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

    local procedure GetJobDescription(): Text
    var
        Job: Record Job;
    begin
        //HIS183.DAKO++
        if Job.Get("Job No.") then
            exit(Job.Description);
        exit('');
        // HIS183.DAKO--
    end;

    local procedure CalcRemainingAmtLCY(): Decimal
    var
        CustLEntry: Record "Cust. Ledger Entry";
    begin
        // HIS191.DAKO++
        if "Advance Invoice No." = '' then
            exit(0);
        CustLEntry.SetRange("Document No.", "Advance Invoice No.");
        CustLEntry.SetRange("Posting Date", "Posting Date");
        if not CustLEntry.FindFirst then begin
            exit(0);
        end;
        if not CustLEntry.Open then begin
            exit(0);
        end;
        CustLEntry.CalcFields("Remaining Amt. (LCY)");
        exit(CustLEntry."Remaining Amt. (LCY)");
        // HIS191.DAKO--
    end;

    local procedure CalcRemainingAmtLCYPurch(): Decimal
    var
        VendLEntry: Record "Vendor Ledger Entry";
    begin
        // HIS191.DAKO++
        if "Advance Invoice No." = '' then
            exit(0);
        VendLEntry.SetRange("Document No.", "Advance Invoice No.");
        VendLEntry.SetRange("Posting Date", "Posting Date");
        if not VendLEntry.FindFirst then begin
            exit(0);
        end;
        if not VendLEntry.Open then begin
            exit(0);
        end;
        VendLEntry.CalcFields("Remaining Amt. (LCY)");
        exit(VendLEntry."Remaining Amt. (LCY)");
        // HIS191.DAKO--
    end;

    local procedure CalcExpRcptDatePurch(): Date
    var
        rPaymentTerms: Record "Payment Terms";
    begin
        // HIS126.DAKO++
        if "Payment Terms Code" = '' then
            exit(0D);

        if not rPaymentTerms.Get("Payment Terms Code") then begin
            exit(0D);
        end;
        if "Posting Date" <> 0D then
            exit(CalcDate(rPaymentTerms."Due Date Calculation", "Posting Date"));
        if "Date of Invoice" <> 0D then
            exit(CalcDate(rPaymentTerms."Due Date Calculation", "Date of Invoice"));
        exit(0D);
        // HIS126.DAKO--
    end;

    local procedure _ECMF_()
    begin
    end;

    local procedure EcmAddGuaranteeNoToDocs(GuaranteeNoPar: Code[20]; AnzahlPlanLfdNrPar: Integer): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParamaterLoc: Text;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        HitCountLoc: Integer;
        AnzahlPlanLfdNrText: Text[30];
        _VORLAGE_: Integer;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        iLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        lLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        ParameterErrorLoc: Boolean;
        UpdateOkLoc: Boolean;
        ParameterLoc: Text;
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        MyFieldValueLoc: Text;
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
        QueryCategoryLoc: Text;
    begin
        // Start KVS003.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

        AnzahlPlanLfdNrText := Format(AnzahlPlanLfdNrPar);
        ParameterBuilderLoc.Category := 'PSA';
        ParameterBuilderLoc.AddField('BelegNr', GuaranteeNoPar, true, true, 60000, false, 'String');
        // Start KVS004
        ParameterBuilderLoc.AddField('Vorlage', false, true, true, 60001, false, 'Bool');
        // Stop KVS004
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if (QueryCategoryLoc = 'PSA/Verkauf/Buergschaften') or (QueryCategoryLoc = 'PSA/Einkauf/Buergschaften') then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    // Start KVS005.mfe
                    //      ECMFieldList := ParameterBuilderLoc.Fields();
                    // Stop KVS005.mfe
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    //Get all fields by name from parameter 'AnzahlPlanLfdNr' and build the current array of process numbers
                    // Start KVS005.mfe
                    //      FOREACH ECMField IN ECMFieldList DO BEGIN
                    foreach ECMField in ParameterBuilderLoc.Fields() do begin
                        // Stop KVS005.mfe
                        if ECMField.Name = 'AnzahlPlanLfdNr' then begin
                            kLoc += 1;
                            arrayCurrVorgangsNrLoc[kLoc] := Format(ECMField.Value);
                            if arrayCurrVorgangsNrLoc[kLoc] = AnzahlPlanLfdNrText then
                                AnzPlanLfdNrFouncLoc := true;
                        end;
                    end;
                    // AnzPlanLfdNr already exists, then do not add multiple times
                    if AnzPlanLfdNrFouncLoc = false then begin

                        // Add AnzPlanLfdNr in value table 'arrayCurrVorgangsNrLoc'
                        kLoc += 1;
                        SetValuetoArray(arrayCurrVorgangsNrLoc, kLoc, AnzahlPlanLfdNrText);

                        //Building a new parameter string with all fields in the array of AnzahlPlanLfdNrText
                        ParameterBuilderLoc.Clear();
                        for jLoc := 1 to kLoc do begin
                            ParameterBuilderLoc.AddField('AnzahlPlanLfdNr', arrayCurrVorgangsNrLoc[jLoc], true, true, 0, false, 'String');
                        end;
                        //Get the new parameter string from the paramBuilder
                        ParameterUpdLoc := ParameterBuilderLoc.GetParameterString();
                        //Merge the new parameter string to the parameter string from the found document.
                        //  Existing fields and field values were ignored.
                        ParameterNewLoc := ParameterBuilderLoc.Update(ParameterLoc2, ParameterUpdLoc, true);

                        //Set the expanded field list and update the document
                        if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                            UpdateOkLoc := QueryLoc.Update;
                            if not UpdateOkLoc then begin
                                Error(ERROR002);
                                exit(false);
                            end;
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS003.mfe
    end;

    local procedure EcmRemoveGuaranteeNoFromDocs(GuaranteeNoPar: Code[20]; AnzahlPlanLfdNrPar: Integer): Boolean
    var
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParamaterLoc: Text;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        ParameterBuilderNewLoc: DotNet ParameterBuilder;
        HitCountLoc: Integer;
        AnzahlPlanLfdNrText: Text[30];
        _VORLAGE_: Integer;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        iLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        lLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        ParameterErrorLoc: Boolean;
        UpdateOkLoc: Boolean;
        ParameterLoc: Text;
        ParameterLoc2: Text;
        ParameterNewLoc: Text;
        QueryCategoryLoc: Text;
        MyFieldNameLoc: Text;
        MyFieldTypeLoc: Text;
        SequenceNoLoc: Integer;
        MyFieldValueLoc: Variant;
    begin
        // Start KVS003.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

        AnzahlPlanLfdNrText := Format(AnzahlPlanLfdNrPar);
        ParameterBuilderLoc.Category := 'PSA';
        ParameterBuilderLoc.AddField('BelegNr', GuaranteeNoPar, true, true, 1, true, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if (QueryCategoryLoc = 'PSA/Verkauf/Buergschaften') or (QueryCategoryLoc = 'PSA/Einkauf/Buergschaften') then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    // Start KVS005.mfe
                    //      ECMFieldList := ParameterBuilderLoc.Fields();
                    // Stop KVS005.mfe
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    //Get all fields by name from parameter 'AnzahlPlanLfdNr' and build the current array of process numbers
                    ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;
                    // Start KVS005.mfe
                    //      FOREACH ECMField IN ECMFieldList DO BEGIN
                    foreach ECMField in ParameterBuilderLoc.Fields() do begin
                        // Stop KVS005.mfe
                        MyFieldValueLoc := ECMField.Value;
                        MyFieldNameLoc := Format(ECMField.Name);
                        MyFieldTypeLoc := Format(ECMField.DataType);
                        if MyFieldNameLoc = 'AnzahlPlanLfdNr' then begin
                            if Format(MyFieldValueLoc) = AnzahlPlanLfdNrText then begin
                                AnzPlanLfdNrFouncLoc := true;
                            end else begin
                                SequenceNoLoc := 10000 + kLoc;
                                ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                                kLoc += 1;
                            end;
                        end else begin
                            SequenceNoLoc := 10000 + kLoc;
                            ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                            kLoc += 1;
                        end;
                    end;
                    // AnzPlanLfdNr already exists, then update without AnzPlanLfdNr
                    if AnzPlanLfdNrFouncLoc = true then begin
                        ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                        //        MESSAGE(ParameterNewLoc);
                        //Set the new field list and update the document
                        if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                            UpdateOkLoc := QueryLoc.Update;
                            if not UpdateOkLoc then begin
                                Error(ERROR002);
                                exit(false);
                            end;
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS003.mfe
    end;

    local procedure SetValuetoArray(var ReturnValueVar: array[1000] of Text; var iVar: Integer; NewValuePar: Text)
    var
        jLoc: Integer;
        ValueExistsLoc: Boolean;
    begin
        // Start KVS003.mfe
        // Filled Returnvaluearray from function GetAlternativeValue
        if NewValuePar = '' then begin
            exit;
        end;
        ValueExistsLoc := false;
        for jLoc := 1 to iVar do begin
            if ReturnValueVar[jLoc] = NewValuePar then begin
                ValueExistsLoc := true;
            end;
        end;
        if (ValueExistsLoc = false) then begin
            iVar += 1;
            ReturnValueVar[iVar] := NewValuePar;
        end;
        // Stop KVS003.mfe
    end;
}

