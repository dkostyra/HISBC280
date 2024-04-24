pageextension 50097 "HISChart of Accounts (G/L)" extends "Chart of Accounts (G/L)"
{
    layout
    {
        addafter("Consol. Credit Acc.")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

