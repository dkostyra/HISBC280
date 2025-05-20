pageextension 50134 HISReleasedProductionOrder extends "Released Production Order"
{
    layout
    {
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISProdOrderCommentFactbox)
            {
                ApplicationArea = All;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = ProdOrderLines;
                SubPageLink =
                    "Prod. Order No." = field("Prod. Order No."),
                    "Line No." = field("Line No.");
                UpdatePropagation = Both;
            }
            part(BudgetLineTextFactbox; HISTextLinesFactbox)
            {
                ApplicationArea = All;
                Caption = 'Budget Line Texts', Comment = 'Budgetzeilentexte';
                Provider = ProdOrderLines;
                SubPageLink =
                    "Job No." = field("KVSPSAJob No."),
                    "Phase Code" = field(KVSPSAPhaseCode),
                    "Task Code" = field(KVSPSATaskCode),
                    "Step Code" = field(KVSPSAStepCode),
                    "Work Package Code" = field("KVSPSAWork Package Code"),
                    "To-Do No." = field("HISKVSPSATo-Do No."),
                    "Line No." = field("KVSPSAJob Budget Line No.");
                SubPageView = where(Active = const(true));
                UpdatePropagation = Both;
                Visible = false;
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