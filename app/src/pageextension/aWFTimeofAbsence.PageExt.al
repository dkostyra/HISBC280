pageextension 50622 "HISaWFTimeOfAbsence" extends "aWF - Time of Absence"
{
    layout
    {
        addafter(Description)
        {
            field("HISReplacement by"; Rec."HISReplacement by")
            {
                ApplicationArea = All;
            }
            field("HISManually Changed"; Rec."HISManually Changed")
            {
                ApplicationArea = All;
            }
        }
    }
}