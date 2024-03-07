table 50007 HISAttribute
{
    Caption = 'Attribute';
    DataClassification = CustomerContent;
    DrillDownPageId = HISAttributes;
    LookupPageId = HISAttributes;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Table No."; Integer)
        {
            Caption = 'Table No.';
        }
        field(10; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        Evaluate("Table No.", GetFilter("Table No."));
    end;
}
