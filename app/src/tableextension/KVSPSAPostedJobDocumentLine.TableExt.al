tableextension 50151 "HISKVSPSAPostedJobDocumentLine" extends "KVSPSAPosted Job Document Line"
{
    fields
    {
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total gross weight';
            DataClassification = CustomerContent;
            Editable = false;
            DecimalPlaces = 0 : 5;
        }
    }
}
