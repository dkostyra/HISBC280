// TODO HIS Anzahlungsstrang verwenden? Was ist die genaue Nutzung?
page 50037 "HISAdvance Planning Lines"
{
    ApplicationArea = All;
    Caption = 'Advance Planning Lines';
    DataCaptionFields = "Advance Chain Description";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "KVSADVAdvance Planning Entry";
    SourceTableView = SORTING("Entry No.")
                    ORDER(Ascending)
                    WHERE(                                        // "KVSPSAADVMilestone Passed" = CONST(true),
                        "Advance Invoice No." = CONST(''));

    layout
    {
        area(Content)
        {
            repeater(MainGroup)
            {
                field(EntryNo; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Advance Chain Description"; Rec."Advance Chain Description")
                {
                    Visible = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Account Type"; Rec."Source Account Type")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Source Account No."; Rec."Source Account No.")
                {
                    Editable = false;
                }
                field(SourceAccountName; Rec.GetSourceAccountName())
                {
                    Caption = 'Source Account Name';
                }
                field("Planing Type"; Rec."Planing Type")
                {
                    Editable = false;
                }
                field(HISCustomerReferenceNo; Rec."HISCustomer Reference No.")
                {
                    Editable = false;
                }
                field(DateofInvoice; Rec."Date of Invoice")
                {
                }
                field("Percent of Amount"; Rec."Percent of Amount")
                {
                    Editable = false;
                }
                field("Adv. Amount"; Rec."Adv.Amount")
                {
                    Editable = false;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                { }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies an optional, freely assignable Description for this Advance Planning Payment Entry which will be included within the created Advance/Clos. Invoices.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies an optional, freely assignable additional Description for this Advance Planning Payment Entry which will be included within the created Advance/Clos. Invoices.';
                }
                field("Milestone Passed"; Rec."KVSPSAADVMilestone passed")
                {
                    Editable = false;
                }
                field(AdvanceInvoiceNo; Rec."Advance Invoice No.")
                {
                }
                field("HISPosting Date"; Rec."HISPosting Date")
                {
                    Editable = false;
                }
                field(ExpectedReceiptOfPayment; CalcExpRcptDate())
                {
                    Caption = 'Expected Receipt of Payment';
                    Editable = false;
                }
                field("Job No."; Rec."Job No.")
                {
                    Editable = false;
                }
                field("Work Package Code"; Rec."KVSPSAADVWork Package Code")
                {
                }
                field("Phase Code"; Rec."KVSPSAADVPhase Code")
                {
                    Visible = false;
                }
                field("Task Code"; Rec."KVSPSAADVTask Code")
                {
                    Visible = false;
                }
                field("Step Code"; Rec."KVSPSAADVStep Code")
                {
                    Visible = false;
                }
                field(AdvAmountLCY; Rec."Adv.Amount (LCY)")
                {
                    Visible = false;
                }
                field("Person Responsible"; Rec."Person Responsible")
                {
                    Visible = false;
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    Enabled = ShowJobTaskNo;
                    Visible = ShowJobTaskNo;
                    Editable = false;
                }
                field(UnpostedInvoiceNo; Rec.GetUnpostedInvoiceNo())
                {
                    Caption = 'Unposted Invoice No.';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        Rec.LookupUnpostedInvoiceNo();
                    end;
                }
                field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
                {
                    Editable = false;
                }
                field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
                {
                }
            }
            group(SumFields)
            {
                Caption = 'Sums';

                field(BaseAmount; BaseAmount)
                {
                    Caption = 'Base Amount';
                    Editable = false;
                    ToolTip = 'Specifies the Base Amount of the current Advance Chain.';
                }
                field(Balance; SumAdvancePlanningEntries)
                {
                    Caption = 'Total Advance Amount';
                    Editable = false;
                    ToolTip = 'Specifies the sum of all Advance Payment Planning Entry Amounts of the Type Advance Invoice.';
                }
                field(TotalBalance; SumClosingPlanningEntries)
                {
                    Caption = 'Total Clos. Amount';
                    Editable = false;
                    ToolTip = 'Specifies the sum of all Advance Payment Planning Entry Amounts of the Type Closing Invoice.';
                }
                field(RemainingAmount; RemainingAmount)
                {
                    Caption = 'Remaining Amount';
                    Editable = false;
                    ToolTip = 'Specifies the Remaining Amount';
                }
            }
        }

        area(FactBoxes)
        {
            part(Comments; KVSADVAdvPlanningCommentFB)
            {
                Caption = 'Comments';
                SubPageLink = "Advance Chain Entry No." = field("Advance Chain Entry No."), "Entry No." = field("Entry No.");
            }

            part(DocumentFilesFactbox; "CDC Document Files Factbox") { }
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox) { }

        }
    }

    actions
    {
        area(Navigation)
        {
            group(Line)
            {
                Caption = '&Line';
                Image = Line;

                action(ShowSourceDocument)
                {
                    Caption = 'Source Document';
                    Image = Document;
                    ToolTip = 'Shows the Source Document this Advance is based on.';

                    trigger OnAction()
                    var
                        ParentAdvanceChain: Record KVSADVAdvanceChain;
                        AdvanceChainMgtBase: Codeunit KVSADVAdvanceChainMgtBase;
                    begin
                        Rec.GetParentAdvanceChain(ParentAdvanceChain);
                        AdvanceChainMgtBase.ShowSourceDocumentOfAdvanceChain(ParentAdvanceChain);
                    end;
                }
                action(ShowCreatedInvoice)
                {
                    Caption = 'Show created Invoice';
                    Image = Document;
                    ToolTip = 'Shows the Invoice created from this Advance Payment Planning Entry.';

                    trigger OnAction()
                    begin
                        Rec.ShowDocument();
                    end;
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortcutKey = 'Alt+D';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action(ShowComments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                    ToolTip = 'View or add comments for the record.';

                    trigger OnAction()
                    begin
                        Rec.ShowComments();
                    end;
                }
            }

            group(AdvanceChainFunctions)
            {
                Caption = 'Advance Chain Functions';
                action(AdvancePaymPlanningChart)
                {
                    Caption = 'Advance Planning';
                    Image = PaymentDays;
                    ToolTip = 'Shows the Advance Payment Planning Chart for this Advance Chain where you can plan and create Advance Invoices.';

                    trigger OnAction()
                    var
                        ParentAdvanceChain: Record KVSADVAdvanceChain;
                        AdvanceChainMgtBase: Codeunit KVSADVAdvanceChainMgtBase;
                    begin
                        Rec.GetParentAdvanceChain(ParentAdvanceChain);
                        AdvanceChainMgtBase.OpenAdvancePlanningChartForAdvChain(ParentAdvanceChain);
                    end;
                }
                action(KVSADVSAdvanceStatistics)
                {
                    Caption = 'Ad&v. Statistics';
                    Image = Statistics;
                    ToolTip = 'Shows a detailed overview of all posted Transactions related to the Advance Chain.';

                    trigger OnAction()
                    var
                        ParentAdvanceChain: Record KVSADVAdvanceChain;
                        AdvanceChainMgtBase: Codeunit KVSADVAdvanceChainMgtBase;
                    begin
                        Rec.GetParentAdvanceChain(ParentAdvanceChain);
                        AdvanceChainMgtBase.OpenAdvanceStatisticsForSingleAdvanceChain(ParentAdvanceChain."Entry No.");
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ShowCreatedInvoice_Promoted; ShowCreatedInvoice) { }
                actionref(ShowSourceDocument_Promoted; ShowSourceDocument) { }
                actionref(ShowComments_Promoted; ShowComments) { }
                actionref(AdvancePaymPlanningChart_Promoted; AdvancePaymPlanningChart) { }
                actionref(KVSADVSAdvanceStatistics_Promoted; KVSADVSAdvanceStatistics) { }
            }
        }
    }
    trigger OnInit()
    begin
        rec.setrange("KVSPSAADVMilestone Passed", true);
    end;

    trigger OnOpenPage()
    var
        AdvMgtBase: Codeunit KVSADVAdvanceMgtBase;
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        ShowJobTaskNo := AdvMgtBase.IsDefaultJobTaskIntegrationActive();
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetRecId(Database::"KVSADVAdvance Planning Entry", Rec.RecordId, false);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateSums();
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);

    end;

    var
        ParentAdvanceChain: Record KVSADVAdvanceChain;
        AdvanceChainMgtBase: Codeunit KVSADVAdvanceChainMgtBase;
        BaseAmount, SumAdvancePlanningEntries, SumClosingPlanningEntries, RemainingAmount : Decimal;
        ShowJobTaskNo: Boolean;

    local procedure CalcExpRcptDate(): Date
    var
        PaymentTerms: Record "Payment Terms";
    begin
        if Rec."Payment Terms Code" = '' then
            exit(0D)
        else
            if PaymentTerms.Get(Rec."Payment Terms Code") then begin
                if Rec."HISPosting Date" <> 0D then
                    exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."HISPosting Date"));
                if Rec."Date of Invoice" <> 0D then
                    exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."Date of Invoice"));
                exit(0D);
            end;
    end;

    local procedure UpdateSums()
    var
        AdvancePaymPlanningEntry: Record "KVSADVAdvance Planning Entry";
    begin
        ParentAdvanceChain.Get(Rec."Advance Chain Entry No.");
        BaseAmount := AdvanceChainMgtBase.GetBaseAmount(ParentAdvanceChain);

        AdvancePaymPlanningEntry.SetCurrentKey("Advance Chain Entry No.", "Date of Invoice", "Planing Type");
        AdvancePaymPlanningEntry.SetRange("Advance Chain Entry No.", ParentAdvanceChain."Entry No.");
        AdvancePaymPlanningEntry.SetRange("Planing Type", AdvancePaymPlanningEntry."Planing Type"::Advance);
        AdvancePaymPlanningEntry.CalcSums("Adv.Amount");
        SumAdvancePlanningEntries := AdvancePaymPlanningEntry."Adv.Amount";

        AdvancePaymPlanningEntry.SetRange("Planing Type", AdvancePaymPlanningEntry."Planing Type"::"Closing Invoice");
        AdvancePaymPlanningEntry.CalcSums("Adv.Amount");
        SumClosingPlanningEntries := AdvancePaymPlanningEntry."Adv.Amount";

        RemainingAmount := BaseAmount - SumAdvancePlanningEntries - SumClosingPlanningEntries;
    end;
}