table 50036 "HISGuarantee Type"
{
    Caption = 'Guarantee Type';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISGuarantee Types";
    LookupPageId = "HISGuarantee Types";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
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
