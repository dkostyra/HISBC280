table 5408932 "HISECMBridge Hitlist"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-01-15  kha               created


    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
        }
        field(3; Value1; Text[250])
        {
        }
        field(4; Value2; Text[250])
        {
        }
        field(5; Value3; Text[250])
        {
        }
        field(6; Value4; Text[250])
        {
        }
        field(7; Value5; Text[250])
        {
        }
        field(8; Value6; Text[250])
        {
        }
        field(9; Value7; Text[250])
        {
        }
        field(10; Value8; Text[250])
        {
        }
        field(11; Value9; Text[250])
        {
        }
        field(12; Value10; Text[250])
        {
        }
        field(100; Uid; Text[250])
        {
        }
        field(101; FileCount; Text[10])
        {
            Caption = 'No. files';
        }
        field(102; Indent; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

