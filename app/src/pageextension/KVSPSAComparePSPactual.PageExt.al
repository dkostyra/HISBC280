pageextension 50260 "HISKVSPSACompare PSP / actual" extends "KVSPSACompare PSP / actual"
{
    // #1..28
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     54           Replace Commitment by Commitment with Overhead

    // ToDo : Addition
    //Unsupported feature: Code Modification on "CalcPSPLines(PROCEDURE 5025850)".

    //procedure CalcPSPLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    PSPLine.SetRange("Job No.","Job No.");
    PSPLine.SetRange("Job Budget Name","Job Budget Name");
    PSPLine.SetRange("Version No.","Version No.");
    #4..13
         //stop psa009.tst
          PSPLine.CalcStockLiability; //incl. filling field "Stock Liability
          PSPLine.CalcFields("Usage Quantity (Base)","Usage Total Cost (LCY)","Commitment (LCY)",
            "Time Commitment","Time Cost Commitment (LCY)");
          PSPLine."Variance Qty" := PSPLine.Quantity - PSPLine."Usage Quantity (Base)" - PSPLine."Time Commitment";
          PSPLine."Variance Total Cost" := PSPLine."Total Cost (LCY)" - PSPLine."Usage Total Cost (LCY)"
            - PSPLine."Commitment (LCY)" -PSPLine."Time Cost Commitment (LCY)" - PSPLine."Stock Liability";
          if PSPLine."Total Cost (LCY)" <> 0 then begin
            PSPLine."Posting Progress %" := Round(PSPLine."Usage Total Cost (LCY)" * 100 / PSPLine."Total Cost (LCY)",0.01);
            PSPLine."Posting Progress incl. Commit." :=
              Round((PSPLine."Usage Total Cost (LCY)" + PSPLine."Commitment (LCY)" + PSPLine."Time Cost Commitment (LCY)") * 100
              / PSPLine."Total Cost (LCY)",0.01);
          end;
          PSPLine.CalcEarnedValue;
          PSPLine.Modify;
        end;
      until PSPLine.Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16
            // START KVS001.stw
            // "Time Commitment","Time Cost Commitment (LCY)");
            "Time Commitment","Time Cost Commitment (LCY)","Commitment w. OH Lvl 1 (LCY)");
            // STOP KVS001.stw
          PSPLine."Variance Qty" := PSPLine.Quantity - PSPLine."Usage Quantity (Base)" - PSPLine."Time Commitment";
          PSPLine."Variance Total Cost" := PSPLine."Total Cost (LCY)" - PSPLine."Usage Total Cost (LCY)"
            // START KVS001.stw
            // - PSPLine."Commitment (LCY)" -PSPLine."Time Cost Commitment (LCY)" - PSPLine."Stock Liability";
            - PSPLine."Commitment w. OH Lvl 1 (LCY)" -PSPLine."Time Cost Commitment (LCY)" - PSPLine."Stock Liability";
            // STOP KVS001.stw
    #21..23
              // START KVS001.stw
              // ROUND((PSPLine."Usage Total Cost (LCY)" + PSPLine."Commitment (LCY)" + PSPLine."Time Cost Commitment (LCY)") * 100
              Round((PSPLine."Usage Total Cost (LCY)" + PSPLine."Commitment w. OH Lvl 1 (LCY)" + PSPLine."Time Cost Commitment (LCY)") * 100
              // STOP KVS001.stw
    #25..30
    */
    //end;
}
