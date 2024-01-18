pageextension 50261 HISpageextension50261 extends "PSA Job PSP Usage Line"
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
            field("HISOutline Agreement Performance"; "Outline Agreement Performance")
            {
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.SaveRecord;
                    // STOP KVS001.stw
                end;
            }
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
            }
        }
        addafter("Total Cost (LCY)")
        {
            field("HISPSP Overhead Level 1 (LCY)"; "PSP Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; "PSP Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; "PSP Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; "PSP Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; "PSP Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; "PSP Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; "PSP Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
            field("HISBudget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter("Usage Total Cost (LCY)")
        {
            field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter("Commitment (LCY)")
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; "Commitment w. OH Lvl 1 (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;

                trigger OnDrillDown()
                begin
                    // START KVS001.stw
                    DrillDownCommitment;
                    // STOP KVS001.stw
                end;
            }
        }
        addafter("No Transfer To TempVision")
        {
            field(HISAddendum; Addendum)
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; "Effort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; "Quantity FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; "Total Cost (LCY) FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; "Total Price (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; "FC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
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

