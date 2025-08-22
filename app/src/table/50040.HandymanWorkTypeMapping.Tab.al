table 50040 HISHandymanWorkTypeMapping
{
    DataClassification = CustomerContent;
    Caption = 'Work Type Mapping';

    fields
    {
        field(1; "Work Type"; Code[10])
        {
            Caption = 'Work Type';
            TableRelation = "Work Type".Code;
        }
        field(2; "Work Package"; Code[20])
        {
            Caption = 'Work Package';
            TableRelation = "KVSPSAWork Package".Code;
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