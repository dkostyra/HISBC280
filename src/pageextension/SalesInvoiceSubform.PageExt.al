#pragma implicitwith disable
pageextension 50025 "HISSales Invoice Subform" extends "Sales Invoice Subform"
{
    // #1..93
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-01 DAKO     HIS126_2     New Field "HISCustomer Reference"
    // 002 HIS271  2021-06-14 DAKO     200051825    New Field "Entry No. Planning Entry"
    // 003 HIS     2022-10-27 DAKO                  New Field "Description 2"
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
            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
