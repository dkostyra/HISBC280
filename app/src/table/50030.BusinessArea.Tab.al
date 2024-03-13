table 50030 "HISBusiness Area"
{
    Caption = 'Business Area';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISBusiness Areas";
    LookupPageId = "HISBusiness Areas";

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
