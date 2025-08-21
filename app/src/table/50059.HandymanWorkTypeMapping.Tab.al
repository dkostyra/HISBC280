table 50059 HISHandymanWorkTypeMapping
{
    DataClassification = CustomerContent;
    Caption = 'Work Type Mapping';

    fields
    {
        field(1; "Work Type"; Code[10])
        {
            Caption = 'Work Type';
        }
        field(2; "Work Package"; Code[20])
        {
            Caption = 'Work Package';
        }
    }

    keys
    {
        key(PK; "Work Type")
        {
            Clustered = true;
        }
    }
}