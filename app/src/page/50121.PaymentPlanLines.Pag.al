page 50121 HISPaymentPlanLines
{
    ApplicationArea = All;
    Caption = 'PaymentPlanLines';
    PageType = List;
    SourceTable = KVSPSAJobPaymentPlanningEntry;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("HISDescription 2"; Rec."HISDescription 2")
                {
                }
                field("Doc. Line No. (Re-Calc.)"; Rec."Doc. Line No. (Re-Calc.)")
                {
                    Visible = false;
                }
                field("Doc. No. (Re-Calc.)"; Rec."Doc. No. (Re-Calc.)")
                {
                    Visible = false;
                }
                field("Doc. Type (Re-Calc.)"; Rec."Doc. Type (Re-Calc.)")
                {
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("HISCustomer Reference No."; Rec."HISCustomer Reference No.")
                {
                }
                field("HISDate of Invoice"; Rec."HISDate of Invoice")
                {
                    Visible = false;
                }

                field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
                {
                }
                field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
                {
                }
                field("HISPosting Date"; Rec."HISPosting Date")
                {
                }
                field("HISPurch. Inv. Posting Date"; Rec."HISPurch. Inv. Posting Date")
                {
                }
                field("HISPurchase Remaining Amount"; Rec."HISPurchase Remaining Amount")
                {
                    Visible = false;
                }
                field("HISRemaining Amount"; Rec."HISRemaining Amount")
                {
                    Visible = false;
                }
                field("In Invoice Suggestion"; Rec."In Invoice Suggestion")
                {
                    Visible = false;
                }
                field("Invoice Date (Planned)"; Rec."Invoice Date (Planned)")
                {
                }
                field("Invoice Line No."; Rec."Invoice Line No.")
                {
                    Visible = false;
                }
                field("Invoice Type"; Rec."Invoice Type")
                {
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                }
                field("Job No."; Rec."Job No.")
                {
                }
                field("HISJob Description"; Rec.HISJobDescription)
                {
                    Visible = false;
                }
                field("Job Responsible"; Rec."Job Responsible")
                {
                    Visible = false;
                }
                field("Is Milestone"; Rec."Is Milestone")
                {
                }
                field("Milestone Passed"; Rec."Milestone Passed")
                {
                }
                field("HISMilestone Date"; Rec."HISMilestone Date")
                {
                }
                field("HISMilestone UserID"; Rec."HISMilestone UserID")
                {
                }
                field("Net Amount"; Rec."Net Amount")
                {
                    Visible = false;
                }
                field("Net Amount (LCY)"; Rec."Net Amount (LCY)")
                {
                }
                field("No. of Invoice"; Rec."No. of Invoice")
                {
                }
                field("PSPJob Budget Name"; Rec."PSPJob Budget Name")
                {
                    Visible = false;
                }
                field("PSPLine No."; Rec."PSPLine No.")
                {
                    Visible = false;
                }
                field("PSPVersion No."; Rec."PSPVersion No.")
                {
                    Visible = false;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                }
                field("Phase Code"; Rec."Phase Code")
                {
                    Visible = false;
                }
                field("Planning Type"; Rec."Planning Type")
                {
                }
                field("Rate %"; Rec."Rate %")
                {
                }
                field("Refer to Sales"; Rec."Refer to Sales")
                {
                    Visible = false;
                }
                field("Refer to Sales (Re-Calc.)"; Rec."Refer to Sales (Re-Calc.)")
                {
                    Visible = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Source Invoicing Type"; Rec."Source Invoicing Type")
                {
                    Visible = false;
                }

                field("Source Subtype"; Rec."Source Subtype")
                {
                    Visible = false;
                }

                field("Work Package Code"; Rec."Work Package Code")
                {
                }
                field("WP Description"; Rec."WP Description")
                {
                }
                field("Source Work Package Code"; Rec."Source Work Package Code")
                {
                    Visible = false;
                }
                field("Source WP Description"; Rec."Source WP Description")
                {
                    Visible = false;
                }
                field("Step Code"; Rec."Step Code")
                {
                    Visible = false;
                }

                field("Task Code"; Rec."Task Code")
                {
                    Visible = false;
                }
                field("Transfer in Invoice Suggestion"; Rec."Transfer in Invoice Suggestion")
                {
                    Visible = false;
                }
            }
        }

    }
    trigger OnOpenPage()
    begin
        Rec.SetRange("Milestone Passed", false);
        Rec.SetRange("Invoice No.", '');
    end;

    /*actions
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
                        Rec.
                        GetParentAdvanceChain(ParentAdvanceChain);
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
    }*/
    var
        JobDesription: Text;
}
