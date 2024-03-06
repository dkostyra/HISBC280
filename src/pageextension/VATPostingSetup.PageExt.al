pageextension 50089 "HISVAT Posting Setup" extends "VAT Posting Setup"
{
    // #1..29
    //
    //
    // 001  HIS.DAKO  03.03.2023  "OPP Shift Post.Type Sal/Prch." disabled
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
