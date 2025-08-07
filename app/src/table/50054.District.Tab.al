table 50054 HISDistrict
{
    Caption = 'District';
    DataClassification = CustomerContent;
    LookupPageId = HISDistricts;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            OptimizeForTextSearch = true;
        }
        field(3; "County"; Text[30])
        {
            Caption = 'County';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
