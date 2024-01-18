tableextension 50001 HISShipmentMethod extends "Shipment Method"
{
    fields
    {
        field(50000; HISDoNotPrintShippingAddress; Boolean)
        {
            Caption = 'Do not print Shipping Address';
            DataClassification = ToBeClassified;
        }
    }
}

