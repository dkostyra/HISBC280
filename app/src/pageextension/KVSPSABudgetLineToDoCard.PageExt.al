pageextension 50226 HISKVSPSABudgetLineToDoCard extends "KVSPSABudget Line To-Do Card"
{
    layout
    {
        addafter(PSPLineGrp)
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;
                }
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
        }
    }
}

