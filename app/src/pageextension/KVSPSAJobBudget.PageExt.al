pageextension 50256 "HISKVSPSA Job Budget" extends "KVSPSA Job Budget"
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec.HISBudgetAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Sales Overhead (LCY)"; Rec.HISBudgetSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Risk Overhead (LCY)"; Rec.HISBudgetRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Interest Overhead (LCY)"; Rec.HISBudgetInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec.HISBudgetTotalCostWithOhLCY)
            {
                ApplicationArea = All;
            }
        }
        addafter(UsageCostLCY)
        {
            field("HISUsg. Overhead Level 1 (LCY)"; Rec.HISUsageOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec.HISUsageOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISUsgAdministrationOh(LCY)"; Rec.HISUsageAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec.HISUsageSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec.HISUsageRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISUsgInterestOverhead(LCY)"; Rec.HISUsageInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISUsgTotalCostWithOh(LCY)"; Rec.HISUsageTotalCostWithOhLCY)
            {
                ApplicationArea = All;
            }
        }
        addafter(QtyunpTimeSheet)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
        addafter(SplitLine)
        {
            action(HISKVSSplitLineByDirectUnitCost)
            {
                ApplicationArea = All;
                Caption = 'Split Line by Direct Unit Cost';
                Image = Splitlines;
                trigger OnAction()
                var
                    ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
                begin
                    ExtPSAJobBudgetLineLoc.SplitLineByAmount(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}

