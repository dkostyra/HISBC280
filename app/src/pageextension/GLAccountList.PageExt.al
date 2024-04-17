pageextension 50006 "HISG/L Account List" extends "G/L Account List"
{
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

