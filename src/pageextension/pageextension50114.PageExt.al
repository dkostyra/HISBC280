pageextension 50114 HISpageextension50114 extends "Contact Profile Answers"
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
