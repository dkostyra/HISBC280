pageextension 50107 HISFirmPlannedProdOrder extends "Firm Planned Prod. Order"
{
    layout
    {
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISProdOrderCommentFactbox)
            {
                ApplicationArea = all;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = ProdOrderLines;
                UpdatePropagation = Both;
                SubPageLink =
                    "Prod. Order No." = field("Prod. Order No."),
                    "Line No." = field("Line No.");
            }
            part(BudgetLineTextFactbox; HISTextLinesFactbox)
            {
                Visible = false;
                ApplicationArea = all;
                Caption = 'Budget Line Texts', Comment = 'Budgetzeilentexte';
                Provider = ProdOrderLines;
                UpdatePropagation = Both;
                SubPageView = where(active = const(true));
                SubPageLink =
                    "Job No." = field("KVSPSAJob No."),
                    "Phase Code" = field(KVSPSAPhaseCode),
                    "Task Code" = field(KVSPSATaskCode),
                    "Step Code" = field(KVSPSAStepCode),
                    "Work Package Code" = field("KVSPSAWork Package Code"),
                    "To-Do No." = field("HISKVSPSATo-Do No."),
                    "Line No." = field("KVSPSAJob Budget Line No.");
            }
        }
    }
    actions
    {
        addlast("O&rder")
        {
            action(HISDispositionList)

            {
                ApplicationArea = All;
                Caption = 'Disposition List';
                Image = PrintReport;
                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                begin
                    ProdOrder.SetRange(Status, Rec.Status);
                    ProdOrder.SetRange("No.", Rec."No.");
                    Report.RunModal(Report::"HISDisposition List", true, false, ProdOrder);
                end;
            }
        }
    }
}