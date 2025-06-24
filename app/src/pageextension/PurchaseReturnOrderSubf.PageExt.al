pageextension 50292 "HISPurchase Return Order Subf." extends "Purchase Return Order Subform"
{
    layout
    {
        addafter("Job No.")
        {
            field("Expected Receipt Date"; Rec."Expected Receipt Date")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }
}