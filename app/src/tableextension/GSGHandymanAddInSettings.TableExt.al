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
        field(50002; HISJobTypeRepair; Code[20])
        {
            Caption = 'Project Type Repair';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Type";
        }
        field(50003; HISWorkTypeTravelTime; Code[10])
        {
            Caption = 'Work Type Travel Time';
            DataClassification = CustomerContent;
            TableRelation = "Work Type".Code;
        }
        field(50004; HISWorkTypeTravelKilometer; Code[10])
        {
            Caption = 'Work Type Travel Kilometer';
            DataClassification = CustomerContent;
            TableRelation = "Work Type".Code;
        }
        field(50005; HISWorkTypeWorkingTime; Code[10])
        {
            Caption = 'Work Type Working Time';
            DataClassification = CustomerContent;
            TableRelation = "Work Type".Code;
        }
        field(50006; HISWorkPackageUnprodHours; Code[20])
        {
            Caption = 'Work Package Unproductive Hours';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(50007; HISCheckExistingOrders; boolean)
        {
            Caption = 'Check Existing Orders';
            DataClassification = CustomerContent;
        }

    }
}