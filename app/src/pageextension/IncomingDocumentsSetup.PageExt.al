pageextension 50067 "HISIncoming Documents Setup" extends "Incoming Documents Setup"
{
    layout
    {
        addafter("Require Approval To Create")
        {
            field("HISCSV Port KWP"; Rec."HISCSV Port KWP")
            {
                ApplicationArea = All;
            }
        }
    }
}
