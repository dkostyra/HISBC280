table 50047 "HISAudit Work Package Filter"
{

    fields
    {
        field(1; "Audit Code"; Code[20])
        {
            Caption = 'Audit Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            DataClassification = ToBeClassified;
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(3; "Min. Net Amount"; Decimal)
        {
            Caption = 'Min. Net Amount';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Audit Code", "Work Package Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

