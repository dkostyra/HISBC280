pageextension 50114 HISpageextension50114 extends "Contact Profile Answers"
{
    layout
    {
        addafter(Set)
        {
            field("HISAudit mandatory"; "Audit mandatory")
            {
                Editable = false;
                Visible = false;
            }
        }
    }
}

