pageextension 50141 "HISPhysInventoryRecordingList" extends "Phys. Inventory Recording List"
{
    layout
    {
        modify("Person Responsible")
        {
            ApplicationArea = All;
            Visible = false;
        }
        modify("Person Recorded")
        {
            ApplicationArea = All;
            Visible = false;
        }
        addafter(Description)
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                ApplicationArea = All;
            }
        }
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

