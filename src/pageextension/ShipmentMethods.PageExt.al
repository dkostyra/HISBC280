pageextension 50002 "HISShipment Methods" extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("HISDo not print Shipping Address"; Rec.HISDoNotPrintShippingAddress)
            {
                ApplicationArea = All;
                Caption = 'Do not print Shipping Address';
            }
        }
    }
}
