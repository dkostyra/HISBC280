pageextension 50294 "HISPurchase Return Order" extends "Purchase Return Order"
{
    layout
    {
        addafter("KVSPSA Job No.")
        {
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }
}
