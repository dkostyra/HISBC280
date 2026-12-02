pageextension 50084 "HISReminder Levels" extends "Reminder Level Setup"
{
    layout
    {
        addafter("Customer Communications")
        {
            field("HISAlternative Headline"; Rec."HISAlternative Headline") { ApplicationArea = All; }
            field("HISAlternative Salesperson"; Rec."HISAlternative Salesperson") { ApplicationArea = All; }
        }
    }
}
