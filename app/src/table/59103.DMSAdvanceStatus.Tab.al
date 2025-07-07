table 59103 "HISDMS Advance Status"
{
    Caption = 'DMS Advance Status';
    DataClassification = CustomerContent;
    DataPerCompany = false;

    fields
    {
        field(1; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
            TableRelation = Company.Name;
        }
        field(11; Converted; Boolean)
        {
            Caption = 'Converted';
        }
        field(13; "Error"; Boolean)
        {
            Caption = 'Error', Locked = true;
            Editable = false;
        }
        field(14; "Error Detail"; Text[250])
        {
            Caption = 'Error Detail', Locked = true;
            Editable = false;
        }
        field(16; Session; Integer)
        {
            Caption = 'Session', Locked = true;
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Company Name")
        {
            Clustered = true;
        }
    }
}
