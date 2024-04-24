pageextension 50142 "HISPosted Phys. Invt. Order" extends "Posted Phys. Invt. Order"
{
    layout
    {
        modify("Person Responsible")
        {
            Visible = false;
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

