pageextension 50139 "HISPhysical Inventory Orders" extends "Physical Inventory Orders"
{
    layout
    {
        modify("Person Responsible")
        {
            Visible = false;
        }
        addafter("Posting Date")
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Person Responsible")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

