table 50057 HISHandymanOrderTypeMapping
{
    DataClassification = CustomerContent;
    Caption = 'Handyman Order Type Mapping';

    fields
    {
        field(1; "Handyman Order Type"; Text[2])
        {
            Caption = 'Handyman Order Type';
        }
        field(2; "Job Template"; Code[20])
        {
            Caption = 'Job Template';
            TableRelation = "KVSPSAJob Template".Code;
        }
    }

    keys
    {
        key(PK; "Handyman Order Type")
        {
            Clustered = true;
        }
    }

}