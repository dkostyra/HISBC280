table 50503 "HISSupplement Number"
{
    Caption = 'Supplement Number';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISSupplement Numbers";
    LookupPageId = "HISSupplement Numbers";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }
}
