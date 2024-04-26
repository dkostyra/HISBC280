pageextension 50077 "HISGen. Product Posting Groups" extends "Gen. Product Posting Groups"
{
    layout
    {
        addlast(Control1)
        {
            field(HISUseIndirectCostPerc; Rec.HISUseIndirectCostPerc)
            {
                ApplicationArea = All;
            }
        }
    }
}
