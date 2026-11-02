// HOER83-102: Copy of page 5026071 "KVSPSAInvoice Suggestion" (KUMAVISION project 25.6, branch Hoermann-25.5) including the HIS
// page extension 50194 "HISKVSPSAInvoice Suggestion", optimized for large suggestions. The standard page stays as fallback.
// - OnAfterGetRecord reads nothing from the database per line: "Qty. Usage", the step description and the sales order checks
//   of FillInfoText/CheckSalesLineExist come from caches of HISInvoiceSuggestionMgt (one query per job, one read per sales order).
// - References to deleted sales orders/lines are removed when the page is opened (the standard page only did it in memory
//   while showing the lines).
// - The internal functions of KUMAVISION project are replaced by the copies in HISInvoiceSuggestionMgt and HISChangeSalesLine.
page 50134 HISInvoiceSuggestion
{
    ApplicationArea = All;
    Caption = 'Invoice Suggestion (Optimized)';
    InsertAllowed = false;
    PageType = Worksheet;
    Permissions =
        tabledata "Job Ledger Entry" = r;
    SaveValues = true;
    SourceTable = "KVSPSAInvoice Suggestion Line";
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            field(CurrentJnlBatchNameFld; GlobalCurrentJnlBatchName)
            {
                Caption = 'Suggestion Name';
                Lookup = true;
                ToolTip = ' ', Locked = true;

                trigger OnValidate()
                begin
                    GlobalInvoiceSuggestionMgt.CheckName(GlobalCurrentJnlBatchName, Rec);
                    CurrPage.SaveRecord();
                    GlobalInvoiceSuggestionMgt.SetName(GlobalCurrentJnlBatchName, Rec);
                    CleanUpSalesOrderReferences();
                    CurrPage.Update(false);
                end;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SaveRecord();
                    GlobalInvoiceSuggestionMgt.LookupName(GlobalCurrentJnlBatchName, Rec);
                    CleanUpSalesOrderReferences();
                    CurrPage.Update(false);
                end;
            }
            repeater(RepeaterControl)
            {
                FreezeColumn = DescriptionFld;
                IndentationColumn = Rec.Indentation;
                IndentationControls = NameFld;
                ShowAsTree = true;
                field(CustomerNo; Rec."Customer No.")
                {
                    Editable = false;
                    HideValue = GlobalCustomerNoHideValue;
                    ShowCaption = false;
                }
                field(NameFld; Rec.Name)
                {
                    Editable = false;
                    StyleExpr = GlobalPrintBoldStyle;
                }
                field(PhaseCode; Rec."Phase Code")
                {
                    HideValue = GlobalHideValueInSumLine;
                    StyleExpr = GlobalPrintBoldStyle;
                    Visible = false;
                }
                field(TaskCode; Rec."Task Code")
                {
                    HideValue = GlobalHideValueInSumLine;
                    StyleExpr = GlobalPrintBoldStyle;
                    Visible = false;
                }
                field(StepCode; Rec."Step Code")
                {
                    HideValue = GlobalHideValueInSumLine;
                    StyleExpr = GlobalPrintBoldStyle;
                    Visible = false;
                }
                // From HISKVSPSAInvoice Suggestion, the FlowField HISStepDescription is read from the cache of HISInvoiceSuggestionMgt
                field(HISStepDescription; GlobalStepDescription)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISStepDescription);
                    Editable = false;
                }
                field(BudgetLineNo; Rec."Budget Line No.")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field(ToDoNo; Rec."To-Do No.") { }
                field(InvoicingType; Rec."KVSPSAInvoicing Type")
                {
                    StyleExpr = GlobalMyStyle;
                }
                field(InvoicingIntegration; Rec."Invoicing Integration")
                {
                    OptionCaption = 'WBS Line,Budget Lines,Line Activities, ,Blank';
                    Visible = false;
                }
                field(PostingDate; Rec."Posting Date") { }
                field(EfficiencyDate; Rec."Efficiency Date") { }
                field(TypeFld; Rec.Type) { }
                field(No; Rec."No.") { }
                field(DescriptionFld; Rec.Description)
                {
                    Editable = GlobalDescriptionEditable;
                    StyleExpr = GlobalMyStyle;
                }
                field(Description2; Rec."Description 2") { }
                field("KVSPSAEfficiency Resource Name"; Rec."KVSPSAEfficiency Resource Name") { }
                field(JobLedgerComment; Rec."Job Ledger Comment")
                {
                    trigger OnValidate()
                    begin
                        Rec.OpenLedgerEntryComment();
                    end;
                }
                field(WorkTypeCode; Rec."Work Type Code") { }
                field(UnitofMeasureCode; Rec."Unit of Measure Code") { }
                field(QuantityFld; Rec.Quantity)
                {
                    Editable = false;
                    StyleExpr = GlobalMyStyleQtys;
                }
                field(QuantityInvoiced; Rec."Quantity Invoiced")
                {
                    StyleExpr = GlobalPrintBoldStyle;
                }
                // The FlowField "Qty. Usage" is read from the cache of HISInvoiceSuggestionMgt (one query per job)
                field(QtyUsage; GlobalQtyUsage)
                {
                    BlankZero = true;
                    CaptionClass = '3,' + Rec.FieldCaption("Qty. Usage");
                    DecimalPlaces = 0 : 5;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        DrillDownQtyUsage();
                    end;
                }
                field(CurrencyCode; Rec."Currency Code") { }
                field(UnitPrice; Rec."Unit Price")
                {
                    Editable = false;
                }
                field(SalesTotalAmount; Rec."Sales Total Amount")
                {
                    StyleExpr = GlobalMyStyle;
                }
                field(AmountInvoiced; Rec."Amount Invoiced")
                {
                    StyleExpr = GlobalPrintBoldStyle;
                }
                field(OutstandingSalesTotalPrice; Rec."Outstanding Sales Total Price")
                {
                    Caption = 'Unbilled Work';
                    StyleExpr = GlobalPrintBoldStyle;
                }
                field(InvoicingUnitofMeasureCode; Rec.KVSPSAInvoicUnitOfMeasureCode) { }
                field(DeductionQuantity; Rec."Invoicing Quantity")
                {
                    Caption = 'Invoice Qty.';
                    Editable = GlobalDeductionQtyEditable;
                    StyleExpr = GlobalMyStyleQtys;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(DeductionAmount; Rec."Deduction Amount")
                {
                    Editable = Rec."Fixed Price with Quantity 1";
                    StyleExpr = GlobalMyStyle;
                }
                field(FixedPricewithQuantity1; Rec."Fixed Price with Quantity 1") { }
                field(InvoicingDelimitationAmount; Rec."Invoicing Delimitation Amount") { }
                field(RestAmounttoDelimination; Rec."Rest Amount to Delimination")
                {
                    BlankZero = true;
                    StyleExpr = GlobalDelimitationStyle;
                }
                field(LineDiscount; Rec."Line Discount %") { }
                field(LineDiscountAmount; Rec."Line Discount Amount")
                {
                    StyleExpr = GlobalPrintBoldStyle;
                }
                field(InvoiceAmount; Rec."Invoice Amount")
                {
                    Caption = 'Total Line Amount';
                    StyleExpr = GlobalMyStyle;
                }
                field(SellToCustomerNo; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    HideValue = GlobalHideValueInSumLine;
                    Visible = false;
                }
                field(CrossRefSalesOrder; Rec."Cross-Ref. Sales Order")
                {
                    HideValue = GlobalHideValueInSumLine;
                }
                field(CrossRefSalesOrderLine; Rec."Cross-Ref. Sales Order Line")
                {
                    HideValue = GlobalHideValueInSumLine;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SalesLine: Record "Sales Line";
                        SalesLineForm: Page "Sales Lines";
                    begin
                        SalesLine.FilterGroup(2);
                        SalesLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
                        SalesLine.SetRange("Document No.", Rec."Cross-Ref. Sales Order");
                        SalesLine.SetRange(Type, SalesLine.Type::"G/L Account", SalesLine.Type::Resource);
                        SalesLine.FilterGroup(0);
                        if SalesLine.Get(Enum::"Sales Document Type"::Order, Rec."Cross-Ref. Sales Order", Rec."Cross-Ref. Sales Order Line") then;
                        SalesLineForm.SetRecord(SalesLine);
                        SalesLineForm.SetTableView(SalesLine);
                        SalesLineForm.RunModal();
                    end;
                }
                field(ProblemID; Rec."Problem ID") { }
                field(ProblemtextFld; Rec.Problemtext) { }
                field(InfotextFld; Rec.Infotext) { }
                // HOER84-27: Editable depends on the row itself. The former global variable was only set in OnAfterGetCurrRecord,
                // so after CurrPage.Update all rows got the state of the current line (e.g. a sum line) and clicks were ignored.
                field(PrepareSalesOrder; Rec."Prepare Sales Order")
                {
                    Editable = not Rec.SumLine;

                    trigger OnValidate()
                    begin
                        UpdatePageAfterMarkingLine();
                    end;
                }
                field(Invoicesalesorderline; Rec."Invoice sales order line")
                {
                    Editable = not Rec.SumLine;

                    trigger OnValidate()
                    begin
                        UpdatePageAfterMarkingLine();
                    end;
                }
                field(CreatedirectInvoiceline; Rec."Create direct Invoiceline")
                {
                    Editable = not Rec.SumLine;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
            }
            group(Control5025910)
            {
                ShowCaption = false;
                fixed(FixedLayoutControl)
                {
                    ShowCaption = false;
                    group(JobAmount)
                    {
                        Caption = 'Project Amount';
                        field(InvoicedFld; GlobalInvoiced)
                        {
                            Caption = 'Invoiced';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(BudgetLeftFld; GlobalBudgetLeft)
                        {
                            Caption = 'Remaining Budget';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(PrepInSalesLinetoInvPSPFld; GlobalPrepInSalesLinetoInvPSP)
                        {
                            Caption = 'Prepared for Billing';
                            ToolTip = ' ', Locked = true;
                        }
                        field(MarkedToInvoiceFld; GlobalMarkedToInvoice)
                        {
                            Caption = 'To Invoice on Order';
                            Editable = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = ' ', Locked = true;
                        }
                        field(InvResult; GlobalInvoiceResult)
                        {
                            Caption = 'Budget After Billing';
                            Editable = false;
                            StyleExpr = GlobalInvoiceResultStyle;
                            ToolTip = ' ', Locked = true;
                        }
                    }
                    group(SalesLineAmount)
                    {
                        Caption = 'Sales Line Amount';
                        field(InvoicedSalesLineFld; GlobalInvoicedSalesLine)
                        {
                            Caption = 'Invoiced';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(BudgetLeftSalesLineFld; GlobalBudgetLeftSalesLine)
                        {
                            Caption = 'Remaining Budget';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(PreparedInSalesLinetoInvFld; GlobalPreparedInSalesLinetoInv)
                        {
                            ShowCaption = false;
                        }
                        field(MarkedToInvoiceSalesLineFld; GlobalMarkedToInvoiceSalesLine)
                        {
                            Caption = 'To Invoice on Order';
                            Editable = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = ' ', Locked = true;
                        }
                        field(InvResultSalesLineFld; GlobalInvoiceResultSalesLine)
                        {
                            Caption = 'Budget After Billing';
                            Editable = false;
                            StyleExpr = GlobalInvoiceResultSalesLineStyle;
                            ToolTip = ' ', Locked = true;
                        }
                    }
                    group(Currency)
                    {
                        Caption = 'Currency';
                        field(CC1; Rec."Currency Code") { }
                        field(CC2; Rec."Currency Code") { }
                        field(CC3; Rec."Currency Code") { }
                        field(CC4; Rec."Currency Code") { }
                        field(CC5; Rec."Currency Code") { }
                    }
                    group(SalesLineQty)
                    {
                        Caption = 'Sales Line Qty.';
                        field(InvoicedSalesLineQtyFld; GlobalInvoicedSalesLineQty)
                        {
                            Caption = 'Invoiced';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(BudgetLeftSalesLineQtyFld; GlobalBudgetLeftSalesLineQty)
                        {
                            Caption = 'Remaining Budget';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(PreparedInSalesLinetoInvQtyFld; GlobalPreparedInSalesLinetoInvQty)
                        {
                            ShowCaption = false;
                        }
                        field(MarkedToInvoiceSalesLineQtyFld; GlobalMarkedToInvoiceSalesLineQty)
                        {
                            Caption = 'To Invoice on Order';
                            Editable = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = ' ', Locked = true;
                        }
                        field(InvResultSalesLineQtyFld; GlobalInvoiceResultSalesLineQty)
                        {
                            Caption = 'Budget After Billing';
                            Editable = false;
                            StyleExpr = GlobalInvoiceResultSalesLineQtyStyle;
                            ToolTip = ' ', Locked = true;
                        }
                    }
                    group(CustomerCaptionGroup)
                    {
                        Caption = '', Locked = true;
                        field(CustomerNoLblFld; CustomerNoLbl)
                        {
                            ShowCaption = false;
                        }
                        field(CustomerNameLblFld; CustomerNameLbl)
                        {
                            ShowCaption = false;
                        }
                        field(JobDescriptionLblFld; JobDescriptionLbl)
                        {
                            ShowCaption = false;
                        }
                        field(WPNameLblFld; WPNameLbl)
                        {
                            ShowCaption = false;
                        }
                        field(ToDoDescriptionLblFld; ToDoDescriptionLbl)
                        {
                            ShowCaption = false;
                        }
                    }
                    group(CustomerValueGroup)
                    {
                        Caption = '', Locked = true;
                        field(_CustomerNo; Rec."Customer No.")
                        {
                            Caption = 'Customer No.';
                            Editable = false;
                        }
                        field(CustomerName; Rec."Customer Name")
                        {
                            Caption = 'Customer Name';
                            Editable = false;
                        }
                        field(JobDescription; GlobalJob.Description)
                        {
                            Caption = 'Project Description';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(WPNameFld; GlobalWPName)
                        {
                            Caption = 'WP Description';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                        field(ToDoDescriptionFld; GlobalToDoDescription)
                        {
                            Caption = 'Line Activity Description';
                            Editable = false;
                            ToolTip = ' ', Locked = true;
                        }
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(JobLedgerEntryCommentFactBox; KVSPSAJobLedgerEntryCommentsFB)
            {
                SubPageLink =
                    "Table No." = const(Database::"Job Ledger Entry"),
                    "No." = field("Job Ledger Entry No.");
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(ShowPSP)
            {
                Caption = 'Show WBS';
                Image = ResourcePlanning;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    Job: Record Job;
                begin
                    if Job.Get(Rec."Job No.") then
                        Job.KVSPSAShowPSP();
                end;
            }
            action(Card)
            {
                Caption = 'Card';
                Image = EditLines;
                ShortcutKey = 'Shift+F7';
                ToolTip = 'Opens the card of the customer, project, resource, item or G/L Account, depending on the indentation level of the record.';

                trigger OnAction()
                var
                    Customer: Record Customer;
                    GLAccount: Record "G/L Account";
                    Item: Record Item;
                    Job: Record Job;
                    Resource: Record Resource;
                begin
                    case Rec.Indentation of
                        0:
                            begin
                                Customer.SetRange("No.", Rec."Customer No.");
                                Page.Run(Page::"Customer Card", Customer);
                            end;
                        2:
                            if Rec."Document Type" = Rec."Document Type"::Jobs then begin
                                Job."No." := Rec."Job No.";
                                Page.Run(Page::"Job Card", Job);
                            end;
                        else
                            if Rec."No." <> '' then
                                case Rec.Type of
                                    Rec.Type::Item:
                                        begin
                                            Item."No." := Rec."No.";
                                            Page.Run(Page::"Item Card", Item);
                                        end;
                                    Rec.Type::Resource:
                                        begin
                                            Resource."No." := Rec."No.";
                                            Page.Run(Page::"Resource Card", Resource);
                                        end;
                                    Rec.Type::"G/L Account":
                                        begin
                                            GLAccount."No." := Rec."No.";
                                            Page.Run(Page::"G/L Account Card", GLAccount);
                                        end;
                                end;
                    end;
                end;
            }
            action(ShowJobLedgerEntry)
            {
                Caption = 'Show Project Ledger Entry';
                Image = JobLedger;
                ShortcutKey = 'Ctrl+F7';
                ToolTip = 'Shows the project ledger entry for the project, the wbs line, or the entry itself, depending on the indentation level of the record.';

                trigger OnAction()
                var
                    JobLedgerEntry: Record "Job Ledger Entry";
                begin
                    case Rec.Indentation of
                        4:
                            begin
                                JobLedgerEntry.SetCurrentKey("Job No.", "Posting Date");
                                JobLedgerEntry.SetRange("Job No.", Rec."Job No.");
                                if JobLedgerEntry.Get(Rec."Job Ledger Entry No.") then;
                                JobLedgerEntry.SetRange("Entry No.", Rec."Job Ledger Entry No.");
                                Page.RunModal(0, JobLedgerEntry);
                            end;
                        2:
                            begin
                                JobLedgerEntry.SetCurrentKey("Job No.", "Posting Date");
                                JobLedgerEntry.SetRange("Job No.", Rec."Job No.");
                                Page.RunModal(0, JobLedgerEntry);
                            end;
                        3:
                            begin
                                JobLedgerEntry.SetCurrentKey("Job No.", "Posting Date");
                                JobLedgerEntry.SetRange("Job No.", Rec."Job No.");
                                JobLedgerEntry.SetRange("KVSPSAWork Package Code", Rec."Work Package Code");
                                JobLedgerEntry.SetRange("KVSPSAPhase Code", Rec."Phase Code");
                                JobLedgerEntry.SetRange("KVSPSATask Code", Rec."Task Code");
                                JobLedgerEntry.SetRange("KVSPSAStep Code", Rec."Step Code");
                                if Rec."Budget Line No." <> 0 then
                                    JobLedgerEntry.SetRange("KVSPSABudget Line No.", Rec."Budget Line No.");
                                Page.RunModal(0, JobLedgerEntry);
                            end;
                    end;
                end;
            }
            action(CallJobLedgerComment)
            {
                Caption = 'Project Ledger Comment';
                Image = Comment;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    Rec.OpenLedgerEntryComment();
                end;
            }
        }
        area(Processing)
        {
            action(CreateInvoiceSuggestionLines)
            {
                Caption = 'Create Suggestion Lines';
                Image = SuggestLines;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    KVSPSACreateInvoiceSugLines: Report KVSPSACreateInvoiceSugLines;
                begin
                    KVSPSACreateInvoiceSugLines.SetTemplateAndWorksheet(Rec."Worksheet Template Name", GlobalCurrentJnlBatchName);
                    KVSPSACreateInvoiceSugLines.RunModal();
                    Clear(KVSPSACreateInvoiceSugLines);

                    GlobalInvoiceSuggestionMgt.ClearCaches();
                    CurrPage.Update(false);
                end;
            }
            action(HISRefreshValues)
            {
                Caption = 'Refresh Values';
                Image = RefreshLines;
                ToolTip = 'Reads the usage quantities and the sales orders again, e.g. after usage was posted or an order was released while the page was open.';

                trigger OnAction()
                begin
                    GlobalInvoiceSuggestionMgt.ClearCaches();
                    CurrPage.Update(false);
                end;
            }
            action(Comments)
            {
                Caption = 'Comments';
                Image = ViewComments;
                RunObject = page "KVSPSAInv. Suggestion Comments";
                RunPageLink =
                    "Worksheet Template Name" = field("Worksheet Template Name"),
                    "Journal Batch Name" = field("Journal Batch Name");
                ToolTip = ' ', Locked = true;
            }
            separator(Separator5025945)
            {
                Caption = '', Locked = true;
            }
            action(CloseJobLederEntrywithoutinvoice)
            {
                Caption = 'Close Entries Before Billing';
                Image = Close;
                ShortcutKey = 'Ctrl+S';
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    JobLedgerEntry: Record "Job Ledger Entry";
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CloseWithoutInvoiceQst: Label 'Do you want to close the selected project ledger entries without billing them?';
                    InvoiceSuggLineNotJobLedgerEntryErr: Label 'You have selected an invoice suggestion line with no relation to a project ledger entry. (Line No. %1 - %2).', Comment = '%1 = "Line No.",%2 = Description';
                begin
                    if ConfirmManagement.GetResponseOrDefault(CloseWithoutInvoiceQst, true) then begin
                        CurrPage.SetSelectionFilter(InvoiceSuggestionLine);
                        if InvoiceSuggestionLine.FindSet() then
                            repeat
                                if not (InvoiceSuggestionLine.Indentation = 4) then
                                    Error(InvoiceSuggLineNotJobLedgerEntryErr, InvoiceSuggestionLine."Line No.", InvoiceSuggestionLine.Description);

                                if JobLedgerEntry.Get(InvoiceSuggestionLine."Job Ledger Entry No.") then begin
                                    GlobalInvoiceSuggestionMgt.CloseEntry(JobLedgerEntry);
                                    InvoiceSuggestionLine.Delete();
                                end;
                            until InvoiceSuggestionLine.Next() = 0;

                        CalcInfoFields();
                    end;
                end;
            }
            action(ChangejobledgerentryAction)
            {
                Caption = 'Edit Project Ledger Entry';
                Image = EditLines;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    ChangeJobLedgerEntry();
                end;
            }
            separator(Separator5025947)
            {
                Caption = '', Locked = true;
            }
            action(ChangeOrder)
            {
                Caption = 'Switch Order';
                Image = ChangeBatch;
                ShortcutKey = 'Shift+Ctrl+W';
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    GlobalInvoiceSuggestionMgt.ChangeSalesOrderLine(Rec);
                end;
            }
            action(DeleteSalesOrderRef)
            {
                Caption = 'Delete Sales Order Ref.';
                Image = CancelLine;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    Job: Record Job;
                    JobLedger: Record "Job Ledger Entry";
                    JobBudgetLine: Record "KVSPSA Job Budget Line";
                    JobPSPLine: Record KVSPSAJobPSPLine;
                begin
                    if Rec."Cross-Ref. Sales Order" <> '' then begin
                        Rec."Cross-Ref. Sales Order" := '';
                        Rec."Cross-Ref. Sales Order Line" := 0;
                        Rec."Problem ID" := 6;
                        Rec."Invoice sales order line" := false;
                        Rec."Prepare Sales Order" := false;
                        if Job.Get(Rec."Job No.") and (Job."Invoice Currency Code" <> Rec."Currency Code") then begin
                            Rec."Currency Code" := Job."Invoice Currency Code";
                            if (Rec.Indentation = 4) and (Rec."Job Ledger Entry No." > 0) then begin
                                if JobLedger.Get(Rec."Job Ledger Entry No.") then
                                    Rec."Unit Price" := JobLedger."Unit Price";
                            end else
                                if (Rec.Indentation = 3) and (Rec."Budget Line No." > 0) then begin
                                    FilterJobPSPLine(JobPSPLine);
                                    if JobPSPLine.FindFirst() then
                                        if JobBudgetLine.Get(Rec."Job No.", JobPSPLine."Job Budget Name", JobPSPLine."Version No.", JobPSPLine."Line No.", Rec."Budget Line No.") and
                                            (Rec."Unit of Measure Code" = JobBudgetLine."Unit of Measure Code")
                                        then
                                            Rec."Unit Price" := JobBudgetLine."Unit Price (ICY)";
                                end else begin
                                    FilterJobPSPLine(JobPSPLine);
                                    if JobPSPLine.FindFirst() and (Rec."Unit of Measure Code" = JobPSPLine."Unit of Measure Code") then
                                        Rec."Unit Price" := JobPSPLine."Unit Price (ICY)";
                                end;

                            Rec.CalcSalesAmount();
                        end;
                        Rec.Modify();
                    end;
                end;
            }
            action(IncreaseSalesOrderLine)
            {
                Caption = 'Increase Sales Line';
                Image = MoveUp;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                    SalesHeader: Record "Sales Header";
                    ChangeSalesLine: Page HISChangeSalesLine;
                    NoCorrespondingSalesLineErr: Label 'A sales line has not been assigned.';
                    NoSalesLineErr: Label 'The sales order could not be found.';
                    OnlyForOnCostErr: Label 'This function is only used for time & materials billing.';
                begin
                    if not (Rec."KVSPSAInvoicing Type" in [Enum::KVSPSAPspInvoicingType::"on Cost", Enum::KVSPSAPspInvoicingType::"TC Fixed Rate", Enum::KVSPSAPspInvoicingType::"Package Invoice"]) then
                        Error(OnlyForOnCostErr);

                    if Rec."Cross-Ref. Sales Order" = '' then
                        Error(NoCorrespondingSalesLineErr);

                    if not SalesHeader.Get(Enum::"Sales Document Type"::Order, Rec."Cross-Ref. Sales Order") then
                        Error(NoSalesLineErr);

                    Rec.FilterGroup(2);
                    SalesHeader.SetRange("Document Type", Enum::"Sales Document Type"::Order);
                    SalesHeader.SetRange("No.", Rec."Cross-Ref. Sales Order");
                    Rec.FilterGroup(0);

                    ChangeSalesLine.SetTableView(SalesHeader);
                    ChangeSalesLine.DefInvSugLine(Rec);
                    ChangeSalesLine.LookupMode(true);
                    if ChangeSalesLine.RunModal() = Action::LookupOK then begin
                        Rec."Problem ID" := 0;
                        Rec.Problemtext := '';
                        Rec.Modify();

                        Clear(InvoiceSuggestionLine);
                        InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
                        InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order", Rec."Cross-Ref. Sales Order");
                        InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order Line", Rec."Cross-Ref. Sales Order Line");
                        InvoiceSuggestionLine.SetRange("Problem ID", 3);
                        if not InvoiceSuggestionLine.IsEmpty() then
                            InvoiceSuggestionLine.ModifyAll("Problem ID", 0);
                    end;
                    // The order may have been released or reopened in HISChangeSalesLine
                    GlobalInvoiceSuggestionMgt.InvalidateSalesOrder(Rec."Cross-Ref. Sales Order");
                    FillInfoText();
                end;
            }
            action(DeliminationSuggestion)
            {
                Caption = 'Billing Cap';
                Image = AdjustItemCost;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    GlobalInvoiceSuggestionMgt.DeleminationSuggestion(Rec);
                end;
            }
            action(ReportbySalesOrder)
            {
                Caption = 'Report by Sales Order';
                Image = "Report";
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                    RepByOrder: Report KVSPSAInvSuggestioBySalesOrder;
                begin
                    InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
                    InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    RepByOrder.SetTableView(InvoiceSuggestionLine);
                    RepByOrder.RunModal();
                end;
            }
            separator(Separator5025851)
            {
                Caption = '', Locked = true;
            }
            action(JobDocuments)
            {
                Caption = 'Project Documents';
                Image = Navigate;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    Job: Record Job;
                begin
                    if Rec."Job No." = '' then
                        exit;

                    Job.Get(Rec."Job No.");
                    Job.KVSPSADocumentNavigate();
                end;
            }
            action(CreateInvoices)
            {
                Caption = 'Create Invoices';
                Ellipsis = true;
                Image = Document;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateInvoice: Codeunit KVSPSACreateInvoiceFromInvSug;
                    CreateInvoicesQst: Label 'Are you sure you want to create invoices?';
                begin
                    if ConfirmManagement.GetResponseOrDefault(CreateInvoicesQst, false) then begin
                        Clear(CreateInvoice);
                        CreateInvoice.MainFunction(Rec."Worksheet Template Name", GlobalCurrentJnlBatchName);
                        // Sales orders and project ledger entries were changed by the invoicing
                        GlobalInvoiceSuggestionMgt.ClearCaches();
                    end;
                end;
            }
            separator(Separator5025883)
            {
                Caption = '', Locked = true;
            }
            action(DeleteLevel)
            {
                Caption = 'Delete Level';
                Ellipsis = true;
                Image = Delete;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    DeleteLevelWithSubStructureQst: Label 'Deletes the following active level, including any substructure: %1. Are you sure you want to continue?', Comment = '%1 = Name';
                begin
                    if ConfirmManagement.GetResponseOrDefault(StrSubstNo(DeleteLevelWithSubStructureQst, Rec.Name), false) then begin
                        Rec.Delete(true);

                        CalcInfoFields();
                        CalcBudgetInfoFields();
                        CalcSalesLineInfoFields();
                        CalcWPInfoFields(Rec);
                        GetJob();

                        CurrPage.Update(false);
                    end;
                end;
            }
            separator(Separator5025886)
            {
                Caption = '', Locked = true;
            }
            action(SetPrepareSOfmarked)
            {
                Caption = 'Prepare for Billing Multiple';
                Image = PostBatch;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                begin
                    CurrPage.SetSelectionFilter(InvoiceSuggestionLine);
                    if InvoiceSuggestionLine.FindSet() then
                        repeat
                            if not InvoiceSuggestionLine."Prepare Sales Order" then begin
                                InvoiceSuggestionLine.Validate("Prepare Sales Order", true);
                                InvoiceSuggestionLine.Modify();
                            end;
                        until InvoiceSuggestionLine.Next() = 0;
                end;
            }
            action(SetInvoiceSOLinefmarked)
            {
                Caption = 'Invoice on Order Multiple';
                Image = PostBatch;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                begin
                    CurrPage.SetSelectionFilter(InvoiceSuggestionLine);
                    if InvoiceSuggestionLine.FindSet() then
                        repeat
                            if not InvoiceSuggestionLine."Invoice sales order line" then begin
                                InvoiceSuggestionLine.Validate("Invoice sales order line", true);
                                InvoiceSuggestionLine.Modify();
                            end;
                        until InvoiceSuggestionLine.Next() = 0;
                end;
            }
            action(SetDirectInvoicefmarked)
            {
                Caption = 'Direct Invoice Multiple';
                Image = PostBatch;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
                begin
                    CurrPage.SetSelectionFilter(InvoiceSuggestionLine);
                    if InvoiceSuggestionLine.FindSet() then
                        repeat
                            if not InvoiceSuggestionLine."Create direct Invoiceline" then begin
                                InvoiceSuggestionLine.Validate("Create direct Invoiceline", true);
                                InvoiceSuggestionLine.Modify();
                            end;
                        until InvoiceSuggestionLine.Next() = 0;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CreateInvoiceSuggestionLines_Promoted; CreateInvoiceSuggestionLines) { }
                actionref(CreateInvoices_Promoted; CreateInvoices) { }
                actionref(DeleteLevel_Promoted; DeleteLevel) { }
            }
        }
    }

    trigger OnInit()
    begin
        GlobalDescriptionEditable := true;
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin
        GlobalOpenedFromBatch := (Rec."Journal Batch Name" <> '') and (Rec."Worksheet Template Name" = '');
        if GlobalOpenedFromBatch then begin
            GlobalCurrentJnlBatchName := Rec."Journal Batch Name";
            GlobalInvoiceSuggestionMgt.OpenJnl(GlobalCurrentJnlBatchName, Rec);
            CleanUpSalesOrderReferences();
            exit;
        end;

        GlobalInvoiceSuggestionMgt.TemplateSelection(Rec, JnlSelected);
        if not JnlSelected then
            Error('');

        GlobalInvoiceSuggestionMgt.OpenJnl(GlobalCurrentJnlBatchName, Rec);
        CleanUpSalesOrderReferences();
    end;

    trigger OnAfterGetRecord()
    begin
        GlobalCustomerNoHideValue := Rec.Indentation > 0;

        GlobalDelimitationWarning := Rec."Rest Amount to Delimination" < 0;
        if Rec.Indentation > 3 then
            Rec."Outstanding Sales Total Price" := 0;
        GlobalHideValueInSumLine := Rec.SumLine;

        FillProblemText();
        FillInfoText();

        // Instead of setting the FlowFilters "ToDo Filter"/"Budgetline Filter" on Rec and calculating "Qty. Usage" for each line
        GlobalQtyUsage := GlobalInvoiceSuggestionMgt.GetQtyUsage(Rec);
        GlobalStepDescription := GlobalInvoiceSuggestionMgt.GetStepDescription(Rec."Job No.", Rec."Step Code");

        SetStyles();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if (Rec."Document Type" = Rec."Document Type"::Jobs) and
            (Rec."Job No." <> xRec."Job No.")
        then
            GetJob();

        if (Rec."Document Type" = Rec."Document Type"::Jobs) and
            ((Rec."Job No." <> xRec."Job No.") or
            (Rec."Work Package Code" <> xRec."Work Package Code") or
            (Rec."Phase Code" <> xRec."Phase Code") or
            (Rec."Task Code" <> xRec."Task Code") or
            (Rec."Step Code" <> xRec."Step Code") or
            (Rec."Budget Line No." <> xRec."Budget Line No."))
        then
            CalcInfoFields();

        if Rec."Budget Line No." <> 0 then begin
            GetBudgetLine();
            GlobalToDoDescription := GlobalJobBudgetLine.Description;
        end;

        CalcSalesLineInfoFields();

        GlobalDescriptionEditable :=
            (Rec.Indentation = 4) and
            not Rec.SumLine and
            (Rec."KVSPSAInvoicing Type" in [
                Enum::KVSPSAPspInvoicingType::"on Cost",
                Enum::KVSPSAPspInvoicingType::"TC Fixed Rate",
                Enum::KVSPSAPspInvoicingType::"Package Invoice"]);

        GlobalDeductionQtyEditable := not Rec.SumLine;

        FillProblemText();
        FillInfoText();

        SetStyles();
    end;

    protected var
        GlobalInvoiceResultSalesLineQtyStyle: Text;
        GlobalInvoiceResultSalesLineStyle: Text;
        GlobalInvoiceResultStyle: Text;
        GlobalMyStyle: Text;
        GlobalMyStyleQtys: Text;
        GlobalPrintBoldStyle: Text;

    var
        GlobalJob: Record Job;
        GlobalJobBudgetLine: Record "KVSPSA Job Budget Line";
        GlobalInvoiceSuggestionMgt: Codeunit HISInvoiceSuggestionMgt;
        GlobalCustomerNoHideValue: Boolean;
        GlobalDeductionQtyEditable: Boolean;
        GlobalDelimitationWarning: Boolean;
        GlobalDescriptionEditable: Boolean;
        GlobalHideValueInSumLine: Boolean;
        GlobalOpenedFromBatch: Boolean;
        GlobalCurrentJnlBatchName: Code[10];
        GlobalBudgetLeft: Decimal;
        GlobalBudgetLeftSalesLine: Decimal;
        GlobalBudgetLeftSalesLineQty: Decimal;
        GlobalInvoiced: Decimal;
        GlobalInvoicedSalesLine: Decimal;
        GlobalInvoicedSalesLineQty: Decimal;
        GlobalInvoiceResult: Decimal;
        GlobalInvoiceResultSalesLine: Decimal;
        GlobalInvoiceResultSalesLineQty: Decimal;
        GlobalMarkedToInvoice: Decimal;
        GlobalMarkedToInvoiceSalesLine: Decimal;
        GlobalMarkedToInvoiceSalesLineQty: Decimal;
        GlobalPreparedInSalesLinetoInv: Decimal;
        GlobalPreparedInSalesLinetoInvQty: Decimal;
        GlobalPrepInSalesLinetoInvPSP: Decimal;
        GlobalQtyUsage: Decimal;
        GlobalSalesLinePrice: Decimal;
        CustomerNameLbl: Label 'Customer Name';
        CustomerNoLbl: Label 'Customer No.';
        JobDescriptionLbl: Label 'Project Description';
        ToDoDescriptionLbl: Label 'Line Activity Description';
        WPNameLbl: Label 'Work Package Name';
        GlobalDelimitationStyle: Text;
        GlobalStepDescription: Text[100];
        GlobalToDoDescription: Text[100];
        GlobalWPName: Text[100];

    local procedure CalcBudgetInfoFields()
    var
        InvoiceLedgerEntry: Record "KVSPSAInvoice Ledger Entry";
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
    begin
        GetBudgetLine();
        GlobalJobBudgetLine.CalcFields("Act. Sales Line Amount", "Total Price (ICY)");
        GlobalInvoiced := -GlobalJobBudgetLine."Act. Sales Line Amount";
        GlobalBudgetLeft := GlobalJobBudgetLine."Total Price (ICY)" - GlobalInvoiced;
        if GlobalBudgetLeft < 0 then
            GlobalBudgetLeft := 0;

        GlobalMarkedToInvoice := 0;

        InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
        InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        InvoiceSuggestionLine.SetRange("Document Type", Rec."Document Type");
        InvoiceSuggestionLine.SetRange("Job No.", Rec."Job No.");
        InvoiceSuggestionLine.SetRange("Work Package Code", Rec."Work Package Code");
        InvoiceSuggestionLine.SetRange("Phase Code", Rec."Phase Code");
        InvoiceSuggestionLine.SetRange("Task Code", Rec."Task Code");
        InvoiceSuggestionLine.SetRange("Step Code", Rec."Step Code");
        InvoiceSuggestionLine.SetRange("Budget Line No.", Rec."Budget Line No.");
        InvoiceSuggestionLine.SetRange(Indentation, 4);
        InvoiceSuggestionLine.SetRange("Invoice sales order line", true);
        if InvoiceSuggestionLine.FindFirst() then begin
            InvoiceSuggestionLine.CalcSums("Invoice Amount");
            GlobalMarkedToInvoice := InvoiceSuggestionLine."Invoice Amount";
        end;

        InvoiceSuggestionLine.SetRange("Invoice sales order line");
        InvoiceSuggestionLine.SetRange("Create direct Invoiceline", true);
        if InvoiceSuggestionLine.FindFirst() then begin
            InvoiceSuggestionLine.CalcSums("Invoice Amount");
            GlobalMarkedToInvoice := GlobalMarkedToInvoice + InvoiceSuggestionLine."Invoice Amount";
        end;

        InvoiceSuggestionLine.SetRange("Create direct Invoiceline");
        InvoiceSuggestionLine.SetRange("Prepare Sales Order", true);
        if InvoiceSuggestionLine.FindFirst() then begin
            InvoiceSuggestionLine.CalcSums("Invoice Amount");
            GlobalMarkedToInvoice := GlobalMarkedToInvoice + InvoiceSuggestionLine."Invoice Amount";
        end;

        InvoiceLedgerEntry.SetRange("Job No.", Rec."Job No.");
        InvoiceLedgerEntry.SetRange("Work Package Code", Rec."Work Package Code");
        InvoiceLedgerEntry.SetRange("Phase Code", Rec."Phase Code");
        InvoiceLedgerEntry.SetRange("Task Code", Rec."Task Code");
        InvoiceLedgerEntry.SetRange("Step Code", Rec."Step Code");
        InvoiceLedgerEntry.SetRange("Budget Line No.", Rec."Budget Line No.");
        InvoiceLedgerEntry.CalcSums("Invoicing Quantity");
        GlobalPrepInSalesLinetoInvPSP := InvoiceLedgerEntry."Invoicing Quantity" * Rec."Unit Price";
        GlobalInvoiceResult := GlobalBudgetLeft - GlobalMarkedToInvoice - GlobalPrepInSalesLinetoInvPSP;
    end;

    local procedure CalcInfoFields()
    var
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
    begin
        GlobalInvoiced := 0;
        GlobalMarkedToInvoice := 0;
        GlobalBudgetLeft := 0;
        GlobalInvoiceResult := 0;
        GlobalPrepInSalesLinetoInvPSP := 0;
        GlobalWPName := '';

        if Rec."Document Type" = Rec."Document Type"::Jobs then
            if Rec.Indentation = 3 then
                CalcWPInfoFields(Rec)
            else
                if Rec.Indentation = 4 then
                    if (Rec."KVSPSAInvoicing Type" = Enum::KVSPSAPspInvoicingType::"on Cost") and
                        (Rec."Invoicing Integration" = Rec."Invoicing Integration"::"Budget-Lines")
                    then begin
                        CalcBudgetInfoFields();
                        InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
                        InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        InvoiceSuggestionLine.SetFilter("Line No.", '<%1', Rec."Line No.");
                        InvoiceSuggestionLine.SetRange("Document Type", Rec."Document Type");
                        InvoiceSuggestionLine.SetRange("Job No.", Rec."Job No.");
                        InvoiceSuggestionLine.SetRange("Work Package Code", Rec."Work Package Code");
                        InvoiceSuggestionLine.SetRange("Phase Code", Rec."Phase Code");
                        InvoiceSuggestionLine.SetRange("Task Code", Rec."Task Code");
                        InvoiceSuggestionLine.SetRange("Step Code", Rec."Step Code");
                        InvoiceSuggestionLine.SetRange(Indentation, 3);
                        if InvoiceSuggestionLine.FindLast() then
                            GlobalWPName := InvoiceSuggestionLine.Description;
                    end else begin
                        InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
                        InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        InvoiceSuggestionLine.SetFilter("Line No.", '<%1', Rec."Line No.");
                        InvoiceSuggestionLine.SetRange("Document Type", Rec."Document Type");
                        InvoiceSuggestionLine.SetRange("Job No.", Rec."Job No.");
                        InvoiceSuggestionLine.SetRange("Work Package Code", Rec."Work Package Code");
                        InvoiceSuggestionLine.SetRange("Phase Code", Rec."Phase Code");
                        InvoiceSuggestionLine.SetRange("Task Code", Rec."Task Code");
                        InvoiceSuggestionLine.SetRange("Step Code", Rec."Step Code");
                        InvoiceSuggestionLine.SetRange(Indentation, 3);
                        if InvoiceSuggestionLine.FindLast() then
                            CalcWPInfoFields(InvoiceSuggestionLine);
                    end;
    end;

    local procedure CalcSalesLineInfoFields()
    var
        InvoiceLedgerEntry: Record "KVSPSAInvoice Ledger Entry";
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
    begin
        GlobalInvoicedSalesLine := 0;
        GlobalMarkedToInvoiceSalesLine := 0;
        GlobalBudgetLeftSalesLine := 0;
        GlobalInvoiceResultSalesLine := 0;
        GlobalInvoicedSalesLineQty := 0;
        GlobalMarkedToInvoiceSalesLineQty := 0;
        GlobalBudgetLeftSalesLineQty := 0;
        GlobalInvoiceResultSalesLineQty := 0;
        GlobalPreparedInSalesLinetoInv := 0;
        GlobalPreparedInSalesLinetoInvQty := 0;

        if Rec."Cross-Ref. Sales Order" = '' then
            exit;

        GetSalesLine(Rec."Cross-Ref. Sales Order", Rec."Cross-Ref. Sales Order Line");

        if Rec."KVSPSAInvoicing Type" in [
            Enum::KVSPSAPspInvoicingType::"Fixed Price", Enum::KVSPSAPspInvoicingType::Milestone]
        then begin
            if (Rec.Indentation = 4) and not Rec."Deduction with Parent Line" then
                if Rec."Create direct Invoiceline" or Rec."Prepare Sales Order" or Rec."Invoice sales order line" then begin
                    GlobalMarkedToInvoiceSalesLine := Rec."Invoice Amount";
                    GlobalMarkedToInvoiceSalesLineQty := Rec."Invoicing Quantity (Base)";
                end;

            if (Rec.Indentation = 4) and Rec."Deduction with Parent Line" or Rec.SumLine then begin
                InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
                InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                InvoiceSuggestionLine.SetFilter("Line No.", '<%1', Rec."Line No.");
                InvoiceSuggestionLine.SetRange("Document Type", Rec."Document Type");
                InvoiceSuggestionLine.SetRange("Job No.", Rec."Job No.");
                InvoiceSuggestionLine.SetRange("Work Package Code", Rec."Work Package Code");
                InvoiceSuggestionLine.SetRange("Phase Code", Rec."Phase Code");
                InvoiceSuggestionLine.SetRange("Task Code", Rec."Task Code");
                InvoiceSuggestionLine.SetRange("Step Code", Rec."Step Code");
                InvoiceSuggestionLine.SetRange("Budget Line No.", Rec."Budget Line No.");
                InvoiceSuggestionLine.SetRange(Indentation, 3);
                if InvoiceSuggestionLine.FindSet() and
                    (InvoiceSuggestionLine."Create direct Invoiceline" or
                    InvoiceSuggestionLine."Prepare Sales Order" or
                    InvoiceSuggestionLine."Invoice sales order line")
                then begin
                    GlobalMarkedToInvoiceSalesLine := InvoiceSuggestionLine."Invoice Amount";
                    GlobalMarkedToInvoiceSalesLineQty := InvoiceSuggestionLine."Invoicing Quantity (Base)";
                end;
            end;

            if Rec.Indentation = 3 then
                if Rec."Create direct Invoiceline" or Rec."Prepare Sales Order" or Rec."Invoice sales order line" then begin
                    GlobalMarkedToInvoiceSalesLine := Rec."Invoice Amount";
                    GlobalMarkedToInvoiceSalesLineQty := Rec."Invoicing Quantity (Base)";
                end;

            GlobalPreparedInSalesLinetoInv := 0;
            GlobalPreparedInSalesLinetoInvQty := 0;
        end else begin
            InvoiceSuggestionLine.SetRange("Worksheet Template Name", Rec."Worksheet Template Name");
            InvoiceSuggestionLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
            InvoiceSuggestionLine.SetRange("Document Type", Rec."Document Type");
            InvoiceSuggestionLine.SetRange("Job No.", Rec."Job No.");
            InvoiceSuggestionLine.SetRange("Work Package Code", Rec."Work Package Code");
            InvoiceSuggestionLine.SetRange("Phase Code", Rec."Phase Code");
            InvoiceSuggestionLine.SetRange("Task Code", Rec."Task Code");
            InvoiceSuggestionLine.SetRange("Step Code", Rec."Step Code");
            InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order", Rec."Cross-Ref. Sales Order");
            InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order Line", Rec."Cross-Ref. Sales Order Line");
            InvoiceSuggestionLine.SetRange(Indentation, 4);
            if InvoiceSuggestionLine.FindSet() then
                repeat
                    if InvoiceSuggestionLine."Create direct Invoiceline" or
                        InvoiceSuggestionLine."Prepare Sales Order" or InvoiceSuggestionLine."Invoice sales order line"
                    then begin
                        GlobalMarkedToInvoiceSalesLine := GlobalMarkedToInvoiceSalesLine + InvoiceSuggestionLine."Invoice Amount";
                        GlobalMarkedToInvoiceSalesLineQty := GlobalMarkedToInvoiceSalesLineQty + InvoiceSuggestionLine."Invoicing Quantity (Base)";
                    end;
                until InvoiceSuggestionLine.Next() = 0;

            Clear(InvoiceLedgerEntry);
            InvoiceLedgerEntry.SetRange("Sales Document Type", InvoiceLedgerEntry."Sales Document Type"::Order);
            InvoiceLedgerEntry.SetRange("Sales Document No.", Rec."Cross-Ref. Sales Order");
            InvoiceLedgerEntry.SetRange("Sales Document Line No.", Rec."Cross-Ref. Sales Order Line");
            InvoiceLedgerEntry.CalcSums("Invoicing Quantity");
            GlobalPreparedInSalesLinetoInvQty := InvoiceLedgerEntry."Invoicing Quantity";
            GlobalPreparedInSalesLinetoInv := InvoiceLedgerEntry."Invoicing Quantity" * GlobalSalesLinePrice;
        end;

        if Rec."KVSPSAInvoicing Type" = Enum::KVSPSAPspInvoicingType::"Package Invoice" then
            GlobalMarkedToInvoiceSalesLineQty := 1;

        GlobalInvoiceResultSalesLine := GlobalBudgetLeftSalesLine - GlobalMarkedToInvoiceSalesLine - GlobalPreparedInSalesLinetoInv;
        GlobalInvoiceResultSalesLineQty := GlobalBudgetLeftSalesLineQty - GlobalMarkedToInvoiceSalesLineQty - GlobalPreparedInSalesLinetoInvQty;
    end;

    local procedure CalcWPInfoFields(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    var
        InvoiceLedgerEntry: Record "KVSPSAInvoice Ledger Entry";
        InvoiceSuggestionLine2: Record "KVSPSAInvoice Suggestion Line";
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        GlobalToDoDescription := '';
        if (Rec."KVSPSAInvoicing Type" = Enum::KVSPSAPspInvoicingType::"Fixed Price") and
            (Rec."Invoicing Integration" <> Rec."Invoicing Integration"::"PSP-Line")
        then begin
            JobPSPLine.SetRange(Active, true);
            JobPSPLine.SetRange("Job No.", Rec."Job No.");
            JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
            JobPSPLine.SetRange("No.", Rec."Work Package Code");
            JobPSPLine.SetRange("Phase Code", Rec."Phase Code");
            JobPSPLine.SetRange("Task Code", Rec."Task Code");
            JobPSPLine.SetRange("Step Code", Rec."Step Code");
            if JobPSPLine.FindFirst() then
                GlobalWPName := JobPSPLine.Description;
        end else
            GlobalWPName := InvoiceSuggestionLine.Description;

        GlobalInvoiced := InvoiceSuggestionLine."Amount Invoiced";
        GlobalBudgetLeft := InvoiceSuggestionLine."Outstanding Sales Total Price";
        GlobalMarkedToInvoice := 0;

        if (InvoiceSuggestionLine."KVSPSAInvoicing Type" in [
            InvoiceSuggestionLine."KVSPSAInvoicing Type"::"Fixed Price",
            InvoiceSuggestionLine."KVSPSAInvoicing Type"::Milestone]) and
            (InvoiceSuggestionLine."Cross-Ref. Sales Order" <> '') and
            (InvoiceSuggestionLine."Prepare Sales Order" or
            InvoiceSuggestionLine."Create direct Invoiceline" or
            InvoiceSuggestionLine."Invoice sales order line")
        then begin
            GlobalMarkedToInvoice := InvoiceSuggestionLine."Invoice Amount";
            GlobalPrepInSalesLinetoInvPSP := InvoiceLedgerEntry."Invoicing Quantity" * Rec."Unit Price";
        end else begin
            InvoiceSuggestionLine2.SetRange("Worksheet Template Name", InvoiceSuggestionLine."Worksheet Template Name");
            InvoiceSuggestionLine2.SetRange("Journal Batch Name", InvoiceSuggestionLine."Journal Batch Name");
            InvoiceSuggestionLine2.SetFilter("Line No.", '>%1', InvoiceSuggestionLine."Line No.");
            InvoiceSuggestionLine2.SetRange("Document Type", InvoiceSuggestionLine."Document Type");
            InvoiceSuggestionLine2.SetRange("Job No.", InvoiceSuggestionLine."Job No.");
            InvoiceSuggestionLine2.SetRange("Work Package Code", InvoiceSuggestionLine."Work Package Code");
            InvoiceSuggestionLine2.SetRange("Phase Code", InvoiceSuggestionLine."Phase Code");
            InvoiceSuggestionLine2.SetRange("Task Code", InvoiceSuggestionLine."Task Code");
            InvoiceSuggestionLine2.SetRange("Step Code", InvoiceSuggestionLine."Step Code");
            InvoiceSuggestionLine2.SetRange(Indentation, 4);
            InvoiceSuggestionLine2.SetRange("Invoice sales order line", true);
            if InvoiceSuggestionLine2.FindSet() then begin
                InvoiceSuggestionLine2.CalcSums("Invoice Amount");
                GlobalMarkedToInvoice := InvoiceSuggestionLine2."Invoice Amount";
            end;

            InvoiceSuggestionLine2.SetRange("Invoice sales order line");
            InvoiceSuggestionLine2.SetRange("Create direct Invoiceline", true);
            if InvoiceSuggestionLine2.FindSet() then begin
                InvoiceSuggestionLine2.CalcSums("Invoice Amount");
                GlobalMarkedToInvoice := GlobalMarkedToInvoice + InvoiceSuggestionLine2."Invoice Amount";
            end;

            InvoiceSuggestionLine2.SetRange("Create direct Invoiceline");
            InvoiceSuggestionLine2.SetRange("Prepare Sales Order", true);
            if InvoiceSuggestionLine2.FindSet() then begin
                InvoiceSuggestionLine2.CalcSums("Invoice Amount");
                GlobalMarkedToInvoice := GlobalMarkedToInvoice + InvoiceSuggestionLine2."Invoice Amount";
            end;

            InvoiceLedgerEntry.SetRange("Job No.", InvoiceSuggestionLine."Job No.");
            InvoiceLedgerEntry.SetRange("Work Package Code", InvoiceSuggestionLine."Work Package Code");
            InvoiceLedgerEntry.SetRange("Phase Code", InvoiceSuggestionLine."Phase Code");
            InvoiceLedgerEntry.SetRange("Task Code", InvoiceSuggestionLine."Task Code");
            InvoiceLedgerEntry.SetRange("Step Code", InvoiceSuggestionLine."Step Code");
            InvoiceLedgerEntry.CalcSums("Invoicing Quantity");
            GlobalPrepInSalesLinetoInvPSP := InvoiceLedgerEntry."Invoicing Quantity" * InvoiceSuggestionLine."Unit Price";
        end;

        GlobalInvoiceResult := GlobalBudgetLeft - GlobalMarkedToInvoice - GlobalPrepInSalesLinetoInvPSP;
    end;

    local procedure ChangeJobLedgerEntry()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        NewInvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        TempOldInvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        JobLedgerEntriesPage: Page "Job Ledger Entries";
        ChangeJobLedgerEntryQst: Label 'Do you want to change the current project ledger entry and retransfer the entry to the invoice suggestion?';
        JobLedgerEntryNotFoundMsg: Label 'Project ledger entry %1 could not be found.', Comment = '%1 = "Job Ledger Entry No."';
        WorkPackageChangedMsg: Label 'The work package or project activity related to the project ledger entry has been changed. The invoice line can no longer be updated automatically. Please recreate the invoice suggestion.';
    begin
        Rec.TestField(Indentation, 4);
        Rec.TestField("Document Type", Rec."Document Type"::Jobs);

        if not ConfirmManagement.GetResponseOrDefault(ChangeJobLedgerEntryQst, false) then
            exit;

        if not JobLedgerEntry.Get(Rec."Job Ledger Entry No.") then begin
            Message(JobLedgerEntryNotFoundMsg, Rec."Job Ledger Entry No.");
            exit;
        end;

        Rec.FilterGroup(2);
        JobLedgerEntry.SetRange("Entry No.", Rec."Job Ledger Entry No.");
        JobLedgerEntriesPage.SetTableView(JobLedgerEntry);
        Rec.FilterGroup(0);
        TempOldInvoiceSuggestionLine := Rec;
        Rec.Delete();

        Commit(); //Commit Add in history

        JobLedgerEntriesPage.RunModal();
        JobLedgerEntriesPage.GetRecord(JobLedgerEntry);
        if (JobLedgerEntry."KVSPSAWork Package Code" <> TempOldInvoiceSuggestionLine."Work Package Code") or
            (JobLedgerEntry."KVSPSAPhase Code" <> TempOldInvoiceSuggestionLine."Phase Code") or
            (JobLedgerEntry."KVSPSATask Code" <> TempOldInvoiceSuggestionLine."Task Code") or
            (JobLedgerEntry."KVSPSAStep Code" <> TempOldInvoiceSuggestionLine."Step Code") or
            (JobLedgerEntry."KVSPSATo-Do No.19" <> TempOldInvoiceSuggestionLine."To-Do No.")
        then
            Message(WorkPackageChangedMsg)
        else
            if JobLedgerEntry.KVSPSAChargeable then begin
                NewInvoiceSuggestionLine.Init();
                NewInvoiceSuggestionLine := TempOldInvoiceSuggestionLine;
                NewInvoiceSuggestionLine."Unit Price" := JobLedgerEntry."Unit Price";
                NewInvoiceSuggestionLine.Validate("Line Discount %", JobLedgerEntry."Line Discount %");
                NewInvoiceSuggestionLine.Validate("Invoicing Quantity", JobLedgerEntry."KVSPSAInvoicing Quantity");
                NewInvoiceSuggestionLine.Description := JobLedgerEntry.Description;
                NewInvoiceSuggestionLine.Insert();
            end;
        CalcInfoFields();
    end;

    local procedure CheckSalesLineExist()
    var
        SalesLineNotExistLbl: Label 'Reference for Order %1 deleted because it no longer exists.', Comment = '%1 = Sales Order No.';
    begin
        if (Rec."Cross-Ref. Sales Order" = '') or (Rec."Cross-Ref. Sales Order Line" = 0) then
            exit;

        // The reference itself is removed by CleanUpSalesOrderReferences when the page is opened
        if not GlobalInvoiceSuggestionMgt.SalesLineExists(Rec."Cross-Ref. Sales Order", Rec."Cross-Ref. Sales Order Line") then
            InsertInfotext(StrSubstNo(SalesLineNotExistLbl, Rec."Cross-Ref. Sales Order"));
    end;

    local procedure CleanUpSalesOrderReferences()
    begin
        GlobalInvoiceSuggestionMgt.CleanUpSalesOrderReferences(
            CopyStr(Rec.GetRangeMax("Worksheet Template Name"), 1, 10), GlobalCurrentJnlBatchName);
    end;

    local procedure DrillDownQtyUsage()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        // Same filters as the FlowField "Qty. Usage" with the FlowFilters of OnAfterGetRecord of the standard page
        if (Rec.Indentation = 4) or (Rec."Job No." = '') then
            exit;

        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Usage);
        JobLedgerEntry.SetRange("Job No.", Rec."Job No.");
        JobLedgerEntry.SetRange("KVSPSAWork Package Code", Rec."Work Package Code");
        JobLedgerEntry.SetRange("KVSPSAPhase Code", Rec."Phase Code");
        JobLedgerEntry.SetRange("KVSPSATask Code", Rec."Task Code");
        JobLedgerEntry.SetRange("KVSPSAStep Code", Rec."Step Code");
        if Rec."To-Do No." <> '' then
            JobLedgerEntry.SetRange("KVSPSATo-Do No.19", Rec."To-Do No.")
        else
            if Rec."Budget Line No." > 0 then
                JobLedgerEntry.SetRange("KVSPSABudget Line No.", Rec."Budget Line No.");
        Page.Run(0, JobLedgerEntry);
    end;

    local procedure FillInfoText()
    var
        IsHandled: Boolean;
        InfoSalesHeaderUnreleasedTxt: Label 'The sales document has not been released.';
        SalesHeaderNotExistLbl: Label 'The Order %1 no longer exists, Please run the function "Create Suggestion Lines" again.', Comment = '%1 = Sales Order No.';
    begin
        HISOnFillInfoText(Rec, Rec.Infotext, IsHandled);
        if IsHandled then
            exit;

        // The sales orders are read once by HISInvoiceSuggestionMgt instead of a Get of the sales header and line for each line.
        // The reference to a deleted order is removed by CleanUpSalesOrderReferences when the page is opened.
        if Rec."Cross-Ref. Sales Order" <> '' then
            if not GlobalInvoiceSuggestionMgt.SalesOrderExists(Rec."Cross-Ref. Sales Order") then
                InsertInfotext(StrSubstNo(SalesHeaderNotExistLbl, Rec."Cross-Ref. Sales Order"))
            else begin
                if not GlobalInvoiceSuggestionMgt.IsSalesOrderReleased(Rec."Cross-Ref. Sales Order") then
                    InsertInfotext(InfoSalesHeaderUnreleasedTxt);

                CheckSalesLineExist();
            end;
    end;

    local procedure FillProblemText()
    var
        CompleteInvoicedTxt: Label 'The fixed price has already been invoiced in full.';
        DifferentUnitOfMeasureTxt: Label 'Fixed-price positions require the same unit of measure on the sales line and the WBS line.', MaxLength = 100;
        NoSalesLineFoundTxt: Label 'No valid sales line could be found.';
        NotEnoughOutstandingQtyTxt: Label 'What is left on the sales line is insufficient. You need to increase the quantity.', MaxLength = 100;
        SalesOrderReferenceDeletedTxt: Label 'The sales order reference was deleted manually.';
        TypeNotSameTxt: Label 'The type stored with the project ledger entry does not match the type found on the sales line.';
    begin
        case Rec."Problem ID" of
            0:
                Rec.Problemtext := '';
            1:
                Rec.Problemtext := NoSalesLineFoundTxt;
            2:
                Rec.Problemtext := TypeNotSameTxt;
            3:
                Rec.Problemtext := NotEnoughOutstandingQtyTxt;
            4:
                Rec.Problemtext := DifferentUnitOfMeasureTxt;
            5:
                Rec.Problemtext := CompleteInvoicedTxt;
            6:
                Rec.Problemtext := SalesOrderReferenceDeletedTxt;
            else
                HISOnFillProblemText(Rec, Rec.Problemtext);
        end;
    end;

    local procedure FilterJobPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.SetRange("Job No.", Rec."Job No.");
        JobPSPLine.SetRange(Active, true);
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
        JobPSPLine.SetRange("No.", Rec."Work Package Code");
        JobPSPLine.SetRange("Phase Code", Rec."Phase Code");
        JobPSPLine.SetRange("Task Code", Rec."Task Code");
        JobPSPLine.SetRange("Step Code", Rec."Step Code");
    end;

    local procedure GetBudgetLine()
    begin
        GlobalJobBudgetLine.SetRange("Job No.", Rec."Job No.");
        GlobalJobBudgetLine.SetRange(Active, true);
        GlobalJobBudgetLine.SetRange("Work Package Code", Rec."Work Package Code");
        GlobalJobBudgetLine.SetRange("Phase Code", Rec."Phase Code");
        GlobalJobBudgetLine.SetRange("Task Code", Rec."Task Code");
        GlobalJobBudgetLine.SetRange("Step Code", Rec."Step Code");
        GlobalJobBudgetLine.SetRange("Line No.", Rec."Budget Line No.");
        if not GlobalJobBudgetLine.FindFirst() then
            GlobalJobBudgetLine.Init();
    end;

    local procedure GetJob()
    begin
        if not GlobalJob.Get(Rec."Job No.") then
            GlobalJob.Init();
    end;

    local procedure GetSalesLine(SalesOrderNo: Code[20]; SalesOrderlineNo: Integer)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetLoadFields(Quantity, "Quantity Invoiced", "Quantity (Base)", "Qty. Invoiced (Base)", "Unit Price", "Line Discount %");
        if not SalesLine.Get(SalesLine."Document Type"::Order, SalesOrderNo, SalesOrderlineNo) then
            SalesLine.Init();

        GlobalInvoicedSalesLine := SalesLine."Quantity Invoiced" * SalesLine."Unit Price" * (1 - (SalesLine."Line Discount %" / 100));
        GlobalBudgetLeftSalesLine := (SalesLine.Quantity - SalesLine."Quantity Invoiced") * SalesLine."Unit Price" *
            (1 - (SalesLine."Line Discount %" / 100));
        GlobalBudgetLeftSalesLineQty := SalesLine."Quantity (Base)" - SalesLine."Qty. Invoiced (Base)";
        GlobalInvoicedSalesLineQty := SalesLine."Qty. Invoiced (Base)";
        GlobalSalesLinePrice := SalesLine."Unit Price";
    end;

    local procedure InsertInfotext(NewInfoText: Text)
    begin
        GlobalInvoiceSuggestionMgt.InsertInfoText(Rec, NewInfoText);
    end;

    local procedure SetStyles()
    var
        PageStyle: PageStyle;
    begin
        if GlobalDelimitationWarning then
            GlobalDelimitationStyle := Format(PageStyle::Attention)
        else
            GlobalDelimitationStyle := Format(PageStyle::Favorable);

        if GlobalInvoiceResultSalesLineQty < 0 then
            GlobalInvoiceResultSalesLineQtyStyle := Format(PageStyle::Attention)
        else
            GlobalInvoiceResultSalesLineQtyStyle := Format(PageStyle::Favorable);

        if GlobalInvoiceResultSalesLine < 0 then
            GlobalInvoiceResultSalesLineStyle := Format(PageStyle::Attention)
        else
            GlobalInvoiceResultSalesLineStyle := Format(PageStyle::Favorable);

        if GlobalInvoiceResult < 0 then
            GlobalInvoiceResultStyle := Format(PageStyle::Attention)
        else
            GlobalInvoiceResultStyle := Format(PageStyle::Favorable);

        GlobalMyStyle := Format(PageStyle::Standard);
        GlobalMyStyleQtys := Format(PageStyle::Standard);

        case true of
            Rec.SumLine:
                begin
                    GlobalMyStyle := Format(PageStyle::StandardAccent);
                    GlobalMyStyleQtys := Format(PageStyle::StandardAccent);
                end;
            Rec.Indentation <= 3:
                begin
                    GlobalMyStyle := Format(PageStyle::Strong);
                    GlobalMyStyleQtys := Format(PageStyle::Strong);
                end;
            Rec."Invoicing Quantity" = 0:
                GlobalMyStyleQtys := Format(PageStyle::Attention);
            Rec."Invoicing Quantity (Base)" <> Rec."Quantity (Base)":
                GlobalMyStyleQtys := Format(PageStyle::Attention);
        end;

        if Rec.Indentation <= 3 then
            GlobalPrintBoldStyle := Format(PageStyle::Strong)
        else
            GlobalPrintBoldStyle := Format(PageStyle::Standard);
    end;

    local procedure UpdatePage()
    begin
        CalcInfoFields();
        CalcSalesLineInfoFields();
        GlobalInvoiceSuggestionMgt.UpdateSumLine(Rec);
        // Reloads the lines like the standard page, OnAfterGetRecord reads nothing from the database anymore
        CurrPage.Update();
    end;

    local procedure UpdatePageAfterMarkingLine()
    begin
        // HOER84-27: CurrPage.Update reloads and redraws the whole tree in the client, which took most of the time per click
        // (server time ~0.2 s). Marking a single ledger entry line billed on cost only changes this line and the sum line of
        // the work package, so the line is just saved. The sum line in the list is shown updated with the next refresh
        // (e.g. "Refresh Values"), like after the actions "... Multiple"; the totals below the list are calculated at once.
        // Work package lines and fixed price/milestone lines change other lines as well and still reload the page.
        if (Rec.Indentation = 4) and not Rec.SumLine and
            (Rec."KVSPSAInvoicing Type" = Enum::KVSPSAPspInvoicingType::"on Cost")
        then begin
            GlobalInvoiceSuggestionMgt.UpdateSumLine(Rec);
            CurrPage.SaveRecord();
            // The totals read the marked lines from the database, so they are calculated after saving the line
            CalcInfoFields();
            CalcSalesLineInfoFields();
            exit;
        end;

        UpdatePage();
    end;

    [IntegrationEvent(false, false)]
    local procedure HISOnFillInfoText(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"; var InfoText: Text[150]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure HISOnFillProblemText(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"; var ProblemText: Text[100])
    begin
    end;
}