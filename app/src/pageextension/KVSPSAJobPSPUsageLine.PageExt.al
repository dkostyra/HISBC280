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
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field("HISPSP Overhead Level 1 (LCY)"; Rec.HISPSPOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec.HISPSPOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Administration Oh. (LCY)"; Rec.HISPSPAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Sales Overhead (LCY)"; Rec.HISPSPSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Risk Overhead (LCY)"; Rec.HISPSPRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Interest Overhead (LCY)"; Rec.HISPSPInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec.HISPSPTotalCostWithOhLCY)
            {
                ApplicationArea = All;
                StyleExpr = GlobalMySumStyle;
            }
            field("HISBudget Overhead Level 1 (LCY)"; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec.HISBudgetAdministrOhLCY)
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

                StyleExpr = GlobalMySumStyle;
            }
        }
        addafter(UsageTotalCostLCY)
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
            field("HISUsg. Risk Overhead (LCY)"; Rec.HISUsgRiskOverheadLCY)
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
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISFCTotalCostWithOh(LCY)"; Rec.HISFCTotalCostWithOverheadLCY)
            {
                ApplicationArea = All;

                StyleExpr = GlobalMySumStyle;
            }
        }
    }

    var
        GlobalMySumStyle: Text;  // TODO PSA 24.3 (?) - Delete Variable, Variable from PSA should be accessible then.
}
