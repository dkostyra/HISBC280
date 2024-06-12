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
      UsageTotalCostWithOhLCY := "Subt.Usg.Total Cost w.Oh.(LCY)";
      FCTotalCostWithOhLCY := "Subt.FC Total Cost w.Oh.(LCY)";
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
