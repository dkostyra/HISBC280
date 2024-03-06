#pragma implicitwith disable
pageextension 50024 "HISSales Order Subform" extends "Sales Order Subform"
{
    // #1..105
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "HISCustomer Reference"
    // 002 HIS     2022-11-03  DAKO                 New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Blanket Order Line No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
