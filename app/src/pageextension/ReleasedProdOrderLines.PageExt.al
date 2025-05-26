pageextension 50273 HISReleasedProdOrderLines extends "Released Prod. Order Lines"
{
    layout
    {
        addlast(Control1)
        {
            field("HISKVSPSATo-Do No."; Rec."HISKVSPSATo-Do No.")
            {
                ApplicationArea = All;
            }
        }
    }
}