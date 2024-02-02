pageextension 50002 HISpageextension50002 extends "Shipment Methods"
{

    layout
    {
        addafter(Description)
        {
            field("HISDo not print Shipping Address"; Rec.HISDoNotPrintShippingAddress)
            {
                Caption = 'Do not print Shipping Address';
                ApplicationArea = All;
            }
        }
    }
}

