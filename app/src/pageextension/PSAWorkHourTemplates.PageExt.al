pageextension 50000 HISWorkHourTemplates extends "Work-Hour Templates"
{
    layout
    {
        addbefore(Monday)
        {
            field("HISDefault Start Time ZDE"; Rec."HISDefault Start Time ZDE")
            {
                ApplicationArea = All;
            }
            field("HISDefault End Time ZDE"; Rec."HISDefault End Time ZDE")
            {
                ApplicationArea = All;
            }
        }
    }
}