tableextension 50105 "HISReturn Receipt Header" extends "Return Receipt Header"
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
