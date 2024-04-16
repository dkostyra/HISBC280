pageextension 50025 "HISSales Invoice Subform" extends "Sales Invoice Subform"
{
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
                Visible = false;
            }
            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
    }
}

