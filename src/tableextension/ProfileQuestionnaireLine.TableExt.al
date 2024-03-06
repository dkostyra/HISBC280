tableextension 50082 "HISProfile Questionnaire Line" extends "Profile Questionnaire Line"
{
    // HIS.DAKO  2022-12-07  New Field "Audit mandatory"
    fields
    {
        field(50000; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = CustomerContent;
        }
    }
}
