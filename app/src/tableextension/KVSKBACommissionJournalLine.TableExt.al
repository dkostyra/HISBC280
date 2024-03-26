tableextension 50230 "HISKVSKBACommissionJournalLine" extends KVSKBACommissionJournalLine
{
    fields
    {
        field(50000; "HISJob Commission"; Boolean)
        {
            Caption = 'Job Commission';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50001; "HISJob No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Job;
        }
        field(50002; "HISJob Ledger Entry No."; Integer)
        {
            Caption = 'Job Ledger Entry No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Job Ledger Entry";
        }
        field(50003; "HISJob Postings Allowed Until"; Date)
        {
            Caption = 'Job Postings Allowed Until';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
