pageextension 50113 "HISProfile Questionnaire Setup" extends "Profile Questionnaire Setup"
{
    layout
    {
        addafter("No. of Contacts")
        {
            field("HISAudit mandatory"; Rec."HISAudit mandatory")
            {
                ApplicationArea = All;
            }
        }
    }
}
