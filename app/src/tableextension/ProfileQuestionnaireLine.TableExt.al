tableextension 50082 "HISProfile Questionnaire Line" extends "Profile Questionnaire Line"
{
    fields
    {
        field(50000; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = CustomerContent;
        }
    }
}
