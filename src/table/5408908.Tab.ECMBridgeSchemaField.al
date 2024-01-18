table 5408908 "HISECMBridge Schema Field"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge holds a copy of all fields for each recordtree node
    // defined in ECMBridge configuration
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2015-10-20  HAG/kh              SAPERION Direct Access added (Fields 60ff)
    //                                           Field "Schema Type" added

    Caption = 'Schema Field';
    DrillDownPageID = "ECMBridge Schema Field";
    LookupPageID = "ECMBridge Schema Field";

    fields
    {
        field(10; "Schema Name"; Text[250])
        {
            Caption = 'Schema Name';
            TableRelation = "ECMBridge Schema";
        }
        field(15; "Schema Type"; Option)
        {
            OptionCaption = 'ECMBridge Schema,SAPERION DDC';
            OptionMembers = ECMBridge,SAPERION;
        }
        field(20; "No."; Integer)
        {
            Caption = 'No.';
        }
        field(30; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(40; Type; Text[50])
        {
            Caption = 'Type';
        }
        field(50; Length; Integer)
        {
            Caption = 'Length';
        }
        field(60; "Lookup Table"; Text[50])
        {
        }
        field(70; "Lookup Table FIeld"; Text[50])
        {
        }
        field(80; Index; Boolean)
        {
        }
        field(90; Mandatory; Boolean)
        {
        }
        field(100; "Multi Value"; Boolean)
        {
        }
        field(110; Unique; Boolean)
        {
        }
        field(120; "Has Lookup Table"; Boolean)
        {
        }
        field(130; "Lookup Table Is Direct"; Boolean)
        {
        }
        field(140; "Lookup Table Mask"; Text[50])
        {
        }
        field(150; "Multi Value Separators"; Text[50])
        {
        }
    }

    keys
    {
        key(Key1; "Schema Name", "Schema Type", "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

