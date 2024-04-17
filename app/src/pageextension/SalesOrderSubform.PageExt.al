pageextension 50024 "HISSales Order Subform" extends "Sales Order Subform"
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
        }
    }
}

