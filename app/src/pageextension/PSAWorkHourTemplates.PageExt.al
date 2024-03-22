pageextension 50000 "HISPSA Work-Hour Templates" extends "Work-Hour Templates"
{
    layout
    {
        addbefore(Monday)
        {
            field("HISDefault Start Time ZDE"; Rec."HISDefault Start Time ZDE")
            {

            }
            field("HISDefault End Time ZDE"; Rec."HISDefault End Time ZDE")
            {

            }
        }
    }
}