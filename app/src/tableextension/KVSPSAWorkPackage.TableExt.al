tableextension 50207 "HISKVSPSAWork Package" extends "KVSPSAWork Package"
{

    fields
    {
        field(50000; "HISWork Status"; Enum KVSPSAWorkStatusType)
        {
            Caption = 'Work Status';
            DataClassification = CustomerContent;
        }
        field(50001; "HISAdd. Order No. Text"; Text[20])
        {
            Caption = 'Add. Order No. Text';
            DataClassification = CustomerContent;
            Description = 'HIS310.DAKO';
        }
        field(50002; "HISSales Budget Blocked"; Boolean)
        {
            Caption = 'Sales Budget Blocked';
            DataClassification = CustomerContent;
            Description = 'HIS397.DAKO';
        }
        field(50003; "HISHierarchy 1"; Text[50])
        {
            Caption = 'Hierarchy 1';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50004; "HISHierarchy 2"; Text[50])
        {
            Caption = 'Hierarchy 2';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50030; "HISGen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "Gen. Product Posting Group";
        }
        field(50500; "HISCheckUsageOnClosing Invoice"; Boolean)
        {
            Caption = 'Check Usage On Set Closing Invoice';
            DataClassification = CustomerContent;

        }
        field(50610; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;

            TableRelation = "HISEffort Range";
        }
        field(50611; HISAddendum; Boolean)
        {
            Caption = 'Addendum';
            DataClassification = CustomerContent;

        }
    }
    keys
    {
        key(HISKey1; "HISCheckUsageOnClosing Invoice")
        {
        }
    }
}
