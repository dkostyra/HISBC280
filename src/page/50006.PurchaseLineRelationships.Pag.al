#pragma implicitwith disable
page 50006 "HISPurchase Line Relationships"
{
    ApplicationArea = All;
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
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    Importance = Promoted;
                }
                field("Document No."; Rec."Document No.")
                {
                    Importance = Promoted;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    Importance = Standard;
                }
                field("Related Document Type"; Rec."Related Document Type")
                {
                    Importance = Promoted;
                }
                field("Related Document No."; Rec."Related Document No.")
                {
                    Importance = Promoted;
                }
                field("Related Line No."; Rec."Related Line No.") { }
                field("Suppress Matched Error"; Rec."Suppress Matched Error")
                {
                    Importance = Additional;
                }
            }
        }
    }
}

#pragma implicitwith restore
