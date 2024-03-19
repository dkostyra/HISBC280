pageextension 50187 HISKVSPSAJobPSPLineListPart extends KVSPSAJobPSPLineListPart
{
    // #1..108
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     39           Add "Outline Agreement No.", Outline Agreement Performance
    //                         51           New Fields Addendum, Effort Range Code
    //                         50           Show New Forecasts Fields Quantity FC, Total Cost (LCY) FC, Total Price (LCY) FC
    //                         54           Add Several new Fields for Additions
    //                         76           Subtotals for Forecast- and Total OVerhead-Values - Bold
    //                         77           Decimalplaces 2:2 for job Progress
    //                         200053731    New Field "Print Order No. Addition"
    layout
    {
        addafter(FixedStartingDate)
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

            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }

            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }

            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec."HISCommitment w OH Lvl 1 (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
                Visible = false;

                trigger OnDrillDown()
                begin
                    // START KVS001.stw
                    Rec.DrillDownCommitment();
                    // STOP KVS001.stw
                end;
            }

            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }

            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                ApplicationArea = All;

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
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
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

            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFCTotalCostwithOh(LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }
        }
    }
}

