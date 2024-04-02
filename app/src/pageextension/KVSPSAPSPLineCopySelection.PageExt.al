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
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; Rec."HISTotal Price (LCY) FC")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISFCTotalCostwithOh(LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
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

