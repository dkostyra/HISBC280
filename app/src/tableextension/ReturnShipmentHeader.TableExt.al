tableextension 50103 "HISReturn Shipment Header" extends "Return Shipment Header"
{
    fields
    {
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(HISKey1; "HISDocument Archived")
        {
        }
    }
}
