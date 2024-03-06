#pragma implicitwith disable
pageextension 50261 "HISKVSPSA Job PSP Usage Line" extends "KVSPSA Job PSP Usage Line"
{
    // #1..63
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     39           Add "Outline Agreement No.", Outline Agreement Performance
    //                         51           New Fields Addendum, Effort Range Code
    //                         50           Show New Forecasts Fields Quantity FC, Total Cost (LCY) FC, Total Price (LCY) FC
    //                         54           Add New Fields for Additions
    //                         76           Subtotals for Forecast- and Total OVerhead-Values - Bold
    layout
    {
        addafter(Description)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
            {
                ApplicationArea = All;
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.SaveRecord();
                    // STOP KVS001.stw
                end;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;
            }
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;
            }
        }
        addafter(CommitmentLCY)
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec."HISCommitment w OH Lvl 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;

                trigger OnDrillDown()
                begin
                    // START KVS001.stw
                    Rec.DrillDownCommitment();
                    // STOP KVS001.stw
                end;
            }

            field(HISAddendum; Rec.HISAddendum)
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; Rec."HISTotal Price (LCY) FC")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFCTotalCostwithOh(LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                //                StyleExpr = MySumStyle;
            }
        }
    }

    //Unsupported feature: Code Modification on "TransferTotalsInSumLines(PROCEDURE 5025850)".

    //procedure TransferTotalsInSumLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start psa19.mr
    // stockLiability := 0;

    #4..23
    //  ELSE
    //    "Posting Progress incl. Commit." := 0;
    //  "Posting Progress %" := "Subtotal Posting Progress";
    end;
    //  StockLiability := CalcStockLiability;
    // stop psa19.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..26

      // START KVS001.stw
      "Commitment w. OH Lvl 1 (LCY)" := "Subtotal Commit w. OH L1 (LCY)";
      "PSP Total Cost with Oh. (LCY)" := "Subt.PSP Total Cost w.Oh.(LCY)";
      "Budget Total Cost w. Oh. (LCY)" := "SubtBudg. TotalCost w.Oh.(LCY)";
      "Usg. Total Cost with Oh. (LCY)" := "Subt.Usg.Total Cost w.Oh.(LCY)";
      "FC Total Cost with Oh. (LCY)" := "Subt.FC Total Cost w.Oh.(LCY)";
      "Quantity FC" := "Subtotal Quantity FC";
      "Total Cost (LCY) FC" := "Subtotal Total Cost (LCY) FC";
      // STOP KVS001.stw
    #27..29
    */
    //end;

    //Unsupported feature: Code Modification on "CalcWithDateFilter(PROCEDURE 5025851)".

    //procedure CalcWithDateFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CalcValuesInclDateFilter(Quantity,"Total Cost (LCY)",FilterText);

    // CALCFIELDS("Usage Quantity (Base)","Usage Total Cost (LCY)","Commitment (LCY)",
    //        "Time Commitment","Time Cost Commitment (LCY)");
    "Variance Qty" := Quantity - "Usage Quantity (Base)" - "Time Commitment";
    "Variance Total Cost" :=
      "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Commitment (LCY)" -"Time Cost Commitment (LCY)" - "Stock Liability";

    if "Total Cost (LCY)" <> 0 then begin
      "Posting Progress %" := Round("Usage Total Cost (LCY)" * 100 / "Total Cost (LCY)",0.01);
    #11..21
    PSAJobPSPLineTemp."Subtotal Time Cost Com. (LCY)" := "Time Cost Commitment (LCY)";
    PSAJobPSPLineTemp."Subtotal Total Cost (Usage)" := "Usage Total Cost (LCY)";
    PSAJobPSPLineTemp."Subtotal Commitment (LCY)" := "Commitment (LCY)";

    if not PSAJobPSPLineTemp.Insert then begin
      PSAJobPSPLineTemp.Modify;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
      // START KVS001.stw
      // "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Commitment (LCY)" -"Time Cost Commitment (LCY)" - "Stock Liability";
      "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Commitment w. OH Lvl 1 (LCY)" -"Time Cost Commitment (LCY)" - "Stock Liability";
      // STOP KVS001.stw
    #8..24
    // START KVS001.stw
    PSAJobPSPLineTemp."Subtotal Commit w. OH L1 (LCY)" := "Commitment w. OH Lvl 1 (LCY)";
    // STOP KVS001.stw
    #26..28
    */
    //end;

    //Unsupported feature: Code Modification on "CalcEndTotalWithDateFilter(PROCEDURE 5025852)".

    //procedure CalcEndTotalWithDateFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    PSAJobPSPLineTemp.SetFilter("Line No.",Totaling);
    "Usage Quantity (Base)" := 0;
    "Subtotal Qty. (Usage)" := 0;
    #4..30

    "Variance Qty" := Quantity - "Usage Quantity (Base)" - "Time Commitment";
    "Variance Total Cost" :=
      "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Time Cost Commitment (LCY)" - "Commitment (LCY)" - "Stock Liability";

    if "Total Cost (LCY)" <> 0 then begin
      "Posting Progress %" := "Usage Total Cost (LCY)" / "Total Cost (LCY)" * 100;
      "Posting Progress incl. Commit." :=
        ("Usage Total Cost (LCY)" + "Time Cost Commitment (LCY)" + "Commitment (LCY)" + "Stock Liability") / "Total Cost (LCY)" * 100;
    end else begin
      "Posting Progress %" := 0;
      "Posting Progress incl. Commit." := 0;
    #43..47
      "Cost Variance %" := "Cost Variance" / "Earned Value" * 100;
    if "Job Progress %" <> 0 then
      "Estimated Total Cost" := "Usage Total Cost (LCY)" / "Job Progress %" * 100 ;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..33
      // START KVS001.stw
      // "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Time Cost Commitment (LCY)" - "Commitment (LCY)" - "Stock Liability";
      "Total Cost (LCY)" - "Usage Total Cost (LCY)" - "Time Cost Commitment (LCY)" - "Commitment w. OH Lvl 1 (LCY)" - "Stock Liability";
      // STOP KVS001.stw
    #36..38
        // START KVS004.stw
        // ("Usage Total Cost (LCY)" + "Time Cost Commitment (LCY)" + "Commitment (LCY)" + "Stock Liability") / "Total Cost (LCY)" * 100;
        ("Usage Total Cost (LCY)" + "Time Cost Commitment (LCY)" + "Commitment w. OH Lvl 1 (LCY)" + "Stock Liability") / "Total Cost (LCY)" * 100;
        // STOP KVS004.stw
    #40..50
    */
    //end;
}

#pragma implicitwith restore
