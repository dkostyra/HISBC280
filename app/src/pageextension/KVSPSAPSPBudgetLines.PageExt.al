pageextension 50202 HISKVSPSAPSPBudgetLines extends "KVSPSAPSP Budget Lines"
{
    layout
    {
        addafter(No)
        {
            field("HISVendor Item No."; Rec."HISVendor Item No.") { ApplicationArea = All; }
        }
        addafter(ActSalesQtyBase)
        {
            field("HISQty. in Purchase Order (Base)"; Rec."Qty. in Purchase Order (Base)") { ApplicationArea = All; }
        }
        addafter(QtyunpTimeSheet)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrationOhLCY; Rec.HISBudgetAdministrationOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field("HISSupplement Number"; Rec."HISSupplement Number") { ApplicationArea = All; }
        }
    }
}
