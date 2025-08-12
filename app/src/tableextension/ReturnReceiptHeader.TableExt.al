tableextension 50105 HISReturnReceiptHeader extends "Return Receipt Header"
{
    fields
    {
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
        }
    }
}
