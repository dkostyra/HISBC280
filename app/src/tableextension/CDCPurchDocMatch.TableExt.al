tableextension 50405 "HISCDC Purch. Doc. Match" extends "CDC Purch. Doc. Match"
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
