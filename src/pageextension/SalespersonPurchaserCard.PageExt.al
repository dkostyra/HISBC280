#pragma implicitwith disable
pageextension 50115 "HISSalesperson/Purchaser Card" extends "Salesperson/Purchaser Card"
{
    // #1..23
    //
    // HIS
    // ---
    // 001 2022-05-17  DAKO  Merge New Fields "ReleaseLimit Code", "HISRelease Limit Amount"
    layout
    {
        addafter("E-Mail")
        {
            field("HISRelease Limit Code"; Rec."HISRelease Limit Code")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}

#pragma implicitwith restore
