tableextension 50405 HISCDCPurchDocMatch extends "CDC Purch. Doc. Match"
{
    fields
    {
        field(50000; "HISDocument Type"; Enum HISCDCDocumentType)
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
        }
    }
}
