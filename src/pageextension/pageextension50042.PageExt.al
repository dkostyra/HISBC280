#pragma implicitwith disable
pageextension 50042 HISpageextension50042 extends "Sales Cr. Memo Subform"
{
    // #1..86
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "HISCustomer Reference"
    layout
    {
        addafter("Blanket Order No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

