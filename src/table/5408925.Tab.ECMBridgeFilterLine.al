table 5408925 "HISECMBridge Filter Line"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-05-20  HAG/kh              Create table ...

    Caption = 'ECMBridge Filterline';

    fields
    {
        field(10; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(40; Schema; Text[250])
        {
            Caption = 'Schema';
        }
        field(50; "Schema Field No."; Integer)
        {
            Caption = 'Schema Field No.';
            TableRelation = "ECMBridge Schema Field"."No." WHERE ("Schema Name" = FIELD (Schema));
        }
        field(60; "Schema Field Name"; Text[50])
        {
            CalcFormula = Lookup ("ECMBridge Schema Field".Name WHERE ("Schema Name" = FIELD (Schema),
                                                                      "No." = FIELD ("Schema Field No.")));
            Caption = 'Schema Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90; "Filter Value"; Text[250])
        {
            Caption = 'Value';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

