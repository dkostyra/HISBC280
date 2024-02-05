pageextension 50113 HISpageextension50113 extends "Profile Questionnaire Setup"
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

