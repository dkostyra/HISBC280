table 50041 "HISECM-Sub Document Type"
{
    Caption = 'ECM-Sub Document Type';
    DataClassification = CustomerContent;
    Description = 'ECM-Sub Document Type';
    LookupPageId = "HISECM-Sub Document Type";

    fields
    {
        field(1; "Document Type"; Code[20])
        {
            Caption = 'Document Type';
            NotBlank = true;
        }
        field(2; "Document Subtype"; Text[30])
        {
            Caption = 'Document Subtype';
            NotBlank = true;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document Subtype")
        {
            Clustered = true;
        }
    }
}
