table 50038 "HISInsurance Scope of Coverage"
{
    Caption = 'Scope of Coverage';
    DataClassification = CustomerContent;
    DrillDownPageId = "Insurance Scopes of Coverage";
    LookupPageId = "Insurance Scopes of Coverage";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(3; Sum; Decimal)
        {
            Caption = 'Sum';
        }
        field(10; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
    }

    keys
    {
        key(Key1; "Code", "Line No.")
        {
            Clustered = true;
        }
    }
}
