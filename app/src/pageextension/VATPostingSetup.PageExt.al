pageextension 50089 HISVATPostingSetup extends "VAT Posting Setup"
{
    layout
    {
        modify("OPP Shift Post.Type Sal/Prch.")
        {
            Editable = false;
            Enabled = false;
            Visible = false;
        }
    }
}
