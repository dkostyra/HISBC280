pageextension 50127 "HISLocation Card" extends "Location Card"
{
    layout
    {
        addafter(ContactDetails)
        {
            field("HISResponsible No."; Rec."HISResponsible No.")
            {
                ApplicationArea = All;
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISWhse. Clerk No."; Rec."HISWhse. Clerk No.")
            {
                ApplicationArea = All;
            }
            field("HISWhse. Clerk Name"; Rec."HISWhse. Clerk Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

