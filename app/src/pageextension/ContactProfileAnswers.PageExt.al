pageextension 50114 HISContactProfileAnswers extends "Contact Profile Answers"
{
    layout
    {
        addafter(Set)
        {
            field("HISAudit mandatory"; Rec."HISAudit mandatory")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
    }
}
