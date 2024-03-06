pageextension 50205 "HISKVSPSAJob FactBox" extends "KVSPSAJob FactBox"
{
    // #1..16
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     1594         Calc. Liabilty with OH Lvl1- Values
    layout
    {
        addafter(PurchaseLiabilityLCY)
        {
            field("HISPurch. Liability w. OH.L1(LCY)"; Rec."HISPurchLiability w OH.L1(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CalcFields("Active Job Budget Name","Active Version No.");
    if "Active Job Budget Name" <> '' then begin
      SetRange("PSP Job-Budgetfilter","Active Job Budget Name");
    #4..6
      SetRange("PSP Job-Version Filter");
    end;

    CalcFields("Budgeted Cost PSP","Usage Cost (LCY)","Time Liability (LCY)","Purchase Liability (LCY)");
    StockLiability := CalcStockLiability;
    UpdateSums;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
    // START KVS001.stw
    // CALCFIELDS("Budgeted Cost PSP", "Usage Cost (LCY)","Time Liability (LCY)","Purchase Liability (LCY)");
    CalcFields("Budgeted Cost PSP", "Usage Cost (LCY)","Time Liability (LCY)","Purchase Liability (LCY)","Purch. Liability w. OH.L1(LCY)");
    // STOP KVS001.stw

    StockLiability := CalcStockLiability;
    UpdateSums;
    */
    //end;

    //Unsupported feature: Code Modification on "UpdateSums(PROCEDURE 5025852)".

    //procedure UpdateSums();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    RestAmount := "Budgeted Cost PSP" - "Usage Cost (LCY)" - "Time Liability (LCY)" - "Purchase Liability (LCY)" - StockLiability;
    NegRestBudget := RestAmount <= 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    RestAmount := "Budgeted Cost PSP" - "Usage Cost (LCY)" - "Time Liability (LCY)" - "Purchase Liability (LCY)" - StockLiability;
    // START KVS001.stw
    RestAmount := RestAmount + "Purchase Liability (LCY)" - "Purch. Liability w. OH.L1(LCY)";
    // STOP KVS001.stw
    NegRestBudget := RestAmount <= 0;
    */
    //end;
}
