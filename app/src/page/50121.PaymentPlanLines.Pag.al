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
                field(HISJobType; Rec.HISJobType)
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
    actions
    {
        area(Navigation)
        {
            group(Line)
            {
                Caption = '&Line';
                Image = Line;

                action(PaymentPlan)
                {
                    Caption = 'Payment Plan';
                    Image = Document;
                    ToolTip = 'Shows the Payment Plan';

                    trigger OnAction()
                    var
                        Job: Record Job;
                        PaymentPlanLine: Record KVSPSAJobPaymentPlanningEntry;
                        PaymentPlan: Page KVSPSAJobPaymentPlanningChart;

                    begin
                        Job.Get(rec."Job No.");
                        PaymentPlan.SetJob(Job);
                        PaymentPlanLine.SetRange("Job No.", Rec."Job No.");
                        PaymentPlan.SetTableView(PaymentPlanLine);
                        PaymentPlan.SetRecord(Rec);
                        PaymentPlan.RunModal();
                    end;
                }
                action(ToggleMileStone)
                {
                    Caption = 'Toggle Milestone';
                    Image = ToggleBreakpoint;
                    ToolTip = 'Toggle Milestone passed without Validation';

                    trigger OnAction()
                    var
                        ConfMessageLabel: Label 'A Document already exists. Do you really want to change %1?';
                    begin
                        if rec."Invoice No." <> '' then
                            if not Confirm(ConfMessageLabel, true, rec.FieldCaption("Milestone Passed")) then
                                exit;

                        rec."Milestone Passed" := not rec."Milestone Passed";
                        if rec."Milestone Passed" then begin
                            rec."HISMilestone UserID" := CopyStr(UserId, 1, MaxStrLen(rec."HISMilestone UserID"));
                            rec."HISMilestone Date" := Today;
                        end;
                        rec.Modify(false);
                    end;
                }
                action(RefreshInvoiceNo)
                {
                    Caption = 'Refresh Invoice No.';
                    Image = Refresh;
                    ToolTip = 'Checks and updates Payment Plan Entries with Milestone passed for existing posted invoices.';

                    trigger OnAction()
                    var
                        PaymentLine: Record KVSPSAJobPaymentPlanningEntry;
                        SalesInvLine: Record "Sales Invoice Line";

                        i: Integer;
                        MessageLabel: Label '%1 Payment Plan Entries updated.';
                    begin
                        PaymentLine.SetRange("Milestone Passed", true);
                        PaymentLine.SetRange("Invoice No.", '');
                        if PaymentLine.FindSet(true) then
                            repeat
                                SalesInvLine.Reset();
                                SalesInvLine.SetRange(KVSPSAEntryNoJobPaymPlanEntry, PaymentLine."Entry No.");
                                if SalesInvLine.FindFirst() then begin
                                    PaymentLine."Invoice No." := SalesInvLine."Document No.";
                                    PaymentLine."Invoice Line No." := SalesInvLine."Line No.";
                                    PaymentLine.Modify();
                                    i += 1;
                                end;
                            until PaymentLine.Next() = 0;
                        Message(MessageLabel, i);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(PaymentPlan_Promoted; PaymentPlan) { }
                actionref(ToggleMilestone_Promoted; ToggleMileStone) { }
                actionref(RefreshInvoiceNo_Promoted; RefreshInvoiceNo) { }
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.SetRange("Milestone Passed", true);
        Rec.SetRange("Invoice No.", '');
    end;


}
