pageextension 50144 "HISPostedPhysInvtRecording" extends "Posted Phys. Invt. Recording"
{
    layout
    {
        addafter("Allow Recording Without Order")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISRecording Resource No."; Rec."HISRecording Resource No.")
            {
                ApplicationArea = All;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

