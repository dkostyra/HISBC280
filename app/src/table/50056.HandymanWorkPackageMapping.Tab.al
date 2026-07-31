table 50056 HISHandymanWorkPackageMapping
{
    DataClassification = CustomerContent;
    Caption = 'Handyman Work Package Mapping';

    fields
    {
        field(1; "Work Package Type"; Enum HISHandymanWorkPackageType)
        {
            Caption = 'Work Package Type';
        }
        field(2; "Work Package"; Code[20])
        {
            Caption = 'Work Package';
            TableRelation = "KVSPSAWork Package".Code;
        }
    }

    keys
    {
        key(PK; "Work Package Type")
        {
            Clustered = true;
        }
    }
}