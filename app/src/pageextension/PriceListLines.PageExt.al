pageextension 50654 HISPriceListLines extends "Price List Lines"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2") { ApplicationArea = All; }
        }
    }
}
