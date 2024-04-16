pageextension 50034 "HISResource Groups" extends "Resource Groups"
{
    layout
    {
        addafter(Name)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
