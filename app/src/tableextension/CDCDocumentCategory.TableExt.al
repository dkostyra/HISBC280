tableextension 50396 HISCDCDocumentCategory extends "CDC Document Category"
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
