tableextension 50380 "HISaWF - To-do Template" extends "aWF - To-do Template"
{
    fields
    {
        field(50000; "HISE-Mail Subject"; Text[100])
        {
            Caption = 'E-Mail Subject';
            DataClassification = CustomerContent;
        }
        field(50001; "HISShow in Notes"; Boolean)
        {
            Caption = 'Show in Notes';
            DataClassification = CustomerContent;
        }
    }
}