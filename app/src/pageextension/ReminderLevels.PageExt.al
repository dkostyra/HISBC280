pageextension 50084 "HISReminder Levels" extends "Reminder Levels"
{
    layout
    {
        addafter("Add. Fee per Line Description")
        {
            field("HISAlternative Headline"; Rec."HISAlternative Headline")
            {
                ApplicationArea = All;
            }
            field("HISAlternative Salesperson"; Rec."HISAlternative Salesperson")
            {
                ApplicationArea = All;
            }
        }
    }
}

