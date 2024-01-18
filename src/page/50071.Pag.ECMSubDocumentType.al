page 50071 "HISECM-Sub Document Type"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-17  HHX24   1596       Page created

    Caption = 'ECM-Sub Document Type';
    PageType = List;
    SourceTable = "ECM-Sub Document Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; "Document Type")
                {
                }
                field("Document Subtype"; "Document Subtype")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

