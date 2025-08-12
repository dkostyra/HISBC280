pageextension 50201 HISKVSPSAPSPLineFactBox2 extends "KVSPSAPSP-Line FactBox 2"
{
    layout
    {
        addafter(TotalCost)
        {
            field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY) { ApplicationArea = All; }
            field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY) { ApplicationArea = All; }
            field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY) { ApplicationArea = All; }
            field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrOhLCY; Rec.HISBudgetAdministrOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
    }
}
