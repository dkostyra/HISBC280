#pragma implicitwith disable
pageextension 50084 HISpageextension50084 extends "Reminder Levels"
{
    // 001 2023-04-14 DAKO  HIS         New Fields "Alternative Headline", "Alternative Contact"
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

#pragma implicitwith restore

