pageextension 50261 HISKVSPSAJobPSPUsageLine extends "KVSPSA Job PSP Usage Line"
{
    layout
    {
        addafter(Description)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.") { ApplicationArea = All; }
        }
        addafter(UsageTotalCostLCY)
        {
            field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY) { ApplicationArea = All; }
            field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY) { ApplicationArea = All; }
            field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY) { ApplicationArea = All; }
            field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrOhLCY; Rec.HISBudgetAdministrOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsageAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsgRiskOverheadLCY; Rec.HISUsgRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
        }
        addafter(CommitmentLCY)
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec.HISCommitmentWithOHLvl1LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;

                trigger OnDrillDown()
                begin
                    Rec.DrillDownCommitment();
                end;
            }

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
                StyleExpr = GlobalMySumStyle;
                Visible = false;
            }
            field(HISTotalCostLCYFC; Rec.HISTotalCostLCYFC)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
                Visible = false;
            }
            field(HISTotalPriceLCYFC; Rec.HISTotalPriceLCYFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY) { ApplicationArea = All; }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY) { ApplicationArea = All; }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY) { ApplicationArea = All; }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY) { ApplicationArea = All; }
            field(HISFCTotalCostWithOhL1LCY; Rec.HISFCTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field(HISFCTotalCostWithOhL2LCY; Rec.HISFCTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
        }
    }
}