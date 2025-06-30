tableextension 50068 "HISGSGHandymanAddInSettings" extends "GSG Handyman Add-in Settings"
{
    fields
    {
        field(50000; HISWorkTypeBrake; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Work Type Code Brake';
            TableRelation = "Work Type".Code;
        }
        field(50001; HISJobTimeJnlTemplateName; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Job Time Journal Template Name';
            TableRelation = KVSPSAJobTimeJournalTemplate;
        }
    }
}