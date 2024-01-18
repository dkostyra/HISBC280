pageextension 50089 HISpageextension50089 extends "VAT Posting Setup"
{
    // #1..29
    // 
    // 
    // 001  HIS.DAKO  03.03.2023  "OPP Shift Post.Type Sal/Prch." disabled
    layout
    {
        modify("OPP Shift Post.Type Sal/Prch.")
        {
            Visible = false;
            Enabled = false;
            Editable = false;
        }
    }
}

