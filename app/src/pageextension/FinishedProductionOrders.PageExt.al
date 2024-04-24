pageextension 50168 "HISFinished Production Orders" extends "Finished Production Orders"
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

