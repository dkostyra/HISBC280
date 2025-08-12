pageextension 50298 PostedTransferShptSubform extends "Posted Transfer Shpt. Subform"
{
    layout
    {
        addbefore("Item No.")
        {
            field("HISPosition No."; Rec."HISPosition No.") { ApplicationArea = All; }
        }
    }
}
