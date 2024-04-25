pageextension 50098 "HISChart of Accounts Overview" extends "Chart of Accounts Overview"
{
    layout
    {
        addafter("Budgeted Amount")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

