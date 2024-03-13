tableextension 50230 "HISKVSKBACommissionJournalLine" extends KVSKBACommissionJournalLine
{
    // #1..22
    //
    // HIS.DAKO  2023-05-05  New Fields  50000Job CommissionBoolean
    //                                   50001Job No.Code20
    //                                   50002Job Ledger Entry No.Integer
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
            TableRelation = Job."No.";
        }
        field(50002; "HISJob Ledger Entry No."; Integer)
        {
            Caption = 'Job Ledger Entry No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Job Ledger Entry"."Entry No.";
        }
        field(50003; "HISJob Postings Allowed Until"; Date)
        {
            Caption = 'Job Postings Allowed Until';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
