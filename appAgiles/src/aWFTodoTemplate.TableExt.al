tableextension 59952 "HISaWF - To-do Template" extends "aWF - To-do Template"
{
    fields
    {
        field(59950; "HISE-Mail Subject"; Text[100])
        {
            Caption = 'E-Mail Subject';
            DataClassification = CustomerContent;
        }
        field(59951; "HISShow in Notes"; Boolean)
        {
            Caption = 'Show in Notes';
            DataClassification = CustomerContent;
        }
    }
}