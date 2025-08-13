pageextension 50042 HISSalesCrMemoSubform extends "Sales Cr. Memo Subform"
{
    layout
    {
        addafter("Blanket Order No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference") { ApplicationArea = All; }
        }
    }
}
