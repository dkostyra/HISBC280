table 50041 "HISECM-Sub Document Type"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-09  HHX24   1596       Table created

    Caption = 'ECM-Sub Document Type';
    DataClassification = CustomerContent;
    Description = 'ECM-Sub Document Type';
    LookupPageId = "HISECM-Sub Document Type";

    fields
    {
        field(1; "Document Type"; Code[20])
        {
            Caption = 'Document Type';
        }
        field(2; "Document Subtype"; Text[30])
        {
            Caption = 'Document Subtype';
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
