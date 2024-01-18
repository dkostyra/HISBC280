page 50006 "HISPurchase Line Relationships"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS012  2019-10-04  DAKO                 Created.

    Caption = 'Related Document Lines';
    Editable = false;
    PageType = List;
    SourceTable = "CDC Purchase Line Relationship";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; "Document Type")
                {
                    Importance = Promoted;
                }
                field("Document No."; "Document No.")
                {
                    Importance = Promoted;
                }
                field("Document Line No."; "Document Line No.")
                {
                    Importance = Standard;
                }
                field("Related Document Type"; "Related Document Type")
                {
                    Importance = Promoted;
                }
                field("Related Document No."; "Related Document No.")
                {
                    Importance = Promoted;
                }
                field("Related Line No."; "Related Line No.")
                {
                }
                field("Suppress Matched Error"; "Suppress Matched Error")
                {
                    Importance = Additional;
                }
            }
        }
    }

    actions
    {
    }
}

