table 5408921 "HISECMBridge Index"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...

    Caption = 'ECMBridge Index';
    DataPerCompany = false;

    fields
    {
        field(1; JobNo; Integer)
        {
            Caption = 'Job No.';
            TableRelation = "ECMBridge Job";
        }
        field(2; LineNo; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(10; DMSFieldName; Text[50])
        {
            Caption = 'ECM Field Name';
        }
        field(11; DMSFieldValue; Text[250])
        {
            Caption = 'ECM Field Value';
        }
        field(12; IsFilter; Boolean)
        {
            Caption = 'Filter';
        }
    }

    keys
    {
        key(Key1; JobNo, LineNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

