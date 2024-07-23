pageextension 50253 "HISKVSPSA JobBudgetActivity" extends "KVSPSA JobBudgetActivity"
{
    layout
    {
        addafter(Description)
        {
            field(HISDescription2; Rec."Description 2")
            {
                ApplicationArea = All;
            }
            field(HISSupplementNumber; Rec."HISSupplement Number")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Progress)
        {
            field(HISQuantity; Rec.Quantity)
            {
                ApplicationArea = All;
            }
            field("HISUsage Qty. (Base)"; Rec."Usage Qty. (Base)")
            {
                ApplicationArea = All;
            }
            field("HISQty. Time Obligo (Base)"; Rec."Qty. Time Obligo (Base)")
            {
                ApplicationArea = All;
            }
            field("HISQty. to Complete"; Rec."Qty. to Complete")
            {
                ApplicationArea = All;
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = all;
            }
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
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
