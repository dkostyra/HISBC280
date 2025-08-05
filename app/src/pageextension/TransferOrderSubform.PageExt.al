pageextension 50297 "HISTransfer Order Subform" extends "Transfer Order Subform"
{
    layout
    {
        addbefore("Item No.")
        {
            field("HISPosition No."; Rec."HISPosition No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
