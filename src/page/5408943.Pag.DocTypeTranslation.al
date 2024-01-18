page 5408943 "HISDocType Translation"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2015-01-30  HAG/kh              Create page ...

    Caption = 'Document Type Translation';
    PageType = List;
    SourceTable = "DocType Translation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table ID"; "Table ID")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Schema Extension"; "Schema Extension")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        "Fields": Record "Field";
}

