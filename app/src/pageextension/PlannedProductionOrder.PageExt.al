pageextension 50076 HISPlannedProductionOrder extends "Planned Production Order"
{
    layout
    {
        modify("KVSPSAJob No.")
        {
            Editable = true;
        }
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISProdOrderCommentFactbox)
            {
                ApplicationArea = all;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = ProdOrderLines;
                UpdatePropagation = Both;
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
}