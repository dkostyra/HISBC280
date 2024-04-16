pageextension 50231 "HISKVSPSAPSPLineCopySelection" extends "KVSPSAPSP-Line Copy Selection"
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
            field("HISFC Overhead Level 1 (LCY)"; Rec.HISFCOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Overhead Level 2 (LCY)"; Rec.HISFCOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Administration Oh. (LCY)"; Rec.HISFCAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Sales Overhead (LCY)"; Rec.HISFCSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Risk Overhead (LCY)"; Rec.HISFCRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Interest Overhead (LCY)"; Rec.HISFCInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFCTotalCostwithOh(LCY)"; Rec.HISFCTotalCostWithOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

