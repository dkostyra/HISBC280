table 5408907 "HISECMBridge Schema"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge holds a copy of all Recordtree Nodes defined in ECMBridge
    // Configuration
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2015-10-20  HAG/kh              SAPERION Direct Access added ("Schema Type")

    Caption = 'Schema';
    DrillDownPageID = "ECMBridge Schema";
    LookupPageID = "ECMBridge Schema";

    fields
    {
        field(10; Name; Text[250])
        {
            Caption = 'Name';
        }
        field(15; "Schema Type"; Option)
        {
            OptionCaption = 'ECMBridge Schema,SAPERION DDC';
            OptionMembers = ECMBridge,SAPERION;
        }
        field(20; "Number Of Fields"; Integer)
        {
            CalcFormula = Count ("ECMBridge Schema Field" WHERE ("Schema Name" = FIELD (Name)));
            Caption = 'Number Of Fields';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; Name, "Schema Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

