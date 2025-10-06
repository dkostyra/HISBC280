tableextension 50300 HISKVSADVAdvanceJobLedgerEntry extends KVSADVAdvanceJobLedgerEntry
{
    fields
    {
        field(50000; "HISCompany Name"; Text[30])
        {
            Caption = 'Company Name';
            DataClassification = CustomerContent;
            TableRelation = Company.Name;
        }
        field(50001; "HISEntry No. Adv."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
    }
}