pageextension 50301 HISpageextension50301 extends "CRK Permission Groups"
{
    layout
    {
        addafter("Days Without Permission")
        {
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = ALL;
                ToolTip = 'If the e-mail address is filled, approval requests are only sent to this e-mail and not to the e-mail from the approver''s employee card.';
            }
        }
    }
}

