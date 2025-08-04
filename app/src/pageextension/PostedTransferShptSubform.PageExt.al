pageextension 50298 "Posted Transfer Shpt. Subform" extends "Posted Transfer Shpt. Subform"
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
