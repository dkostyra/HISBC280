pageextension 50169 HISPurchaseOrderArchives extends "Purchase Order Archives"
{
    layout
    {
        addafter("Due Date")
        {
            field("HISPosting Description"; Rec."Posting Description") { ApplicationArea = All; }
        }
    }
}
