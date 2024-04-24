pageextension 50155 "HISPurchase Agent Activities" extends "Purchase Agent Activities"
{
    layout
    {
        addfirst(content)
        {
            cuegroup("HISPurchase Quotes")
            {
                Caption = 'Purchase Quotes';

                field(HISPurchaseQuotes; Rec."HISPurchase Quotes")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Quotes";
                }
            }
        }
    }
}
