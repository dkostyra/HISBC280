// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-18  AnMa    200179237   new object

pageextension 50078 "HISHisBlanket Purchase Order" extends "Blanket Purchase Order"
{
    layout
    {
        addbefore("Vendor Order No.")
        {
            field("HISVendor Quote No."; Rec."HISVendor Quote No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Vendor Order No.")
        {
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
            }
        }
    }
}
