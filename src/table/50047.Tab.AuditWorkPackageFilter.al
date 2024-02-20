table 50047 "HISAudit Work Package Filter"
{
    Caption = 'HISAudit Work Package Filter';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Audit Code"; Code[20])
        {
            Caption = 'Audit Code';
        }
        field(2; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(3; "Min. Net Amount"; Decimal)
        {
            Caption = 'Min. Net Amount';
        }
    }

    keys
    {
        key(Key1; "Audit Code", "Work Package Code")
        {
            Clustered = true;
        }
    }
}
