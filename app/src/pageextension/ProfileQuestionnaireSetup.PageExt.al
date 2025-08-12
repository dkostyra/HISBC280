pageextension 50113 HISProfileQuestionnaireSetup extends "Profile Questionnaire Setup"
{
    layout
    {
        addafter("No. of Contacts")
        {
            field("HISAudit mandatory"; Rec."HISAudit mandatory") { ApplicationArea = All; }
        }
    }
}
