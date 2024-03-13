pageextension 50114 "HISContact Profile Answers" extends "Contact Profile Answers"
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
