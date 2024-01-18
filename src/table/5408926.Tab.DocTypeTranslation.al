table 5408926 "HISDocType Translation"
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
    // 000       2015-01-28  HAG/kh              Create table ...

    Caption = 'Document Type Translation';

    fields
    {
        field(1; "Table ID"; Integer)
        {
            Caption = 'Table id';
            NotBlank = true;
            TableRelation = Object.ID WHERE (Type = CONST (Table));
        }
        field(2; "Document Type"; Integer)
        {
            Caption = 'Document type';
        }
        field(3; "Schema Extension"; Text[100])
        {
            Caption = 'Schema Extension';
        }
    }

    keys
    {
        key(Key1; "Table ID", "Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        "Fields": Record "Field";
}

