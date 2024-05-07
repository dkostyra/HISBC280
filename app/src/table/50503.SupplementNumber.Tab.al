table 50503 HISSupplementNumber
{
    Caption = 'Supplement Number';
    DataClassification = CustomerContent;
    DrillDownPageId = HISSupplementNumbers;
    LookupPageId = HISSupplementNumbers;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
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
