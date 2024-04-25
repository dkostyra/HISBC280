pageextension 50115 "HISSalesperson/Purchaser Card" extends "Salesperson/Purchaser Card"
{
    layout
    {
        addafter("E-Mail")
        {
            field("HISRelease Limit Code"; Rec."HISRelease Limit Code")
            {
                ApplicationArea = All;
            }
            field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount")
            {
                ApplicationArea = All;
            }
        }
    }
}

