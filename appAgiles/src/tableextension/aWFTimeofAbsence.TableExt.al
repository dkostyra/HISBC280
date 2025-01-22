tableextension 59951 HISaWFTimeOfAbsence extends "aWF - Time of Absence"
{
    fields
    {
        field(59950; "HISReplacement by"; Code[20])
        {
            Caption = 'Replacement by';
            DataClassification = CustomerContent;
            TableRelation = "aWF - Employee".Code;
        }
        field(59951; "HISManually Changed"; Boolean)
        {
            Caption = 'Manually Changed';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}