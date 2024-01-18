table 50038 "HISInsurance Scope of Coverage"
{
    Caption = 'Scope of Coverage';
    DrillDownPageID = "Insurance Scopes of Coverage";
    LookupPageID = "Insurance Scopes of Coverage";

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
            DataClassification = ToBeClassified;
        }
        field(10; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Code", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

