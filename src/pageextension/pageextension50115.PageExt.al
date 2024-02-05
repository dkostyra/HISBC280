#pragma implicitwith disable
pageextension 50115 HISpageextension50115 extends "Salesperson/Purchaser Card"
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
                Description = 'HIS';
                ApplicationArea = All;
            }
            field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount")
            {
                Description = 'HIS';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

