pageextension 50143 "HISPostedPhysInvtOrderList" extends "Posted Phys. Invt. Order List"
{
    layout
    {
        modify("Person Responsible")
        {
            Visible = false;
        }
        addafter("No. Finished Recordings")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

