pageextension 50155 HISPurchaseAgentActivities extends "Purchase Agent Activities"
{
    layout
    {
        addfirst(content)
        {
            cuegroup(HISPurchaseQuotesGrp)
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
