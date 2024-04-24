pageextension 50145 "HISPostedPhysInvtRecList" extends "Posted Phys. Invt. Rec. List"
{
    layout
    {
        addafter("Person Recorded")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

