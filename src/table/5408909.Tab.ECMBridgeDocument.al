table 5408909 "HISECMBridge Document"
{

    fields
    {
        field(10; UID; Text[50])
        {
        }
        field(20; Name; Text[50])
        {
        }
        field(30; Value; Text[250])
        {
        }
    }

    keys
    {
        key(Key1; UID, Name)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

