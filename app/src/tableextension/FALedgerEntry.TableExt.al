tableextension 50091 HISFALedgerEntry extends "FA Ledger Entry"
{
    fields
    {
        field(50000; HISFAPostingTypeDimensionValue; Code[20])
        {
            Caption = 'FA Posting Type Dim. Value';
            DataClassification = CustomerContent;
        }
    }
}
