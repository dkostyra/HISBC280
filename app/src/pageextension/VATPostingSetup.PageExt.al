pageextension 50089 "HISVAT Posting Setup" extends "VAT Posting Setup"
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
