table 5408910 HISMask
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge holds a copy of all Saperion Masks (Query  or Index)
    // 
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2015-10-21  HAG/kh              Create table ...


    fields
    {
        field(10; "DDC Name"; Text[50])
        {
        }
        field(20; Name; Text[50])
        {
        }
        field(30; Type; Text[30])
        {
        }
    }

    keys
    {
        key(Key1; "DDC Name", Name)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

