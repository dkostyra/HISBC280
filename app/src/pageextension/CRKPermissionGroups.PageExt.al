pageextension 50301 "HISCRK Permission Groups" extends "CRK Permission Groups"
{
    layout
    {
        addafter("Days Without Permission")
        {
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
                ToolTip = 'If the e-mail address is filled, approval requests are only sent to this e-mail and not to the e-mail from the approver''s employee card.';
            }
        }
    }
}
