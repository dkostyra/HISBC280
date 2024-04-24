pageextension 50167 "HISReleased Production Orders" extends "Released Production Orders"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
