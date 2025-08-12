pageextension 50231 HISKVSPSAPSPLineCopySelection extends "KVSPSAPSP-Line Copy Selection"
{
    layout
    {
        addafter(Description)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
        }
        addlast(RepeaterControl)
        {
            field(HISAddendum; Rec.HISAddendum)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISQuantityFC; Rec.HISQuantityFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISTotalCostLCYFC; Rec.HISTotalCostLCYFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISTotalPriceLCYFC; Rec.HISTotalPriceLCYFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCTotalCostWithOhL1LCY; Rec.HISFCTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCTotalCostWithOhL2LCY; Rec.HISFCTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetAdministrOhLCY; Rec.HISBudgetAdministrOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsgRiskOverheadLCY; Rec.HISUsgRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
