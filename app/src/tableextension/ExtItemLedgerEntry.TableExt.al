tableextension 50030 HISExtItemLedgerEntry extends "Item Ledger entry"
{
    fields
    {
        field(50000; "HISCommon Item No."; Code[20])
        {
            Caption = 'Common Item No.';
            DataClassification = CustomerContent;
        }
        field(50001; "HISDescription 2"; Text[100])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;

        }
        field(50002; "HISTo-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
            DataClassification = CustomerContent;
        }
    }
}
