pageextension 50077 "HISGen. Product Posting Groups" extends "Gen. Product Posting Groups"
{
    layout
    {
        addafter("Auto Insert Default")
        {
            field("HISUse Indirect Cost %"; Rec."HISUseIndirectCost%")
            {
                ApplicationArea = All;
            }
        }
    }
}
