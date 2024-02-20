table 50027 "HISEquipment Category"
{
    Caption = 'Equipment Category';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEquipment Category List";
    LookupPageId = "HISEquipment Category List";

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
