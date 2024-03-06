#pragma implicitwith disable
pageextension 50184 "HISKVSPSAChart of Job Accounts" extends "KVSPSAChart of Job Accounts"
{
    // #1..15
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     74           new field: 50000 "Amt. Rcd. Not Inv. (LCY)"
    layout
    {
        addafter(BudgetedPriceLCY)
        {
            field("HISAmt. Rcd. Not Inv. (LCY)"; Rec."HISAmt. Rcd. Not Inv. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
