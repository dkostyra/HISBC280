#pragma implicitwith disable
pageextension 50187 HISpageextension50187 extends KVSPSAJobPSPLineListPart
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
            field("HISOutline Agreement Performance"; Rec."HISOutlineAgreementPerformance")
            {
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    CurrPage.SaveRecord;
                end;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                Description = 'KVS New';
            }

            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }

            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }

            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec."HISCommitment w OH Lvl 1 (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;

                trigger OnDrillDown()
                begin
                    // START KVS001.stw
                    Rec.DrillDownCommitment;
                    // STOP KVS001.stw
                end;
            }

            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }

            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                Description = 'KVS New';
            }

            field(HISAddendum; Rec.HISAddendum)
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; Rec."HISTotal Price (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
    }
}

#pragma implicitwith restore

